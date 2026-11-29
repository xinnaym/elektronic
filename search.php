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

function short_attr_label(string $labelRu): string
{
    $s = preg_replace('/\s*\((?:не менее|не более)\)/iu', '', $labelRu) ?? $labelRu;
    return trim(preg_replace('/,\s*(В|А|Ом|Ф|Вт|Гц|Дж|с|мкд)$/u', '', $s) ?? $s);
}

function format_num_clean(float $v): string
{
    if (abs($v) < 1e-12) {
        return '0';
    }
    if (abs($v) >= 1000 || abs($v) >= 0.01) {
        $s = number_format($v, 4, '.', '');
    } else {
        $s = rtrim(sprintf('%.6G', $v), '.');
        return $s;
    }
    return rtrim(rtrim($s, '0'), '.');
}

function format_spec_range(?float $minSi, ?float $maxSi, float $mult, string $unitLabel): string
{
    if ($minSi === null && $maxSi === null) {
        return '';
    }
    $m = ($mult > 0) ? $mult : 1.0;
    $a = ($minSi ?? $maxSi) / $m;
    $b = ($maxSi ?? $minSi) / $m;
    $valStr = (abs($a - $b) <= 1e-9 * max(1.0, abs($a), abs($b)))
        ? format_num_clean($a)
        : (format_num_clean(min($a, $b)) . '–' . format_num_clean(max($a, $b)));
    return $unitLabel !== '' ? ($valStr . ' ' . $unitLabel) : $valStr;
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
        $specs = $row['matched_specs'] ?? [];
        ?>
        <li>
          <a href="<?= h($href) ?>"><?= h($title) ?></a>
          <?php if ($summary !== ''): ?>
            <span class="search-meta"> — <?= h($summary) ?></span>
          <?php endif; ?>
          <?php if (!empty($specs)): ?>
            <div class="search-matched-specs"><?= h(implode(' · ', $specs)) ?></div>
          <?php endif; ?>
          <?php if (count($mods) > 1): ?>
            <?php
              $maxShowMods = 10;
              $modsShown = array_slice($mods, 0, $maxShowMods);
              $modsRest = count($mods) - count($modsShown);
            ?>
            <div class="search-mods">Модификации: <?= h(implode(', ', $modsShown)) ?><?= $modsRest > 0 ? h(" и ещё $modsRest") : '' ?></div>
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
        $activeFilters = [];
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
            $unitLabel = (string)$a['unit'];
            if (is_array($mults)) {
                $uRaw = parse_float_param($k . '_unit');
                $matchedUnit = null;
                foreach ($mults as $m) {
                    if ($uRaw !== null && abs((float)$m[0] - $uRaw) <= 1e-18) {
                        $matchedUnit = $m;
                        break;
                    }
                }
                if ($matchedUnit !== null) {
                    $mult = (float)$matchedUnit[0];
                    $unitLabel = (string)$matchedUnit[1];
                } else {
                    $mult = (float)$mults[0][0];
                    $unitLabel = (string)$mults[0][1];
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
                    $activeFilters[$k] = [
                        'key' => $k,
                        'label' => short_attr_label((string)$a['label_ru']),
                        'mult' => $mult,
                        'unit' => $unitLabel,
                        'target' => $si,
                    ];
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
                    $activeFilters[$k] = [
                        'key' => $k,
                        'label' => short_attr_label((string)$a['label_ru']),
                        'mult' => $mult,
                        'unit' => $unitLabel,
                        'target' => $si,
                    ];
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
                    $siFrom = null;
                    $siTo = null;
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
                    $target = ($siFrom !== null && $siTo !== null) ? (($siFrom + $siTo) / 2.0) : ($siFrom ?? $siTo);
                    $activeFilters[$k] = [
                        'key' => $k,
                        'label' => short_attr_label((string)$a['label_ru']),
                        'mult' => $mult,
                        'unit' => $unitLabel,
                        'target' => $target,
                    ];
                }
            }
        }

        $whereSql = implode(' AND ', $where);

        $stmtCnt = $pdo->prepare("SELECT COUNT(DISTINCT c.page_url) FROM components c WHERE $whereSql");
        $stmtCnt->execute($params);
        $totalPages = (int)$stmtCnt->fetchColumn();

        $scoreExprParts = [];
        $rowsParams = $params;
        if (!empty($activeFilters)) {
            $sIdx = 0;
            foreach ($activeFilters as $af) {
                $sIdx++;
                $sk = ':sk_' . $sIdx;
                $st1 = ':st1_' . $sIdx;
                $st2 = ':st2_' . $sIdx;
                $st3 = ':st3_' . $sIdx;
                $sd = ':sd_' . $sIdx;
                $rowsParams[$sk] = $af['key'];
                $rowsParams[$st1] = $af['target'];
                $rowsParams[$st2] = $af['target'];
                $rowsParams[$st3] = $af['target'];
                $rowsParams[$sd] = max(abs($af['target']), 1e-9);
                $scoreExprParts[] = "COALESCE((
                    SELECT MIN(
                        CASE
                            WHEN $st1 BETWEEN cv.val_num_min AND cv.val_num_max THEN 0
                            ELSE LEAST(ABS(cv.val_num_min - $st2), ABS(cv.val_num_max - $st3)) / $sd
                        END
                    )
                    FROM component_values cv
                    WHERE cv.component_id = c.id AND cv.attr_key = $sk AND cv.val_num_min IS NOT NULL
                ), 999999)";
            }
        }
        $scoreSql = !empty($scoreExprParts) ? ('MIN(' . implode(' + ', $scoreExprParts) . ')') : '0';

        $sql = "
            SELECT
                c.page_url,
                MIN(c.anchor) AS anchor,
                MIN(c.name) AS display_name,
                MIN(c.summary) AS summary,
                $scoreSql AS best_score
            FROM components c
            WHERE $whereSql
            GROUP BY c.page_url
            ORDER BY best_score ASC, display_name ASC
            LIMIT " . (int)$limit;

        $stmtRows = $pdo->prepare($sql);
        $stmtRows->execute($rowsParams);
        $pageRows = $stmtRows->fetchAll();

        $modsByPage = [];
        $specsByPage = [];
        if (!empty($pageRows)) {
            $inPlaceholders = [];
            $modsParams = $params;
            foreach ($pageRows as $idx => $pr) {
                $ph = ':purl_' . $idx;
                $inPlaceholders[] = $ph;
                $modsParams[$ph] = $pr['page_url'];
            }
            $inListSql = implode(', ', $inPlaceholders);
            $sqlMods = "
                SELECT DISTINCT c.page_url, c.name
                FROM components c
                WHERE $whereSql AND c.page_url IN ($inListSql)
                ORDER BY c.name ASC";
            $stmtMods = $pdo->prepare($sqlMods);
            $stmtMods->execute($modsParams);
            foreach ($stmtMods->fetchAll() as $mr) {
                $modsByPage[$mr['page_url']][] = $mr['name'];
            }

            if (!empty($activeFilters)) {
                $attrPlaceholders = [];
                $specParams = $params;
                $aIdx = 0;
                foreach ($activeFilters as $ak => $_) {
                    $aph = ':sattr_' . (++$aIdx);
                    $attrPlaceholders[] = $aph;
                    $specParams[$aph] = $ak;
                }
                foreach ($pageRows as $idx => $pr) {
                    $specParams[':spurl_' . $idx] = $pr['page_url'];
                }
                $spInListSql = implode(', ', array_map(static fn($i) => ':spurl_' . $i, array_keys($pageRows)));
                $sqlSpecs = "
                    SELECT c.page_url, cv.attr_key, MIN(cv.val_num_min) AS min_v, MAX(cv.val_num_max) AS max_v
                    FROM components c
                    JOIN component_values cv ON cv.component_id = c.id
                    WHERE $whereSql
                      AND c.page_url IN ($spInListSql)
                      AND cv.attr_key IN (" . implode(', ', $attrPlaceholders) . ")
                      AND cv.val_num_min IS NOT NULL
                    GROUP BY c.page_url, cv.attr_key";
                $stmtSpecs = $pdo->prepare($sqlSpecs);
                $stmtSpecs->execute($specParams);
                foreach ($stmtSpecs->fetchAll() as $sr) {
                    $af = $activeFilters[$sr['attr_key']] ?? null;
                    if (!$af) continue;
                    $fmt = format_spec_range((float)$sr['min_v'], (float)$sr['max_v'], $af['mult'], $af['unit']);
                    if ($fmt !== '') {
                        $specsByPage[$sr['page_url']][$sr['attr_key']] = $af['label'] . ': ' . $fmt;
                    }
                }
            }
        }

        foreach ($pageRows as $r) {
            $orderedSpecs = [];
            foreach ($activeFilters as $ak => $_) {
                if (isset($specsByPage[$r['page_url']][$ak])) {
                    $orderedSpecs[] = $specsByPage[$r['page_url']][$ak];
                }
            }
            $rows[] = [
                'page_url' => $r['page_url'],
                'anchor' => $r['anchor'],
                'display_name' => $r['display_name'],
                'summary' => $r['summary'],
                'mods' => $modsByPage[$r['page_url']] ?? [$r['display_name']],
                'matched_specs' => $orderedSpecs,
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
            ? "Показано $shown из $totalPages компонентов"
            : "Найдено компонентов: $totalPages");
    $noticeParts = [];
    if ($selectedType && $selectedType['notice_ru'] !== '') {
        $noticeParts[] = $selectedType['notice_ru'];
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
<body class="search-page">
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
            ? "Показано $shown из $totalPages компонентов"
            : "Найдено компонентов: $totalPages";
        $noticeParts = [];
        if ($selectedType && $selectedType['notice_ru'] !== '') {
            $noticeParts[] = $selectedType['notice_ru'];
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
