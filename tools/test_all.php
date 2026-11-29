<?php
declare(strict_types=1);

if (PHP_SAPI !== 'cli') {
    http_response_code(403);
    exit("CLI only\n");
}

require_once __DIR__ . '/lib/normalizer.php';
require_once __DIR__ . '/lib/html_parser.php';

$root = dirname(__DIR__);
$failures = 0;

function assert_eq($actual, $expected, string $label): void
{
    global $failures;
    if ($actual !== $expected) {
        $failures++;
        echo "[FAIL] $label: expected " . var_export($expected, true) . ", got " . var_export($actual, true) . "\n";
    } else {
        echo "[PASS] $label\n";
    }
}

function assert_approx(float $actual, float $expected, string $label): void
{
    global $failures;
    $eps = max(1e-12, abs($expected) * 1e-6);
    if (abs($actual - $expected) > $eps) {
        $failures++;
        echo "[FAIL] $label: expected ~$expected, got $actual\n";
    } else {
        echo "[PASS] $label\n";
    }
}

// 1. Тесты нормализации имён
assert_eq(normalize_name_homoglyph('КТ315А'), 'kt315a', 'homoglyph КТ315А');
assert_eq(normalize_name_homoglyph('1Н4007'), '1h4007', 'homoglyph 1Н4007');
assert_eq(normalize_name_translit('1Н4007'), '1n4007', 'translit 1Н4007');
assert_eq(normalize_name_translit('Д814А'), 'd814a', 'translit Д814А');

// 2. Тесты парсинга чисел и единиц СИ
$r1 = parse_numeric_range('7...8,5 В');
assert_approx($r1['min'], 7.0, 'range 7...8,5 min');
assert_approx($r1['max'], 8.5, 'range 7...8,5 max');

$r2 = parse_numeric_range('1000 мА');
assert_approx($r2['min'], 1.0, '1000 мА -> 1.0 А');

$r3 = parse_numeric_range('8,2 ... 3·10^6', 1.0);
assert_approx($r3['min'], 8.2, '8,2 ... 3·10^6 min');
assert_approx($r3['max'], 3000000.0, '8,2 ... 3·10^6 max');

$r4 = parse_numeric_range('<35', 1e-3);
assert_approx($r4['max'], 0.035, '<35 мА -> 0.035 А');

// 3. Золотые тесты парсера на реальных страницах
// 3.1 Диод 1N4007 (таблица ключ-значение)
$p1 = parse_component_page($root . '/help/vd/1n4007.html', 'diode', '1N4007');
assert_eq(count($p1['items']), 1, '1N4007 items count');
assert_approx($p1['items'][0]['values']['u_rev_max']['max'] ?? -1, 1000.0, '1N4007 u_rev_max');
assert_approx($p1['items'][0]['values']['i_fwd_max']['max'] ?? -1, 1.0, '1N4007 i_fwd_max');
assert_approx($p1['items'][0]['values']['u_fwd_max']['max'] ?? -1, 1.1, '1N4007 u_fwd_max');

// 3.2 Стабилитрон Д814 (сравнительная таблица модификаций)
$p2 = parse_component_page($root . '/help/stab/d814.html', 'zener', 'Д814');
assert_eq(count($p2['items']) >= 5, true, 'D814 >= 5 modifications');
assert_approx($p2['items'][0]['values']['u_stab']['min'] ?? -1, 6.0, 'D814А u_stab min');
assert_approx($p2['items'][0]['values']['u_stab']['max'] ?? -1, 9.5, 'D814А u_stab max');

// 3.3 Симистор BT136-600 (сравнительная таблица с <35 мА)
$p3 = parse_component_page($root . '/help/tiristor/bt136-600.html', 'thyristor', 'BT136-600');
assert_eq(count($p3['items']), 3, 'BT136-600 3 variants');
assert_approx($p3['items'][0]['values']['u_drm']['max'] ?? -1, 600.0, 'BT136-600 u_drm');
assert_approx($p3['items'][0]['values']['i_rms']['max'] ?? -1, 4.0, 'BT136-600 i_rms');

// 3.4 Резистор МЛТ (матричная таблица с rowspan/colspan)
$p4 = parse_component_page($root . '/help/rezistor/mlt.html', 'resistor', 'МЛТ');
assert_approx($p4['items'][0]['values']['p_nom']['min'] ?? -1, 0.125, 'MLT p_nom min');
assert_approx($p4['items'][0]['values']['r_nom']['min'] ?? -1, 1.0, 'MLT r_nom min');

// 3.5 Варистор TVR (матричная таблица с rowspan)
$p5 = parse_component_page($root . '/help/varistor/tvr.html', 'varistor', 'TVR');
assert_approx($p5['items'][0]['values']['u_var']['min'] ?? -1, 18.0, 'TVR u_var min');

// 4. Граничный допуск DOUBLE (100 нФ == 1e-7 Ф) и отрицательные границы
$dbVal = 1e-7;
$userVal = 100.0 * 1e-9;
$tol = abs($userVal) * 1e-9;
assert_eq($dbVal >= ($userVal - $tol), true, 'DOUBLE boundary 100nF >= 1e-7');
assert_eq($dbVal <= ($userVal + $tol), true, 'DOUBLE boundary 100nF <= 1e-7');

$negDb = -55.0;
$negUser = -55.0;
$negTol = abs($negUser) * 1e-9;
assert_eq($negDb >= ($negUser - $negTol), true, 'DOUBLE negative boundary -55 >= -55 - tol');
assert_eq($negDb <= ($negUser + $negTol), true, 'DOUBLE negative boundary -55 <= -55 + tol');

// 4.1 Регистрозависимость единиц измерения (мОм vs МОм, мВт vs МВт, мГц vs МГц)
assert_approx(detect_unit_multiplier('850 мОм', 'r_ds_on'), 1e-3, 'unit mOhm = 1e-3');
assert_approx(detect_unit_multiplier('10 МОм', 'r_nom'), 1e6, 'unit MOhm = 1e6');
assert_approx(detect_unit_multiplier('300 мВт', 'p_max'), 1e-3, 'unit mW = 1e-3');
assert_approx(detect_unit_multiplier('2 МВт', 'p_nom'), 1e6, 'unit MW = 1e6');
assert_approx(detect_unit_multiplier('50 мГц', 'f_gr'), 1e-3, 'unit mHz = 1e-3');
assert_approx(detect_unit_multiplier('100 МГц', 'f_gr'), 1e6, 'unit MHz = 1e6');

// 4.2 Золотые тесты новых категорий
$pFet = parse_component_page($root . '/help/vt/vt-field/irf520.html', 'transistor_fet', 'IRF520', 'per_row');
assert_approx($pFet['items'][0]['values']['u_ds_max']['max'] ?? -1, 100.0, 'IRF520 u_ds_max');
assert_approx($pFet['items'][0]['values']['r_ds_on']['max'] ?? -1, 0.27, 'IRF520 r_ds_on');

$pLed = parse_component_page($root . '/help/vd/al307.html', 'led', 'АЛ307', 'per_row');
assert_eq(count($pLed['items']) >= 10, true, 'AL307 >= 10 modifications');

$pReg = parse_component_page($root . '/help/stab/lm317.html', 'regulator_ic', 'LM317');
assert_approx($pReg['items'][0]['values']['i_out_max']['max'] ?? -1, 1.5, 'LM317 i_out_max');

$pSw = parse_component_page($root . '/help/swith/mp.html', 'switch', 'МП3, МП9');
assert_approx($pSw['items'][0]['values']['u_max']['max'] ?? -1, 250.0, 'MP u_max');

$pTr = parse_component_page($root . '/help/transformator/trans-tvk110.html', 'transformer', 'ТВК-110', 'per_row');
assert_eq(count($pTr['items']), 3, 'TVK-110 3 modifications');

// 5. Целостность parsed.json и db/data.sql
$parsedFile = __DIR__ . '/out/parsed.json';
assert_eq(is_file($parsedFile), true, 'parsed.json exists');
$parsed = json_decode((string)file_get_contents($parsedFile), true);
assert_eq(is_array($parsed) && count($parsed) > 200, true, 'parsed.json has >200 items');

$missingFiles = 0;
foreach ($parsed as $rec) {
    if (!is_file($root . '/' . $rec['page_url'])) {
        $missingFiles++;
    }
}
assert_eq($missingFiles, 0, 'all page_url files exist on disk');

$dataSql = $root . '/db/data.sql';
assert_eq(is_file($dataSql), true, 'db/data.sql exists');
$headSql = (string)file_get_contents($dataSql, false, null, 0, 200);
assert_eq(strpos($headSql, 'SET NAMES utf8mb4;') !== false, true, 'db/data.sql starts with SET NAMES utf8mb4');

echo "\nTotal failures: $failures\n";
exit($failures > 0 ? 1 : 0);
