<?php
declare(strict_types=1);

require_once __DIR__ . '/tools/lib/normalizer.php';

$dbConfigFile = __DIR__ . '/config/db.php';
if (!is_file($dbConfigFile)) {
    $dbConfigFile = __DIR__ . '/config/db.example.php';
}
$dbCfg = require $dbConfigFile;

$dbError = null;
$pdo = null;
try {
    $dsn = sprintf(
        'mysql:host=%s;port=%d;dbname=%s;charset=%s',
        $dbCfg['host'],
        $dbCfg['port'],
        $dbCfg['dbname'],
        $dbCfg['charset']
    );
    $pdo = new PDO($dsn, $dbCfg['user'], $dbCfg['pass'], [
        PDO::ATTR_ERRMODE => PDO::ERRMODE_EXCEPTION,
        PDO::ATTR_EMULATE_PREPARES => false,
        PDO::ATTR_DEFAULT_FETCH_MODE => PDO::FETCH_ASSOC,
    ]);
} catch (Throwable $e) {
    $dbError = 'Не удалось подключиться к базе данных MySQL. Проверьте config/db.php и запуск сервера.';
}

function h(string $s): string
{
    return htmlspecialchars($s, ENT_QUOTES | ENT_HTML5, 'UTF-8');
}

function get_str_param(string $key, string $default = ''): string
{
    if (!isset($_GET[$key]) || !is_scalar($_GET[$key])) {
        return $default;
    }
    return trim((string)$_GET[$key]);
}

function parse_float_param(string $key): ?float
{
    $raw = get_str_param($key);
    if ($raw === '') {
        return null;
    }
    $raw = str_replace(',', '.', $raw);
    if (!is_numeric($raw)) {
        return null;
    }
    $val = (float)$raw;
    return is_finite($val) ? $val : null;
}

function escape_like(string $s): string
{
    return strtr($s, ['\\' => '\\\\', '%' => '\\%', '_' => '\\_']);
}

/**
 * Рендерит поля формы для выбранного типа (единый серверный рендерер).
 */
function render_form_fields(array $attrs): string
{
    ob_start();
    // Поле поиска по названию есть всегда первым
    $nameVal = get_str_param('name');
    ?>
    <div class="search-field">
      <label for="f-name">Название / маркировка</label>
      <input type="text" id="f-name" name="name" class="search-input" value="<?= h($nameVal) ?>" placeholder="Например: КТ315, 1N4007, Д814" />
    </div>
    <?php
    foreach ($attrs as $a) {
        $k = $a['attr_key'];
        $lbl = $a['label_ru'];
        $unit = $a['unit'];
        $mults = $a['unit_multipliers_json'] ? json_decode($a['unit_multipliers_json'], true) : null;
        $opts = $a['options_json'] ? json_decode($a['options_json'], true) : null;
        $ph = $a['placeholder'];
        $inputType = $a['input_type'];
        $selectedUnit = get_str_param($k . '_unit');
        ?>
        <div class="search-field">
          <label for="f-<?= h($k) ?>"><?= h($lbl . ($unit !== '' && !$mults ? ', ' . $unit : '')) ?></label>
          <?php if ($inputType === 'select' && is_array($opts)): ?>
            <?php $cur = get_str_param($k); ?>
            <select id="f-<?= h($k) ?>" name="<?= h($k) ?>" class="search-select">
              <?php foreach ($opts as $opt): ?>
                <option value="<?= h((string)$opt[0]) ?>"<?= ($cur === (string)$opt[0]) ? ' selected' : '' ?>><?= h((string)$opt[1]) ?></option>
              <?php endforeach; ?>
            </select>
          <?php elseif ($inputType === 'gte' || $inputType === 'lte'): ?>
            <?php $cur = get_str_param($k); ?>
            <div class="search-range">
              <input type="number" step="any" id="f-<?= h($k) ?>" name="<?= h($k) ?>" class="search-input" value="<?= h($cur) ?>" placeholder="<?= h($ph) ?>" />
              <?php if (is_array($mults)): ?>
                <select name="<?= h($k) ?>_unit" class="search-select search-unit">
                  <?php foreach ($mults as $m): ?>
                    <option value="<?= h((string)$m[0]) ?>"<?= ($selectedUnit === (string)$m[0]) ? ' selected' : '' ?>><?= h((string)$m[1]) ?></option>
                  <?php endforeach; ?>
                </select>
              <?php endif; ?>
            </div>
          <?php elseif ($inputType === 'overlap' || $inputType === 'within'): ?>
            <?php
              $phParts = explode('|', $ph);
              $phFrom = $phParts[0] ?? 'от';
              $phTo = $phParts[1] ?? 'до';
              $curFrom = get_str_param($k . '_from');
              $curTo = get_str_param($k . '_to');
            ?>
            <div class="search-range">
              <input type="number" step="any" id="f-<?= h($k) ?>" name="<?= h($k) ?>_from" class="search-input" value="<?= h($curFrom) ?>" placeholder="<?= h($phFrom) ?>" />
              <span class="search-range-sep">—</span>
              <input type="number" step="any" name="<?= h($k) ?>_to" class="search-input" value="<?= h($curTo) ?>" placeholder="<?= h($phTo) ?>" />
              <?php if (is_array($mults)): ?>
                <select name="<?= h($k) ?>_unit" class="search-select search-unit">
                  <?php foreach ($mults as $m): ?>
                    <option value="<?= h((string)$m[0]) ?>"<?= ($selectedUnit === (string)$m[0]) ? ' selected' : '' ?>><?= h((string)$m[1]) ?></option>
                  <?php endforeach; ?>
                </select>
              <?php endif; ?>
            </div>
          <?php endif; ?>
        </div>
        <?php
    }
    return (string)ob_get_clean();
}

/**
 * Рендерит список результатов в стиле help.html (единый серверный рендерер).
 */
function render_results_list(array $rows): string
{
    if (empty($rows)) {
        return '';
    }
    ob_start();
    foreach ($rows as $row) {
        $href = $row['page_url'] . ($row['anchor'] !== '' ? '#' . $row['anchor'] : '');
        $title = $row['display_name'];
        $summary = $row['summary'];
        $mods = $row['mods'];
        ?>
        <li>
          <a href="<?= h($href) ?>"><?= h($title) ?></a>
          <?php if ($summary !== ''): ?>
            <span class="search-meta"> — <?= h($summary) ?></span>
          <?php endif; ?>
          <?php if (count($mods) > 1): ?>
            <div class="search-mods">Модификации: <?= h(implode(', ', $mods)) ?></div>
          <?php endif; ?>
        </li>
        <?php
    }
    return (string)ob_get_clean();
}

$types = [];
$selectedType = null;
$attrs = [];
$rows = [];
$totalPages = 0;
$missingDataPages = 0;
$limit = 200;
$hasSearched = get_str_param('do_search') === '1';

if ($pdo !== null) {
    $types = $pdo->query('SELECT id, slug, name_ru, has_specs, notice_ru FROM component_types ORDER BY sort_order, id')->fetchAll();
    $requestedSlug = get_str_param('type');
    foreach ($types as $t) {
        if ($t['slug'] === $requestedSlug) {
            $selectedType = $t;
            break;
        }
    }
    if ($selectedType === null && !empty($types)) {
        $selectedType = $types[0];
    }

    if ($selectedType !== null) {
        $stmtAttr = $pdo->prepare('SELECT * FROM component_attributes WHERE type_id = :tid ORDER BY sort_order, id');
        $stmtAttr->execute([':tid' => (int)$selectedType['id']]);
        $attrs = $stmtAttr->fetchAll();

        if ($hasSearched) {
        $where = ['c.type_id = :type_id'];
        $params = [':type_id' => (int)$selectedType['id']];
        $activeNumericKeys = [];
        $paramIdx = 0;

        $qName = get_str_param('name');
        if ($qName !== '') {
            $n1 = '%' . escape_like(normalize_name_homoglyph($qName)) . '%';
            $n2 = '%' . escape_like(normalize_name_translit($qName)) . '%';
            $where[] = '(c.name_norm LIKE :qname1 OR c.name_translit LIKE :qname2)';
            $params[':qname1'] = $n1;
            $params[':qname2'] = $n2;
        }

        foreach ($attrs as $a) {
            $k = $a['attr_key'];
            $mode = $a['match_mode'];
            $mults = $a['unit_multipliers_json'] ? json_decode($a['unit_multipliers_json'], true) : null;
            $mult = 1.0;
            if (is_array($mults)) {
                $uRaw = parse_float_param($k . '_unit');
                $allowedMults = array_map(static fn($m) => (float)$m[0], $mults);
                if ($uRaw !== null && in_array($uRaw, $allowedMults, true)) {
                    $mult = $uRaw;
                } else {
                    $mult = (float)$mults[0][0];
                }
            }

            if ($mode === 'exact') {
                $v = get_str_param($k);
                if ($v !== '') {
                    $pKey = ':ak_' . (++$paramIdx);
                    $pVal = ':av_' . $paramIdx;
                    $where[] = "EXISTS (SELECT 1 FROM component_values cv WHERE cv.component_id = c.id AND cv.attr_key = $pKey AND cv.val_text = $pVal)";
                    $params[$pKey] = $k;
                    $params[$pVal] = $v;
                }
            } elseif ($mode === 'gte') {
                $v = parse_float_param($k);
                if ($v !== null) {
                    $si = $v * $mult;
                    $tol = abs($si) * 1e-9;
                    $pKey = ':ak_' . (++$paramIdx);
                    $pVal = ':av_' . $paramIdx;
                    $where[] = "EXISTS (SELECT 1 FROM component_values cv WHERE cv.component_id = c.id AND cv.attr_key = $pKey AND cv.val_num_max >= $pVal)";
                    $params[$pKey] = $k;
                    $params[$pVal] = $si - $tol;
                    $activeNumericKeys[] = $k;
                }
            } elseif ($mode === 'lte') {
                $v = parse_float_param($k);
                if ($v !== null) {
                    $si = $v * $mult;
                    $tol = abs($si) * 1e-9;
                    $pKey = ':ak_' . (++$paramIdx);
                    $pVal = ':av_' . $paramIdx;
                    $where[] = "EXISTS (SELECT 1 FROM component_values cv WHERE cv.component_id = c.id AND cv.attr_key = $pKey AND cv.val_num_min <= $pVal)";
                    $params[$pKey] = $k;
                    $params[$pVal] = $si + $tol;
                    $activeNumericKeys[] = $k;
                }
            } elseif ($mode === 'overlap' || $mode === 'within') {
                $vFrom = parse_float_param($k . '_from');
                $vTo = parse_float_param($k . '_to');
                if ($vFrom !== null || $vTo !== null) {
                    if ($vFrom !== null && $vTo !== null && $vFrom > $vTo) {
                        [$vFrom, $vTo] = [$vTo, $vFrom];
                    }
                    $conds = [];
                    $pKey = ':ak_' . (++$paramIdx);
                    $params[$pKey] = $k;
                    if ($mode === 'overlap') {
                        if ($vFrom !== null) {
                            $siFrom = $vFrom * $mult;
                            $pF = ':af_' . $paramIdx;
                            $conds[] = "cv.val_num_max >= $pF";
                            $params[$pF] = $siFrom - abs($siFrom) * 1e-9;
                        }
                        if ($vTo !== null) {
                            $siTo = $vTo * $mult;
                            $pT = ':at_' . $paramIdx;
                            $conds[] = "cv.val_num_min <= $pT";
                            $params[$pT] = $siTo + abs($siTo) * 1e-9;
                        }
                    } else {
                        if ($vFrom !== null) {
                            $siFrom = $vFrom * $mult;
                            $pF = ':af_' . $paramIdx;
                            $conds[] = "cv.val_num_min >= $pF";
                            $params[$pF] = $siFrom - abs($siFrom) * 1e-9;
                        }
                        if ($vTo !== null) {
                            $siTo = $vTo * $mult;
                            $pT = ':at_' . $paramIdx;
                            $conds[] = "cv.val_num_max <= $pT";
                            $params[$pT] = $siTo + abs($siTo) * 1e-9;
                        }
                    }
                    $where[] = "EXISTS (SELECT 1 FROM component_values cv WHERE cv.component_id = c.id AND cv.attr_key = $pKey AND " . implode(' AND ', $conds) . ")";
                    $activeNumericKeys[] = $k;
                }
            }
        }

        $whereSql = implode(' AND ', $where);

        $stmtCnt = $pdo->prepare("SELECT COUNT(DISTINCT c.page_url) FROM components c WHERE $whereSql");
        $stmtCnt->execute($params);
        $totalPages = (int)$stmtCnt->fetchColumn();

        // Считаем страницы без данных по активным числовым фильтрам
        if (!empty($activeNumericKeys)) {
            $missConds = [];
            $missParams = [':tid' => (int)$selectedType['id']];
            foreach ($activeNumericKeys as $idx => $ak) {
                $mk = ':mak_' . $idx;
                $missParams[$mk] = $ak;
                $missConds[] = "NOT EXISTS (SELECT 1 FROM component_values cv WHERE cv.component_id = c.id AND cv.attr_key = $mk AND cv.val_num_min IS NOT NULL)";
            }
            $stmtMiss = $pdo->prepare("SELECT COUNT(DISTINCT c.page_url) FROM components c WHERE c.type_id = :tid AND (" . implode(' OR ', $missConds) . ")");
            $stmtMiss->execute($missParams);
            $missingDataPages = (int)$stmtMiss->fetchColumn();
        }

        $sql = "
            SELECT
                c.page_url,
                MIN(c.anchor) AS anchor,
                MIN(c.name) AS display_name,
                MIN(c.summary) AS summary,
                GROUP_CONCAT(DISTINCT c.name ORDER BY c.name SEPARATOR '||') AS mods_raw
            FROM components c
            WHERE $whereSql
            GROUP BY c.page_url
            ORDER BY display_name ASC
            LIMIT " . (int)$limit;

        $stmtRows = $pdo->prepare($sql);
        $stmtRows->execute($params);
        foreach ($stmtRows->fetchAll() as $r) {
            $mods = array_filter(explode('||', (string)$r['mods_raw']), static fn($x) => $x !== '');
            $rows[] = [
                'page_url' => $r['page_url'],
                'anchor' => $r['anchor'],
                'display_name' => $r['display_name'],
                'summary' => $r['summary'],
                'mods' => $mods,
            ];
        }
        }
    }
}

$isFragment = get_str_param('fragment') === '1';
if ($isFragment) {
    header('Content-Type: application/json; charset=utf-8');
    $shown = count($rows);
    $statusText = $dbError !== null
        ? $dbError
        : ($totalPages > $shown
            ? "Показано $shown из $totalPages страниц компонентов"
            : "Найдено страниц компонентов: $totalPages");
    $noticeParts = [];
    if ($selectedType && $selectedType['notice_ru'] !== '') {
        $noticeParts[] = $selectedType['notice_ru'];
    }
    if ($missingDataPages > 0) {
        $noticeParts[] = "Компонентов без данных по выбранным параметрам (не учтены): $missingDataPages.";
    }

    echo json_encode([
        'error' => $dbError,
        'hasSearched' => $hasSearched,
        'fieldsHtml' => render_form_fields($attrs),
        'resultsTitle' => $selectedType ? $selectedType['name_ru'] : 'Результаты поиска',
        'statusText' => $statusText,
        'noticeText' => implode(' ', $noticeParts),
        'resultsHtml' => render_results_list($rows),
        'isEmpty' => empty($rows),
    ], JSON_UNESCAPED_UNICODE);
    exit;
}

header('Content-Type: text/html; charset=utf-8');
?>
<!DOCTYPE html>
<html lang="ru">
<head>
<meta charset="utf-8" />
<title>Электроника. Поиск компонентов</title>
<link href="style.css" rel="stylesheet" type="text/css" />
</head>
<body>
<div id="container">
  <div id="top">
    <a name="top1"></a>
    <div id="logo">
      <a target="_blank" href="https://cduttstr.ru/"><img width="130" height="130" src="images/logo.png" alt="ЦДЮТТ" /></a>
    </div>
    <div id="topname">
      <h1>Электроника</h1>
      <h2>учебно-справочное пособие</h2>
    </div>
    <div id="toppic"><img src="images/banner1.png" alt="" /></div>
  </div>

  <!-- Меню: при изменении вкладок обновляйте также корневые *.html -->
  <div id="navcontainer">
    <ul id="navlist">
      <li><a href="index.html">Главная</a></li>
      <li><a href="teorie.html">Теория</a></li>
      <li><a href="praktik.html">Практика</a></li>
      <li><a href="help.html">Справочники</a></li>
      <li><a href="sheme.html">Схемы</a></li>
      <li><a href="arduino.html">Arduino</a></li>
      <li><a href="tests.html">Тесты</a></li>
      <li id="active"><a href="search.php">Поиск</a></li>
    </ul>
  </div>

  <div id="content">
    <h1>Поиск компонентов</h1>

    <?php if ($dbError !== null): ?>
      <p class="warning"><?= h($dbError) ?></p>
    <?php else: ?>
      <form id="search-form" class="search-panel" action="search.php" method="get">
        <input type="hidden" name="do_search" value="1" />
        <div class="search-type-row">
          <label for="component-type">Тип компонента:</label>
          <select id="component-type" name="type" class="search-select">
            <?php foreach ($types as $t): ?>
              <option value="<?= h($t['slug']) ?>"<?= ($selectedType && $selectedType['slug'] === $t['slug']) ? ' selected' : '' ?>><?= h($t['name_ru']) ?></option>
            <?php endforeach; ?>
          </select>
        </div>

        <div id="dynamic-fields" class="search-grid">
          <?= render_form_fields($attrs) ?>
        </div>

        <div class="search-actions">
          <button type="submit" class="search-btn">Поиск</button>
          <a href="search.php?type=<?= h($selectedType ? $selectedType['slug'] : '') ?>" id="reset-btn" class="search-reset">Сбросить</a>
        </div>
      </form>

      <?php
        $shown = count($rows);
        $statusText = ($totalPages > $shown)
            ? "Показано $shown из $totalPages страниц компонентов"
            : "Найдено страниц компонентов: $totalPages";
        $noticeParts = [];
        if ($selectedType && $selectedType['notice_ru'] !== '') {
            $noticeParts[] = $selectedType['notice_ru'];
        }
        if ($missingDataPages > 0) {
            $noticeParts[] = "Компонентов без данных по выбранным параметрам (не учтены): $missingDataPages.";
        }
        $noticeText = implode(' ', $noticeParts);
      ?>
      <p id="search-status" class="search-status"<?= !$hasSearched ? ' style="display:none;"' : '' ?>><strong><?= h($statusText) ?></strong></p>
      <p id="search-notice" class="search-notice"<?= (!$hasSearched || $noticeText === '') ? ' style="display:none;"' : '' ?>><?= h($noticeText) ?></p>

      <div class="search-results-box" id="results-box"<?= !$hasSearched ? ' style="display:none;"' : '' ?>>
        <h3 id="results-title"><?= h($selectedType ? $selectedType['name_ru'] : 'Результаты поиска') ?></h3>
        <ul id="results-list"><?= render_results_list($rows) ?></ul>
        <p id="results-empty" class="search-empty"<?= ($hasSearched && empty($rows)) ? '' : ' style="display:none;"' ?>>По заданным параметрам компоненты не найдены.</p>
      </div>
    <?php endif; ?>

    <br>
    <hr>
    <a href="#top1"><img src="images/up.png" width="24" height="24" alt="Наверх"></a>
  </div>

  <div id="footer">
    <p align="center">Электроника &copy; ЦДЮТТ &#8226; Марсель Арасланов &#8226; 2024</p>
  </div>
</div>

<script>
(function () {
  var form = document.getElementById('search-form');
  if (!form || !window.fetch) return;

  var typeSelect = document.getElementById('component-type');
  var fieldsBox = document.getElementById('dynamic-fields');
  var resetBtn = document.getElementById('reset-btn');
  var statusEl = document.getElementById('search-status');
  var noticeEl = document.getElementById('search-notice');
  var resultsBox = document.getElementById('results-box');
  var titleEl = document.getElementById('results-title');
  var listEl = document.getElementById('results-list');
  var emptyEl = document.getElementById('results-empty');

  function fetchResults(urlParams, updateFields) {
    urlParams.set('fragment', '1');
    fetch('search.php?' + urlParams.toString(), { headers: { 'Accept': 'application/json' } })
      .then(function (r) { return r.json(); })
      .then(function (data) {
        if (data.error) return;
        if (updateFields) {
          fieldsBox.innerHTML = data.fieldsHtml;
        }
        if (data.hasSearched) {
          titleEl.textContent = data.resultsTitle;
          statusEl.innerHTML = '<strong></strong>';
          statusEl.firstChild.textContent = data.statusText;
          statusEl.style.display = 'block';
          if (data.noticeText) {
            noticeEl.textContent = data.noticeText;
            noticeEl.style.display = 'block';
          } else {
            noticeEl.style.display = 'none';
          }
          listEl.innerHTML = data.resultsHtml;
          emptyEl.style.display = data.isEmpty ? 'block' : 'none';
          resultsBox.style.display = 'block';
        } else {
          statusEl.style.display = 'none';
          noticeEl.style.display = 'none';
          listEl.innerHTML = '';
          resultsBox.style.display = 'none';
        }

        urlParams.delete('fragment');
        if (window.history && window.history.replaceState) {
          window.history.replaceState(null, '', 'search.php?' + urlParams.toString());
        }
        resetBtn.href = 'search.php?type=' + encodeURIComponent(typeSelect.value);
      });
  }

  typeSelect.addEventListener('change', function () {
    var params = new URLSearchParams();
    params.set('type', typeSelect.value);
    fetchResults(params, true);
  });

  form.addEventListener('submit', function (e) {
    e.preventDefault();
    var params = new URLSearchParams(new FormData(form));
    fetchResults(params, false);
  });

  resetBtn.addEventListener('click', function (e) {
    e.preventDefault();
    var params = new URLSearchParams();
    params.set('type', typeSelect.value);
    fetchResults(params, true);
  });
})();
</script>
</body>
</html>
