<?php
declare(strict_types=1);

if (PHP_SAPI !== 'cli') {
    http_response_code(403);
    exit("CLI only\n");
}

require_once __DIR__ . '/lib/normalizer.php';
require_once __DIR__ . '/lib/html_parser.php';

$rootDir = dirname(__DIR__);
$outDir = __DIR__ . '/out';
if (!is_dir($outDir)) {
    mkdir($outDir, 0777, true);
}

$args = $argv;
array_shift($args);
$doParse = in_array('--parse', $args, true) || empty($args);
$doLoad = in_array('--load', $args, true);
$doDump = in_array('--dump', $args, true);

$overridesFile = __DIR__ . '/overrides.json';
$overrides = is_file($overridesFile) ? (json_decode((string)file_get_contents($overridesFile), true) ?: []) : [];

/**
 * Определяет type_slug, subtype, origin по пути из help.html с учётом overrides.json.
 */
function classify_link(string $urlPath, array $overrides = []): array
{
    $p = strtolower($urlPath);
    $origin = '';
    $subtype = '';

    if (isset($overrides['url_overrides'][$urlPath])) {
        $ov = $overrides['url_overrides'][$urlPath];
        return [
            'type' => $ov['type'],
            'subtype' => $ov['subtype'] ?? '',
            'origin' => $ov['origin'] ?? '',
        ];
    }
    foreach (($overrides['prefix_overrides'] ?? []) as $pref => $ov) {
        if (strpos($p, strtolower($pref)) === 0) {
            return [
                'type' => $ov['type'],
                'subtype' => $ov['subtype'] ?? '',
                'origin' => $ov['origin'] ?? (strpos($p, 'rus') !== false || strpos($p, '/kp') !== false ? 'rus' : 'foreign'),
            ];
        }
    }

    if (strpos($p, 'help/vt/') === 0) {
        if (strpos($p, 'vt-field') !== false || strpos($p, 'vtp-') !== false || strpos($p, 'polevoy') !== false || strpos($p, 'vt-polev') !== false) {
            return ['type' => 'transistor_fet', 'subtype' => '', 'origin' => (strpos($p, 'rus') !== false || strpos($p, '/kp') !== false ? 'rus' : 'foreign')];
        }
        if (strpos($p, 'pnp') !== false) $subtype = 'p-n-p';
        elseif (strpos($p, 'npn') !== false) $subtype = 'n-p-n';
        $origin = (strpos($p, 'rus') !== false) ? 'rus' : ((strpos($p, 'import') !== false || strpos($p, 'for') !== false) ? 'foreign' : '');
        return ['type' => 'transistor_bipolar', 'subtype' => $subtype, 'origin' => $origin];
    }
    if (strpos($p, 'help/vd/') === 0) {
        if (strpos($p, 'led') !== false || strpos($p, 'svetodiod') !== false || strpos($p, 'al307') !== false || strpos($p, 'al336') !== false) {
            return ['type' => 'led', 'subtype' => '', 'origin' => ''];
        }
        $origin = (strpos($p, '/1n') !== false || strpos($p, '/bat') !== false || strpos($p, '/mb') !== false || strpos($p, '/kbpc') !== false) ? 'foreign' : 'rus';
        return ['type' => 'diode', 'subtype' => '', 'origin' => $origin];
    }
    if (strpos($p, 'help/stab/') === 0) {
        if (strpos($p, '78') !== false || strpos($p, '79') !== false || strpos($p, 'lm317') !== false || strpos($p, 'lm338') !== false || strpos($p, 'tl431') !== false || strpos($p, 'kr142') !== false) {
            return ['type' => 'regulator_ic', 'subtype' => '', 'origin' => ''];
        }
        return ['type' => 'zener', 'subtype' => '', 'origin' => ''];
    }
    if (strpos($p, 'help/tiristor/') === 0) {
        $kind = '';
        if (strpos($p, 'db3') !== false || strpos($p, 'kn102') !== false) $kind = 'dinistor';
        elseif (strpos($p, 'bt13') !== false || strpos($p, 'bta') !== false || strpos($p, 'ku208') !== false) $kind = 'simistor';
        else $kind = 'trinistor';
        return ['type' => 'thyristor', 'subtype' => $kind, 'origin' => ''];
    }
    if (strpos($p, 'help/rezistor/') === 0) return ['type' => 'resistor', 'subtype' => '', 'origin' => ''];
    if (strpos($p, 'help/cap/') === 0) return ['type' => 'capacitor', 'subtype' => '', 'origin' => ''];
    if (strpos($p, 'help/varistor/') === 0) return ['type' => 'varistor', 'subtype' => '', 'origin' => ''];
    if (strpos($p, 'help/ims/') === 0) return ['type' => 'ic', 'subtype' => '', 'origin' => ''];
    if (strpos($p, 'help/swith/') === 0) return ['type' => 'switch', 'subtype' => '', 'origin' => ''];
    if (strpos($p, 'help/transformator/') === 0) return ['type' => 'transformer', 'subtype' => '', 'origin' => ''];

    return ['type' => 'other', 'subtype' => '', 'origin' => ''];
}

function is_reference_article(string $urlPath): bool
{
    $skip = [
        'mark', 'cok', 'uo-parametr', 'korpus', 'import-cap-mark', 'vt-foto',
        'help/.html', 'provoda-cu.html', 'kabel.html', 'krona.html'
    ];
    foreach ($skip as $s) {
        if (strpos(strtolower($urlPath), $s) !== false) {
            return true;
        }
    }
    return false;
}

if ($doParse) {
    $helpHtml = file_get_contents($rootDir . '/help.html');
    $helpUtf8 = iconv('Windows-1251', 'UTF-8//IGNORE', $helpHtml);

    preg_match_all('/<a\s+[^>]*href="(help\/[^"]+)"[^>]*>(.*?)<\/a>/is', $helpUtf8, $matches, PREG_SET_ORDER);

    $records = [];
    $skipped = [];
    $unrecognizedAll = [];
    $emptyPages = [];
    $seenPages = [];

    foreach ($matches as $m) {
        $rawHref = $m[1];
        $linkText = trim(html_entity_decode(strip_tags($m[2]), ENT_QUOTES | ENT_HTML5, 'UTF-8'));
        $parts = explode('#', $rawHref, 2);
        $pageUrl = $parts[0];
        $anchor = $parts[1] ?? '';

        if (is_reference_article($pageUrl)) {
            $skipped[] = "$rawHref ($linkText) — обзорная/справочная статья";
            continue;
        }

        $fullPath = $rootDir . '/' . $pageUrl;
        if (!is_file($fullPath)) {
            $skipped[] = "$rawHref ($linkText) — файл не найден";
            continue;
        }

        // Если на одну страницу несколько якорных ссылок (например, mp25-42.html), парсим файл один раз
        $cls = classify_link($pageUrl, $overrides);
        $rowMode = $overrides['row_mode'][$cls['type']] ?? '';
        if (!isset($seenPages[$pageUrl])) {
            $seenPages[$pageUrl] = parse_component_page($fullPath, $cls['type'], $linkText, $rowMode);
        }
        $parsed = $seenPages[$pageUrl];

        foreach ($parsed['unrecognized'] as $u) {
            $unrecognizedAll[$u] = ($unrecognizedAll[$u] ?? 0) + 1;
        }

        $hasNumeric = false;
        foreach ($parsed['items'] as $it) {
            if (!empty($it['values'])) {
                $hasNumeric = true;
            }
            $compName = $it['name'];
            $vals = $it['values'];

            // Добавляем дискретные атрибуты из классификации
            if ($cls['type'] === 'transistor_bipolar' && $cls['subtype'] !== '') {
                $vals['polarity'] = ['text' => $cls['subtype']];
            }
            if ($cls['type'] === 'thyristor' && $cls['subtype'] !== '') {
                $vals['kind'] = ['text' => $cls['subtype']];
            }
            if (in_array($cls['type'], ['transistor_bipolar', 'diode'], true) && $cls['origin'] !== '') {
                $vals['origin'] = ['text' => $cls['origin']];
            }
            if ($cls['type'] === 'ic') {
                $lp = strtolower($pageUrl);
                if (strpos($lp, 'k155') !== false || strpos($lp, 'ttl') !== false) {
                    $vals['logic_family'] = ['text' => 'ttl'];
                } elseif (strpos($lp, 'k176') !== false || strpos($lp, 'k561') !== false || strpos($lp, 'kmop') !== false) {
                    $vals['logic_family'] = ['text' => 'cmos'];
                } else {
                    $vals['logic_family'] = ['text' => 'analog'];
                }
            }

            // Формируем краткую сводку (без технических key=value)
            $summaryParts = [];
            if ($cls['subtype'] !== '') $summaryParts[] = $cls['subtype'];
            if ($cls['origin'] === 'rus') $summaryParts[] = 'отечественный';
            if ($cls['origin'] === 'foreign') $summaryParts[] = 'зарубежный';

            $records[] = [
                'type_slug' => $cls['type'],
                'name' => $compName,
                'name_norm' => normalize_name_homoglyph($compName),
                'name_translit' => normalize_name_translit($compName),
                'subtype' => $cls['subtype'],
                'origin' => $cls['origin'],
                'page_url' => $pageUrl,
                'anchor' => $anchor,
                'summary' => implode(', ', array_slice($summaryParts, 0, 5)),
                'values' => $vals,
            ];
        }

        if (!$hasNumeric && in_array($cls['type'], ['transistor_bipolar', 'transistor_fet', 'diode', 'zener', 'thyristor', 'resistor', 'capacitor', 'varistor', 'led', 'regulator_ic', 'transformer'], true)) {
            $emptyPages[] = "$pageUrl ($linkText)";
        }
    }

    // Дедупликация по (page_url, name)
    $unique = [];
    foreach ($records as $rec) {
        $key = $rec['page_url'] . '|' . $rec['name'];
        if (!isset($unique[$key])) {
            $unique[$key] = $rec;
        }
    }
    $records = array_values($unique);
    usort($records, static function (array $a, array $b): int {
        return ($a['page_url'] <=> $b['page_url']) ?: ($a['name'] <=> $b['name']);
    });

    // Аудит файлов на диске в help/ vs ссылки в help.html
    $linkedPages = [];
    foreach ($matches as $m) {
        $linkedPages[explode('#', $m[1], 2)[0]] = true;
    }
    $orphanFiles = [];
    $it = new RecursiveIteratorIterator(new RecursiveDirectoryIterator($rootDir . '/help'));
    foreach ($it as $f) {
        if ($f->isFile() && strtolower($f->getExtension()) === 'html' && strpos($f->getPathname(), '_files') === false) {
            $rel = ltrim(str_replace('\\', '/', substr($f->getPathname(), strlen($rootDir))), '/');
            if (!isset($linkedPages[$rel]) && !is_reference_article($rel)) {
                $orphanFiles[] = $rel;
            }
        }
    }
    sort($orphanFiles);

    file_put_contents($outDir . '/parsed.json', json_encode($records, JSON_UNESCAPED_UNICODE | JSON_PRETTY_PRINT));

    $report = [];
    $report[] = "=== ОТЧЁТ ПАРСЕРА help/ ===";
    $report[] = "Ссылок в help.html: " . count($matches);
    $report[] = "Пропущено (обзорные/отсутствующие): " . count($skipped);
    $report[] = "Файлов в help/ без ссылки в help.html: " . count($orphanFiles);
    $report[] = "Уникальных компонентов/модификаций к загрузке: " . count($records);
    $report[] = "Страниц без числовых параметров (в профильных категориях): " . count($emptyPages);
    $report[] = "";
    $report[] = "--- Пропущенные ссылки ---";
    foreach ($skipped as $s) $report[] = "  - $s";
    $report[] = "";
    $report[] = "--- Файлы в help/, не указанные в help.html ---";
    foreach ($orphanFiles as $of) $report[] = "  - $of";
    $report[] = "";
    $report[] = "--- Страницы без числовых параметров ---";
    foreach ($emptyPages as $ep) $report[] = "  - $ep";
    $report[] = "";
    $report[] = "--- Нераспознанные заголовки параметров (частота) ---";
    arsort($unrecognizedAll);
    foreach (array_slice($unrecognizedAll, 0, 60, true) as $lbl => $cnt) {
        $report[] = "  [$cnt] $lbl";
    }
    file_put_contents($outDir . '/report.txt', implode("\n", $report));

    echo "Parsed " . count($records) . " components. Report: tools/out/report.txt\n";
}

if ($doLoad || $doDump) {
    $parsedFile = $outDir . '/parsed.json';
    if (!is_file($parsedFile)) {
        fwrite(STDERR, "Run --parse first\n");
        exit(1);
    }
    $records = json_decode(file_get_contents($parsedFile), true);

    if ($doLoad) {
        $cfg = require $rootDir . '/config/db.php';
        $dsn = sprintf('mysql:host=%s;port=%d;dbname=%s;charset=%s', $cfg['host'], $cfg['port'], $cfg['dbname'], $cfg['charset']);
        $pdo = new PDO($dsn, $cfg['user'], $cfg['pass'], [
            PDO::ATTR_ERRMODE => PDO::ERRMODE_EXCEPTION,
            PDO::ATTR_EMULATE_PREPARES => false,
        ]);

        $typeMap = $pdo->query('SELECT slug, id FROM component_types')->fetchAll(PDO::FETCH_KEY_PAIR);

        $pdo->beginTransaction();
        try {
            $upsertComp = $pdo->prepare('
                INSERT INTO components (type_id, name, name_norm, name_translit, subtype, origin, page_url, anchor, summary)
                VALUES (:type_id, :name, :name_norm, :name_translit, :subtype, :origin, :page_url, :anchor, :summary)
                ON DUPLICATE KEY UPDATE
                    id = LAST_INSERT_ID(id),
                    type_id = VALUES(type_id),
                    name_norm = VALUES(name_norm),
                    name_translit = VALUES(name_translit),
                    subtype = VALUES(subtype),
                    origin = VALUES(origin),
                    anchor = VALUES(anchor),
                    summary = VALUES(summary)
            ');
            $delVals = $pdo->prepare('DELETE FROM component_values WHERE component_id = :cid');
            $insVal = $pdo->prepare('
                INSERT INTO component_values (component_id, attr_key, val_num_min, val_num_max, val_text)
                VALUES (:cid, :attr_key, :vmin, :vmax, :vtext)
            ');

            $activeIds = [];
            foreach ($records as $r) {
                $tid = $typeMap[$r['type_slug']] ?? ($typeMap['other'] ?? null);
                if (!$tid) continue;

                $upsertComp->execute([
                    ':type_id' => $tid,
                    ':name' => $r['name'],
                    ':name_norm' => $r['name_norm'],
                    ':name_translit' => $r['name_translit'],
                    ':subtype' => $r['subtype'],
                    ':origin' => $r['origin'],
                    ':page_url' => $r['page_url'],
                    ':anchor' => $r['anchor'],
                    ':summary' => $r['summary'],
                ]);
                $cid = (int)$pdo->lastInsertId();
                $activeIds[] = $cid;

                $delVals->execute([':cid' => $cid]);
                foreach ($r['values'] as $ak => $av) {
                    $insVal->execute([
                        ':cid' => $cid,
                        ':attr_key' => $ak,
                        ':vmin' => $av['min'] ?? null,
                        ':vmax' => $av['max'] ?? null,
                        ':vtext' => $av['text'] ?? '',
                    ]);
                }
            }

            // Удаление устаревших компонентов, которых больше нет в parsed.json
            if (!empty($activeIds)) {
                $placeholders = implode(',', array_fill(0, count($activeIds), '?'));
                $delOld = $pdo->prepare("DELETE FROM components WHERE id NOT IN ($placeholders)");
                $delOld->execute($activeIds);
            }

            $pdo->commit();
            echo "Loaded " . count($activeIds) . " components into MySQL.\n";
        } catch (Throwable $e) {
            $pdo->rollBack();
            fwrite(STDERR, "DB load error: " . $e->getMessage() . "\n");
            exit(1);
        }
    }

    if ($doDump) {
        usort($records, static function (array $a, array $b): int {
            return ($a['page_url'] <=> $b['page_url']) ?: ($a['name'] <=> $b['name']);
        });

        $sql = [];
        $sql[] = "-- Готовый дамп компонентов (сгенерирован tools/import_help.php --dump)";
        $sql[] = "SET NAMES utf8mb4;";
        $sql[] = "START TRANSACTION;";
        $sql[] = "DELETE FROM `component_values`;";
        $sql[] = "DELETE FROM `components`;";

        $q = static function (string $s): string {
            return "'" . str_replace(["\\", "'", "\r", "\n"], ["\\\\", "\\'", "\\r", "\\n"], $s) . "'";
        };

        $valRows = [];
        $compId = 0;
        foreach ($records as $r) {
            $compId++;
            $sql[] = sprintf(
                "INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) " .
                "SELECT %d, `id`, %s, %s, %s, %s, %s, %s, %s, %s FROM `component_types` WHERE `slug` = %s;",
                $compId, $q($r['name']), $q($r['name_norm']), $q($r['name_translit']), $q($r['subtype']),
                $q($r['origin']), $q($r['page_url']), $q($r['anchor']), $q($r['summary']), $q($r['type_slug'])
            );
            foreach ($r['values'] as $ak => $av) {
                $vmin = isset($av['min']) ? (string)(float)$av['min'] : 'NULL';
                $vmax = isset($av['max']) ? (string)(float)$av['max'] : 'NULL';
                $vtxt = $q((string)($av['text'] ?? ''));
                $valRows[] = sprintf("(%d, %s, %s, %s, %s)", $compId, $q($ak), $vmin, $vmax, $vtxt);
            }
        }

        foreach (array_chunk($valRows, 100) as $chunk) {
            $sql[] = "INSERT INTO `component_values` (`component_id`, `attr_key`, `val_num_min`, `val_num_max`, `val_text`) VALUES\n  " . implode(",\n  ", $chunk) . ";";
        }
        $sql[] = "ALTER TABLE `components` AUTO_INCREMENT = " . ($compId + 1) . ";";
        $sql[] = "COMMIT;";
        file_put_contents($rootDir . '/db/data.sql', implode("\n", $sql) . "\n");
        echo "Generated db/data.sql (" . count($records) . " components).\n";
    }
}
