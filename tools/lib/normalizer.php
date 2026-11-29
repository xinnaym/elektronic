<?php
declare(strict_types=1);

/**
 * Приводит UTF-8 строку (ASCII + кириллица) к нижнему регистру без жёсткой зависимости от mbstring.
 */
function utf8_lower(string $s): string
{
    if (function_exists('mb_strtolower')) {
        return mb_strtolower($s, 'UTF-8');
    }
    static $map = null;
    if ($map === null) {
        $map = [
            'A'=>'a','B'=>'b','C'=>'c','D'=>'d','E'=>'e','F'=>'f','G'=>'g','H'=>'h','I'=>'i','J'=>'j','K'=>'k','L'=>'l','M'=>'m',
            'N'=>'n','O'=>'o','P'=>'p','Q'=>'q','R'=>'r','S'=>'s','T'=>'t','U'=>'u','V'=>'v','W'=>'w','X'=>'x','Y'=>'y','Z'=>'z',
            'А'=>'а','Б'=>'б','В'=>'в','Г'=>'г','Д'=>'д','Е'=>'е','Ё'=>'ё','Ж'=>'ж','З'=>'з','И'=>'и','Й'=>'й',
            'К'=>'к','Л'=>'л','М'=>'м','Н'=>'н','О'=>'о','П'=>'п','Р'=>'р','С'=>'с','Т'=>'т','У'=>'у','Ф'=>'ф',
            'Х'=>'х','Ц'=>'ц','Ч'=>'ч','Ш'=>'ш','Щ'=>'щ','Ъ'=>'ъ','Ы'=>'ы','Ь'=>'ь','Э'=>'э','Ю'=>'ю','Я'=>'я',
        ];
    }
    return strtr($s, $map);
}

/**
 * Нормализация по визуальным двойникам (кириллица -> латиница).
 */
function normalize_name_homoglyph(string $s): string
{
    $s = iconv('UTF-8', 'UTF-8//IGNORE', $s);
    $s = utf8_lower(trim($s));
    $s = preg_replace('/[\s\-_\/]+/u', '', $s) ?? $s;
    $map = [
        'а' => 'a', 'в' => 'b', 'е' => 'e', 'ё' => 'e',
        'к' => 'k', 'м' => 'm', 'н' => 'h', 'о' => 'o',
        'р' => 'p', 'с' => 'c', 'т' => 't', 'у' => 'y',
        'х' => 'x',
    ];
    return strtr($s, $map);
}

/**
 * Фонетическая транслитерация (кириллица -> латиница).
 */
function normalize_name_translit(string $s): string
{
    $s = iconv('UTF-8', 'UTF-8//IGNORE', $s);
    $s = utf8_lower(trim($s));
    $s = preg_replace('/[\s\-_\/]+/u', '', $s) ?? $s;
    $map = [
        'а' => 'a',  'б' => 'b',  'в' => 'v',  'г' => 'g',  'д' => 'd',
        'е' => 'e',  'ё' => 'e',  'ж' => 'zh', 'з' => 'z',  'и' => 'i',
        'й' => 'y',  'к' => 'k',  'л' => 'l',  'м' => 'm',  'н' => 'n',
        'о' => 'o',  'п' => 'p',  'р' => 'r',  'с' => 's',  'т' => 't',
        'у' => 'u',  'ф' => 'f',  'х' => 'h',  'ц' => 'ts', 'ч' => 'ch',
        'ш' => 'sh', 'щ' => 'sch','ъ' => '',   'ы' => 'y',  'ь' => '',
        'э' => 'e',  'ю' => 'yu', 'я' => 'ya',
    ];
    return strtr($s, $map);
}

/**
 * Определяет множитель единицы измерения относительно базовой единицы СИ (В, А, Ом, Ф, Вт, Гц, Дж).
 * Если передан $attrKey, проверяет только единицы соответствующей физической величины.
 */
function detect_unit_multiplier(string $text, string $attrKey = ''): float
{
    // Регистрозависимое различение милли- (м) и мега- (М) до приведения к нижнему регистру
    if ($attrKey === '' || preg_match('/^(r_|r$)/', $attrKey)) {
        if (preg_match('/(?:^|[\s\d,;])мОм(?:$|[\s,;.\)])/u', $text)) return 1e-3;
        if (preg_match('/(?:^|[\s\d,;])МОм(?:$|[\s,;.\)])/u', $text)) return 1e6;
    }
    if ($attrKey === '' || preg_match('/^(p_|p$)/', $attrKey)) {
        if (preg_match('/(?:^|[\s\d,;])мВт(?:$|[\s,;.\)])/u', $text)) return 1e-3;
        if (preg_match('/(?:^|[\s\d,;])МВт(?:$|[\s,;.\)])/u', $text)) return 1e6;
    }
    if ($attrKey === '' || preg_match('/^(f_|f$)/', $attrKey)) {
        if (preg_match('/(?:^|[\s\d,;])мГц(?:$|[\s,;.\)])/u', $text)) return 1e-3;
        if (preg_match('/(?:^|[\s\d,;])МГц(?:$|[\s,;.\)])/u', $text)) return 1e6;
    }

    $t = utf8_lower($text);
    // Нормализуем смешанную кириллицу/латиницу в единицах (напр., мA -> ма)
    $t = strtr($t, ['a' => 'а', 'b' => 'в', 'c' => 'с', 'e' => 'е', 'k' => 'к', 'm' => 'м', 'o' => 'о', 'p' => 'р', 'x' => 'х']);

    $family = '';
    if (preg_match('/^(i_|i$)/', $attrKey)) $family = 'current';
    elseif (preg_match('/^(u_|u$)/', $attrKey)) $family = 'voltage';
    elseif (preg_match('/^(p_|p$)/', $attrKey)) $family = 'power';
    elseif (preg_match('/^(r_|r$)/', $attrKey)) $family = 'res';
    elseif (preg_match('/^(c_|c$)/', $attrKey)) $family = 'cap';
    elseif (preg_match('/^(f_|f$)/', $attrKey)) $family = 'freq';
    elseif (preg_match('/^(t_|t$)/', $attrKey)) $family = 'time';
    elseif ($attrKey === 'luminous_intensity') $family = 'lum';

    if ($family === '' || $family === 'current') {
        if (preg_match('/(?:^|[\s\d,;])(мка|uа)(?:$|[\s,;.\)])/u', $t)) return 1e-6;
        if (preg_match('/(?:^|[\s\d,;])(ма)(?:$|[\s,;.\)])/u', $t)) return 1e-3;
    }
    if ($family === '' || $family === 'voltage') {
        if (preg_match('/(?:^|[\s\d,;])(мв|mv)(?:$|[\s,;.\)])/u', $t)) return 1e-3;
        if (preg_match('/(?:^|[\s\d,;])(кв|kv)(?:$|[\s,;.\)])/u', $t)) return 1e3;
    }
    if ($family === '' || $family === 'power') {
        if (preg_match('/(?:^|[\s\d,;])(мвт|mw)(?:$|[\s,;.\)])/u', $t)) return 1e-3;
        if (preg_match('/(?:^|[\s\d,;])(квт|kw)(?:$|[\s,;.\)])/u', $t)) return 1e3;
    }
    if ($family === '' || $family === 'res') {
        if (preg_match('/(?:^|[\s\d,;])(мом|mω)(?:$|[\s,;.\)])/u', $t)) return 1e6;
        if (preg_match('/(?:^|[\s\d,;])(ком|kω)(?:$|[\s,;.\)])/u', $t)) return 1e3;
    }
    if ($family === '' || $family === 'cap') {
        if (preg_match('/(?:^|[\s\d,;])(пф|pf)(?:$|[\s,;.\)])/u', $t)) return 1e-12;
        if (preg_match('/(?:^|[\s\d,;])(нф|nf)(?:$|[\s,;.\)])/u', $t)) return 1e-9;
        if (preg_match('/(?:^|[\s\d,;])(мкф|uf|µf|μf)(?:$|[\s,;.\)])/u', $t)) return 1e-6;
        if (preg_match('/(?:^|[\s\d,;])(мф|mf)(?:$|[\s,;.\)])/u', $t)) return 1e-3;
    }
    if ($family === '' || $family === 'freq') {
        if (preg_match('/(?:^|[\s\d,;])(ггц|ghz)(?:$|[\s,;.\)])/u', $t)) return 1e9;
        if (preg_match('/(?:^|[\s\d,;])(мгц|mhz)(?:$|[\s,;.\)])/u', $t)) return 1e6;
        if (preg_match('/(?:^|[\s\d,;])(кгц|khz)(?:$|[\s,;.\)])/u', $t)) return 1e3;
    }
    if ($family === 'time') {
        if (preg_match('/(?:^|[\s\d,;])(нс|ns)(?:$|[\s,;.\)])/u', $t)) return 1e-9;
        if (preg_match('/(?:^|[\s\d,;])(мкс|us|µs)(?:$|[\s,;.\)])/u', $t)) return 1e-6;
        if (preg_match('/(?:^|[\s\d,;])(мс|ms)(?:$|[\s,;.\)])/u', $t)) return 1e-3;
    }
    if ($family === 'lum') {
        // Базовая единица для силы света — мкд (милликандела)
        if (preg_match('/(?:^|[\s\d,;])(мккд)(?:$|[\s,;.\)])/u', $t)) return 1e-3;
        if (preg_match('/(?:^|[\s\d,;])(кд)(?:$|[\s,;.\)])/u', $t)) return 1e3;
    }

    return 1.0;
}

/**
 * Парсит число или диапазон ("7...8,5", "<35", "8,2 ... 3*10^6") в ['min' => float, 'max' => float].
 */
function parse_numeric_range(string $raw, float $labelMult = 1.0, string $attrKey = ''): ?array
{
    $s = trim(str_replace(["\xc2\xa0", '&nbsp;'], ' ', $raw));
    if ($s === '' || $s === '-' || $s === '—') {
        return null;
    }

    // Приводим 3·10^6 / 3*10^6 / 3x10^6 к 3e6
    $s = preg_replace('/(\d+(?:[.,]\d+)?)\s*[·×\*x]\s*10\^(-?\d+)/u', '$1e$2', $s);
    $s = str_replace(',', '.', $s);

    $valMult = detect_unit_multiplier($s, $attrKey);
    $mult = ($valMult !== 1.0) ? $valMult : $labelMult;

    // Убираем единицы в конце, чтобы не мешали парсингу
    $numPattern = '([+-]?\d+(?:\.\d+)?(?:[eE][+-]?\d+)?)';

    // Диапазон "от X ... до Y ..." (возможно с разными единицами)
    if (preg_match('/от\s+(.+?)\s+до\s+(.+)/iu', $s, $m)) {
        $p1 = parse_numeric_range($m[1], $labelMult, $attrKey);
        $p2 = parse_numeric_range($m[2], $labelMult, $attrKey);
        if ($p1 !== null && $p2 !== null) {
            return ['min' => min($p1['min'], $p2['min']), 'max' => max($p1['max'], $p2['max'])];
        }
    }

    // Номинал с допуском: 5±0.25
    if (preg_match('/' . $numPattern . '\s*±\s*' . $numPattern . '/u', $s, $m)) {
        $nom = (float)$m[1] * $mult;
        $delta = abs((float)$m[2]) * $mult;
        return ['min' => $nom - $delta, 'max' => $nom + $delta];
    }

    // Диапазон: a ... b / a..b / a - b / a–b
    if (preg_match('/' . $numPattern . '\s*(?:\.{2,3}|–|—|-)\s*' . $numPattern . '/u', $s, $m)) {
        $a = (float)$m[1] * $mult;
        $b = (float)$m[2] * $mult;
        return ['min' => min($a, $b), 'max' => max($a, $b)];
    }

    // Неравенство < X или <= X
    if (preg_match('/^(?:<=|<|не более|до)\s*' . $numPattern . '/iu', $s, $m)) {
        $v = (float)$m[1] * $mult;
        return ['min' => 0.0, 'max' => $v];
    }

    // Неравенство > X или >= X
    if (preg_match('/^(?:>=|>|не менее|от)\s*' . $numPattern . '/iu', $s, $m)) {
        $v = (float)$m[1] * $mult;
        return ['min' => $v, 'max' => $v];
    }

    // Одиночное число
    if (preg_match('/' . $numPattern . '/u', $s, $m)) {
        $v = (float)$m[1] * $mult;
        return ['min' => $v, 'max' => $v];
    }

    return null;
}
