<?php
declare(strict_types=1);

/**
 * Преобразует HTML-таблицу DOMElement в 2D-массив строк с учётом rowspan и colspan.
 */
function table_to_grid(DOMElement $table): array
{
    $grid = [];
    $xpath = new DOMXPath($table->ownerDocument);
    $rows = $xpath->query('.//tr', $table);
    $rIdx = 0;

    foreach ($rows as $tr) {
        if (!isset($grid[$rIdx])) {
            $grid[$rIdx] = [];
        }
        $cIdx = 0;
        foreach ($tr->childNodes as $cell) {
            if (!($cell instanceof DOMElement)) {
                continue;
            }
            $tag = strtolower($cell->tagName);
            if ($tag !== 'td' && $tag !== 'th') {
                continue;
            }
            while (isset($grid[$rIdx][$cIdx])) {
                $cIdx++;
            }
            $rowspan = max(1, (int)$cell->getAttribute('rowspan'));
            $colspan = max(1, (int)$cell->getAttribute('colspan'));
            $text = extract_cell_text($cell);

            for ($r = 0; $r < $rowspan; $r++) {
                for ($c = 0; $c < $colspan; $c++) {
                    $grid[$rIdx + $r][$cIdx + $c] = [
                        'text' => $text,
                        'is_th' => ($tag === 'th'),
                        'colspan' => $colspan,
                        'rowspan' => $rowspan,
                        'origin' => ($r === 0 && $c === 0),
                    ];
                }
            }
            $cIdx += $colspan;
        }
        $rIdx++;
    }

    return $grid;
}

/**
 * Извлекает текст ячейки, сохраняя <sup> как ^N и очищая пробелы.
 */
function extract_cell_text(DOMElement $el): string
{
    $html = '';
    foreach ($el->childNodes as $child) {
        $html .= $el->ownerDocument->saveHTML($child);
    }
    // Заменяем <sup>...</sup> на ^...
    $html = preg_replace('/<sup[^>]*>(.*?)<\/sup>/is', '^$1', $html);
    $html = preg_replace('/<br\s*\/?>/is', ' ', $html);
    $text = html_entity_decode(strip_tags($html), ENT_QUOTES | ENT_HTML5, 'UTF-8');
    $text = iconv('UTF-8', 'UTF-8//IGNORE', $text);
    $text = str_replace("\xc2\xa0", ' ', $text);
    $text = preg_replace('/\s+/u', ' ', $text) ?? $text;
    return trim($text);
}

/**
 * Проверяет, является ли таблица декоративной (с картинками и без параметров).
 */
function is_image_table(DOMElement $table): bool
{
    $imgs = $table->getElementsByTagName('img');
    if ($imgs->length === 0) {
        return false;
    }
    $border = trim($table->getAttribute('border'));
    return ($border === '' || $border === '0');
}

/**
 * Сопоставляет заголовок параметра со стандартным attr_key в зависимости от типа компонента.
 */
function map_label_to_attr(string $typeSlug, string $label): ?string
{
    $l = utf8_lower($label);
    $l = preg_replace('/\s+/u', ' ', $l) ?? $l;

    if ($typeSlug === 'transistor_bipolar') {
        if (preg_match('/коэффициент передачи|h21|hfe/u', $l)) return 'h21e';
        if (preg_match('/коллектор.?база|uкб|ucbo|ucb/u', $l)) return 'u_cb_max';
        if (preg_match('/коллектор.?эмиттер|uкэ|uceo|uce/u', $l)) return 'u_ce_max';
        if (preg_match('/ток коллектора|постоянный ток коллектора|iк max|iк макс|ic max|ic\b/u', $l)) return 'i_c_max';
        if (preg_match('/рассеиваемая мощность|мощность.*коллектора|pк max|pк макс|pc max|pк\b/u', $l)) return 'p_c_max';
        if (preg_match('/граничная частота|fгр|ft\b/u', $l)) return 'f_gr';
    } elseif ($typeSlug === 'transistor_fet') {
        if (preg_match('/сток.?исток|uси|uds|vds/u', $l)) return 'u_ds_max';
        if (preg_match('/ток стока|iс\b|id\b/u', $l)) return 'i_d_max';
        if (preg_match('/мощность|pmax|pс|pd\b/u', $l)) return 'p_max';
    } elseif ($typeSlug === 'diode') {
        if (preg_match('/обратное напряжение|uобр|urrm|vrrm|vr\b/u', $l)) return 'u_rev_max';
        if (preg_match('/прямой ток(?! импульс)|постоянный прямой ток|if\b|imax/u', $l)) return 'i_fwd_max';
        if (preg_match('/напряжение прямое|прямое напряжение|uпрям|uпр|vf\b/u', $l)) return 'u_fwd_max';
    } elseif ($typeSlug === 'zener') {
        if (preg_match('/напряжение стабилизации|uст\b|uz\b/u', $l)) return 'u_stab';
        if (preg_match('/максимальный ток стабилизации|iст max|iст макс|iz max/u', $l)) return 'i_stab_max';
        if (preg_match('/рассеиваемая мощность|pmax|pмакс|pz/u', $l)) return 'p_max';
    } elseif ($typeSlug === 'thyristor') {
        if (preg_match('/в закрытом состоянии|uзс|udrm|vdrm/u', $l)) return 'u_drm';
        if (preg_match('/в открытом состоянии|rms|iос|it\(rms\)/u', $l)) return 'i_rms';
        if (preg_match('/отпирающий ток управления|iу\.отп|igt/u', $l)) return 'i_gate';
    } elseif ($typeSlug === 'resistor') {
        if (preg_match('/сопротивлен/u', $l)) return 'r_nom';
        if (preg_match('/мощност/u', $l)) return 'p_nom';
    } elseif ($typeSlug === 'capacitor') {
        if (preg_match('/емкост|ёмкост/u', $l)) return 'c_nom';
        if (preg_match('/напряжен/u', $l)) return 'u_nom';
    } elseif ($typeSlug === 'varistor') {
        if (preg_match('/uп|классификацион/u', $l)) return 'u_var';
        if (preg_match('/um~|переменное напряжение/u', $l)) return 'u_ac_max';
        if (preg_match('/w,|энерг/u', $l)) return 'energy_max';
    }

    return null;
}

/**
 * Определяет тип HTML-страницы и парсит её таблицы.
 */
function parse_component_page(string $filePath, string $typeSlug, string $defaultName): array
{
    $raw = @file_get_contents($filePath);
    if ($raw === false) {
        return ['items' => [], 'unrecognized' => [], 'error' => 'read_failed'];
    }

    $utf8 = iconv('Windows-1251', 'UTF-8//IGNORE', $raw);
    $utf8 = preg_replace('/charset=windows-1251/i', 'charset=utf-8', $utf8);

    libxml_use_internal_errors(true);
    $dom = new DOMDocument('1.0', 'UTF-8');
    $dom->loadHTML('<?xml encoding="utf-8" ?>' . $utf8, LIBXML_NOERROR | LIBXML_NOWARNING);
    libxml_clear_errors();

    $xpath = new DOMXPath($dom);
    $h1Nodes = $xpath->query('//div[@id="content"]//h1');
    $h1 = $h1Nodes->length > 0 ? trim($h1Nodes->item(0)->textContent) : $defaultName;

    $tables = $xpath->query('//div[@id="content"]//table');
    $items = [];
    $unrecognized = [];

    foreach ($tables as $table) {
        if (!($table instanceof DOMElement) || is_image_table($table)) {
            continue;
        }
        $grid = table_to_grid($table);
        if (count($grid) < 2) {
            continue;
        }

        // Определяем формат таблицы по первой строке
        $row0 = $grid[0];
        $colCount = count($row0);

        // Формат 1: сравнительная таблица модификаций (Параметр | Мод1 | Мод2 | ...)
        if ($colCount >= 3 && preg_match('/^(параметр|характеристика|наименование)/iu', $row0[0]['text'])) {
            $mods = [];
            for ($c = 1; $c < $colCount; $c++) {
                $modName = trim($row0[$c]['text']);
                if ($modName === '') {
                    continue;
                }
                $mods[$c] = ['name' => $modName, 'values' => []];
            }
            $currentPrefix = '';
            for ($r = 1; $r < count($grid); $r++) {
                $row = $grid[$r];
                $label = trim($row[0]['text'] ?? '');
                if ($label === '') {
                    continue;
                }
                // Строка-секция ("Напряжение стабилизации, В:")
                $allEmpty = true;
                for ($c = 1; $c < $colCount; $c++) {
                    if (trim($row[$c]['text'] ?? '') !== '') {
                        $allEmpty = false;
                        break;
                    }
                }
                if ($allEmpty) {
                    $currentPrefix = $label;
                    continue;
                }
                $fullLabel = ($currentPrefix !== '' && strpos($label, 'при ') === 0) ? ($currentPrefix . ' ' . $label) : $label;
                $attrKey = map_label_to_attr($typeSlug, $fullLabel);
                if ($attrKey === null) {
                    $unrecognized[] = $fullLabel;
                    continue;
                }
                $labelMult = detect_unit_multiplier($fullLabel, $attrKey);
                for ($c = 1; $c < $colCount; $c++) {
                    if (!isset($mods[$c])) {
                        continue;
                    }
                    $cellVal = trim($row[$c]['text'] ?? '');
                    $parsed = parse_numeric_range($cellVal, $labelMult, $attrKey);
                    if ($parsed !== null) {
                        if (!isset($mods[$c]['values'][$attrKey])) {
                            $mods[$c]['values'][$attrKey] = $parsed;
                        } else {
                            $mods[$c]['values'][$attrKey]['min'] = min($mods[$c]['values'][$attrKey]['min'], $parsed['min']);
                            $mods[$c]['values'][$attrKey]['max'] = max($mods[$c]['values'][$attrKey]['max'], $parsed['max']);
                        }
                    }
                }
            }
            foreach ($mods as $m) {
                $items[] = $m;
            }
            continue;
        }

        // Формат 2: матричная таблица (заголовки — параметры, строки — модели/ряд номиналов)
        if ($colCount >= 3 && ($row0[0]['is_th'] || preg_match('/^(тип|серия|марка)/iu', $row0[0]['text'])) && !preg_match('/^(параметр|характеристика)/iu', $row0[0]['text'])) {
            $colAttrs = [];
            for ($c = 1; $c < $colCount; $c++) {
                $hdr = $row0[$c]['text'];
                $ak = map_label_to_attr($typeSlug, $hdr);
                $colAttrs[$c] = [
                    'key' => $ak,
                    'mult' => $ak ? detect_unit_multiplier($hdr, $ak) : 1.0,
                    'hdr' => $hdr,
                ];
            }
            $seriesValues = [];
            for ($r = 1; $r < count($grid); $r++) {
                $row = $grid[$r];
                // Пропускаем подзаголовки rowspan/colspan
                if (isset($row[0]['is_th']) && $row[0]['is_th']) {
                    continue;
                }
                for ($c = 0; $c < $colCount; $c++) {
                    $ca = $colAttrs[$c] ?? null;
                    if (!$ca || !$ca['key']) {
                        continue;
                    }
                    $parsed = parse_numeric_range($row[$c]['text'] ?? '', $ca['mult']);
                    if ($parsed !== null) {
                        $k = $ca['key'];
                        if (!isset($seriesValues[$k])) {
                            $seriesValues[$k] = $parsed;
                        } else {
                            $seriesValues[$k]['min'] = min($seriesValues[$k]['min'], $parsed['min']);
                            $seriesValues[$k]['max'] = max($seriesValues[$k]['max'], $parsed['max']);
                        }
                    }
                }
                // Для резисторов (mlt.html) колонка 0 уже содержит мощность!
                if ($typeSlug === 'resistor') {
                    $pAttr = map_label_to_attr($typeSlug, $row0[0]['text']);
                    if ($pAttr) {
                        $parsed0 = parse_numeric_range($row[0]['text'] ?? '', detect_unit_multiplier($row0[0]['text']));
                        if ($parsed0 !== null) {
                            if (!isset($seriesValues[$pAttr])) {
                                $seriesValues[$pAttr] = $parsed0;
                            } else {
                                $seriesValues[$pAttr]['min'] = min($seriesValues[$pAttr]['min'], $parsed0['min']);
                                $seriesValues[$pAttr]['max'] = max($seriesValues[$pAttr]['max'], $parsed0['max']);
                            }
                        }
                    }
                }
            }
            if (!empty($seriesValues)) {
                $items[] = ['name' => $defaultName, 'values' => $seriesValues];
            }
            continue;
        }

        // Формат 3: таблица ключ-значение (2 колонки)
        if ($colCount === 2) {
            $kvValues = [];
            $currentPrefix = '';
            for ($r = 0; $r < count($grid); $r++) {
                $row = $grid[$r];
                $kText = trim($row[0]['text'] ?? '');
                $vText = trim($row[1]['text'] ?? '');
                if ($r === 0 && preg_match('/^параметр/iu', $kText)) {
                    continue;
                }
                if ($kText === $vText && $row[0]['colspan'] >= 2) {
                    $currentPrefix = $kText;
                    continue;
                }
                $fullLabel = $currentPrefix !== '' ? ($currentPrefix . ' ' . $kText) : $kText;
                $attrKey = map_label_to_attr($typeSlug, $fullLabel);
                if ($attrKey === null) {
                    if ($kText !== '' && $vText !== '') {
                        $unrecognized[] = $kText;
                    }
                    continue;
                }
                $parsed = parse_numeric_range($vText, detect_unit_multiplier($fullLabel, $attrKey), $attrKey);
                if ($parsed !== null) {
                    if (!isset($kvValues[$attrKey])) {
                        $kvValues[$attrKey] = $parsed;
                    } else {
                        $kvValues[$attrKey]['min'] = min($kvValues[$attrKey]['min'], $parsed['min']);
                        $kvValues[$attrKey]['max'] = max($kvValues[$attrKey]['max'], $parsed['max']);
                    }
                }
            }
            if (!empty($kvValues)) {
                $items[] = ['name' => $defaultName ?: $h1, 'values' => $kvValues];
            }
        }
    }

    // Если таблицы не дали отдельных модификаций, создаём 1 запись по умолчанию (для поиска по имени)
    if (empty($items)) {
        $items[] = ['name' => $defaultName ?: $h1, 'values' => []];
    }

    return [
        'items' => $items,
        'unrecognized' => array_values(array_unique($unrecognized)),
        'error' => null,
    ];
}
