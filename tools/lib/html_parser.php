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
        if (preg_match('/сопротивлен.*(?:канал|сток.?исток|включен)|rси|rds/u', $l)) return 'r_ds_on';
        if (preg_match('/ток сток|максимальный ток сток|iси max|iси макс|iс max|iс макс|iс\b|id\b/u', $l)) return 'i_d_max';
        if (preg_match('/сток.?исток|uси|uds|vds/u', $l)) return 'u_ds_max';
        if (preg_match('/мощност|pmax|рmax|pси|рси|pс\b|pd\b/u', $l)) return 'p_max';
    } elseif ($typeSlug === 'led') {
        if (preg_match('/цвет/u', $l)) return 'color';
        if (preg_match('/прямое напряжение|uпр/u', $l)) return 'u_fwd';
        if (preg_match('/макс.*прямой ток|iпр\s*макс|iпр\s*мах|iпр,\s*ма/u', $l)) return 'i_fwd_max';
        if (preg_match('/сила света|iv,/u', $l)) return 'luminous_intensity';
    } elseif ($typeSlug === 'regulator_ic') {
        if (preg_match('/выходное напряжение|диапазон выходного напряжения/u', $l)) return 'u_out';
        if (preg_match('/входное напряжение|uвх/u', $l)) return 'u_in_max';
        if (preg_match('/выходной ток|пиковый ток/u', $l)) return 'i_out_max';
        if (preg_match('/падение напряжения/u', $l)) return 'u_drop';
    } elseif ($typeSlug === 'ic') {
        if (preg_match('/напряжение питания|uпит|ucc|vcc/u', $l)) return 'u_cc';
        if (preg_match('/ток потребления|ток покоя/u', $l)) return 'i_cc_max';
        if (preg_match('/время задержки/u', $l)) return 't_pd';
    } elseif ($typeSlug === 'switch') {
        if (preg_match('/напряжение\b(?!.*прочност)/u', $l)) return 'u_max';
        if (preg_match('/сила .*тока|\bток\b/u', $l)) return 'i_max';
        if (preg_match('/сопротивление контакта/u', $l)) return 'r_contact';
    } elseif ($typeSlug === 'transformer') {
        if (preg_match('/мощност/u', $l)) return 'p_nom';
        if (preg_match('/напряжения вторичных|переменное напряжение на обмотке/u', $l)) return 'u_sec';
        if (preg_match('/токи вторичных/u', $l)) return 'i_sec';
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

function normalize_led_color(string $text): ?string
{
    $l = utf8_lower(trim($text));
    if (preg_match('/красн/u', $l)) return 'красный';
    if (preg_match('/ж[её]лт/u', $l)) return 'желтый';
    if (preg_match('/зел[её]н/u', $l)) return 'зеленый';
    if (preg_match('/оранж/u', $l)) return 'оранжевый';
    if (preg_match('/бел/u', $l)) return 'белый';
    return null;
}

function detect_fet_channel(string $text): string
{
    $l = utf8_lower($text);
    if (preg_match('/p-канал|р-канал|p-тип|р-тип|с каналом p/u', $l)) {
        return 'p';
    }
    if (preg_match('/n-канал|н-канал|n-тип|с каналом n/u', $l)) {
        return 'n';
    }
    return '';
}

/**
 * Определяет тип HTML-страницы и парсит её таблицы.
 */
function parse_component_page(string $filePath, string $typeSlug, string $defaultName, string $rowMode = ''): array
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
    $contentNodes = $xpath->query('//div[@id="content"]');
    $pageText = $contentNodes->length > 0 ? $contentNodes->item(0)->textContent : '';
    $fetChannel = ($typeSlug === 'transistor_fet') ? detect_fet_channel($pageText) : '';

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

        // Проверяем, не являются ли колонки 1..N названиями параметров (матричная таблица, где col0="Параметр")
        $paramColsCount = 0;
        for ($c = 1; $c < $colCount; $c++) {
            $hdrTxt = trim($row0[$c]['text'] ?? '');
            if ($hdrTxt !== '' && (map_label_to_attr($typeSlug, $hdrTxt) !== null || preg_match('/,\s*(в|а|ма|мка|вт|мвт|мгц|кгц|пф|мкф|ом|ком|мом|°c)\b/iu', $hdrTxt))) {
                $paramColsCount++;
            }
        }

        // Формат 1: сравнительная таблица модификаций (Параметр | Мод1 | Мод2 | ...)
        if ($colCount >= 3 && $paramColsCount < 2 && preg_match('/^(параметр|характеристика|наименование)/iu', $row0[0]['text'])) {
            $mods = [];
            $valueColIdx = null;
            for ($c = 1; $c < $colCount; $c++) {
                $modName = trim($row0[$c]['text']);
                if ($modName === '') {
                    continue;
                }
                if (preg_match('/^(значени[ея])$/iu', $modName)) {
                    $valueColIdx = $c;
                    continue;
                }
                if (preg_match('/^(маркировк[аи]|обозначени[ея]|услови[ея].*|примечани[ея]|единиц[аы]|ед\.\s*изм\.?|параметр[ы]?|тип|входной.*|выходной.*)$/iu', $modName)) {
                    continue;
                }
                $mods[$c] = ['name' => $modName, 'values' => []];
            }
            if (empty($mods) && $valueColIdx !== null) {
                $mods[$valueColIdx] = ['name' => $defaultName ?: $h1, 'values' => []];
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
        if ($colCount >= 3 && ($row0[0]['is_th'] || preg_match('/^(тип|серия|марка)/iu', $row0[0]['text']) || $paramColsCount >= 2)) {
            $dataStartRow = 1;
            $hasSecondHdr = false;
            if (count($grid) > 2) {
                $r1c0 = trim($grid[1][0]['text'] ?? '');
                if (($grid[1][0]['is_th'] ?? false) || $r1c0 === $row0[0]['text'] || preg_match('/^(тип|серия|марка)/iu', $r1c0)) {
                    $hasSecondHdr = true;
                    $dataStartRow = 2;
                }
            }

            $colAttrs = [];
            for ($c = 1; $c < $colCount; $c++) {
                $hdr = $row0[$c]['text'];
                if ($hasSecondHdr) {
                    $hdr2 = trim($grid[1][$c]['text'] ?? '');
                    if ($hdr2 !== '' && $hdr2 !== $hdr) {
                        $hdr .= ' ' . $hdr2;
                    }
                }
                $ak = map_label_to_attr($typeSlug, $hdr);
                $colAttrs[$c] = [
                    'key' => $ak,
                    'mult' => $ak ? detect_unit_multiplier($hdr, $ak) : 1.0,
                    'hdr' => $hdr,
                ];
            }

            $perRowModels = ($rowMode !== '')
                ? ($rowMode === 'per_row')
                : in_array($typeSlug, ['led', 'transistor_fet', 'transformer'], true);
            $seriesValues = [];
            $rowModels = [];

            for ($r = $dataStartRow; $r < count($grid); $r++) {
                $row = $grid[$r];
                // Пропускаем подзаголовки rowspan/colspan
                if (isset($row[0]['is_th']) && $row[0]['is_th']) {
                    continue;
                }
                $rowModelName = trim($row[0]['text'] ?? '');
                $rowValues = [];

                for ($c = 0; $c < $colCount; $c++) {
                    $ca = $colAttrs[$c] ?? null;
                    if (!$ca || !$ca['key']) {
                        continue;
                    }
                    $k = $ca['key'];
                    $cellTxt = trim($row[$c]['text'] ?? '');
                    if ($k === 'color') {
                        $normCol = normalize_led_color($cellTxt);
                        if ($normCol !== null) {
                            $rowValues['color'] = ['text' => $normCol];
                        }
                        continue;
                    }
                    $parsed = parse_numeric_range($cellTxt, $ca['mult'], $k);
                    if ($parsed !== null) {
                        $target = $perRowModels ? $rowValues : $seriesValues;
                        if (!isset($target[$k])) {
                            $target[$k] = $parsed;
                        } else {
                            $target[$k]['min'] = min($target[$k]['min'], $parsed['min']);
                            $target[$k]['max'] = max($target[$k]['max'], $parsed['max']);
                        }
                        if ($perRowModels) {
                            $rowValues = $target;
                        } else {
                            $seriesValues = $target;
                        }
                    }
                }

                if ($perRowModels && $rowModelName !== '' && !empty($rowValues)) {
                    if (!isset($rowModels[$rowModelName])) {
                        $rowModels[$rowModelName] = $rowValues;
                    } else {
                        foreach ($rowValues as $k => $v) {
                            if (isset($v['text'])) {
                                $rowModels[$rowModelName][$k] = $v;
                            } elseif (!isset($rowModels[$rowModelName][$k])) {
                                $rowModels[$rowModelName][$k] = $v;
                            } else {
                                $rowModels[$rowModelName][$k]['min'] = min($rowModels[$rowModelName][$k]['min'], $v['min']);
                                $rowModels[$rowModelName][$k]['max'] = max($rowModels[$rowModelName][$k]['max'], $v['max']);
                            }
                        }
                    }
                }

                // Для резисторов (mlt.html) колонка 0 уже содержит мощность!
                if ($typeSlug === 'resistor') {
                    $pAttr = map_label_to_attr($typeSlug, $row0[0]['text']);
                    if ($pAttr) {
                        $parsed0 = parse_numeric_range($row[0]['text'] ?? '', detect_unit_multiplier($row0[0]['text'], $pAttr), $pAttr);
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
            if ($perRowModels && !empty($rowModels)) {
                foreach ($rowModels as $mName => $mVals) {
                    $items[] = ['name' => $mName, 'values' => $mVals];
                }
            } elseif (!empty($seriesValues)) {
                $items[] = ['name' => $defaultName, 'values' => $seriesValues];
            }
            continue;
        }

        // Формат 3а: 3-колоночная таблица (Наименование | Обозначение | Значение)
        if ($colCount === 3 && preg_match('/обознач/iu', $row0[1]['text'] ?? '') && preg_match('/значен/iu', $row0[2]['text'] ?? '')) {
            $kvValues = [];
            for ($r = 1; $r < count($grid); $r++) {
                $row = $grid[$r];
                $label = trim(($row[0]['text'] ?? '') . ' ' . ($row[1]['text'] ?? ''));
                $vText = trim($row[2]['text'] ?? '');
                $attrKey = map_label_to_attr($typeSlug, $label);
                if ($attrKey === null) {
                    continue;
                }
                $parsed = parse_numeric_range($vText, detect_unit_multiplier($label, $attrKey), $attrKey);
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
            continue;
        }

        // Формат 3б: 4-колоночная таблица (Параметр | Мин | Ном | Макс), напр. stab-78.html
        if ($colCount === 4 && preg_match('/^параметр/iu', $row0[0]['text'] ?? '') && preg_match('/мин/iu', $row0[1]['text'] ?? '') && preg_match('/макс/iu', $row0[3]['text'] ?? '')) {
            $kvValues = [];
            for ($r = 1; $r < count($grid); $r++) {
                $row = $grid[$r];
                $kText = trim($row[0]['text'] ?? '');
                $attrKey = map_label_to_attr($typeSlug, $kText);
                if ($attrKey === null) {
                    continue;
                }
                $mult = detect_unit_multiplier($kText, $attrKey);
                $vals = [];
                foreach ([1, 2, 3] as $ci) {
                    $p = parse_numeric_range($row[$ci]['text'] ?? '', $mult, $attrKey);
                    if ($p !== null) {
                        $vals[] = $p['min'];
                        $vals[] = $p['max'];
                    }
                }
                if (!empty($vals)) {
                    $kvValues[$attrKey] = ['min' => min($vals), 'max' => max($vals)];
                }
            }
            if (!empty($kvValues)) {
                $items[] = ['name' => $defaultName ?: $h1, 'values' => $kvValues];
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
                if ($attrKey === null && $currentPrefix !== '') {
                    // В некоторых таблицах (kp302.html) подзаголовок-секция содержит параметр, а kText — марку
                    $attrKey = map_label_to_attr($typeSlug, $currentPrefix);
                    if ($attrKey !== null) {
                        $fullLabel = $currentPrefix;
                    }
                }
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

    if ($fetChannel !== '') {
        foreach ($items as &$itRef) {
            if (!isset($itRef['values']['channel'])) {
                $itRef['values']['channel'] = ['text' => $fetChannel];
            }
        }
        unset($itRef);
    }

    return [
        'items' => $items,
        'unrecognized' => array_values(array_unique($unrecognized)),
        'error' => null,
    ];
}
