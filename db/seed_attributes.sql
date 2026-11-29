-- Анкета категорий и характеристик компонентов
SET NAMES utf8mb4;

INSERT INTO `component_types` (`slug`, `name_ru`, `has_specs`, `notice_ru`, `sort_order`) VALUES
('transistor_bipolar', 'Биполярные транзисторы', 1, '', 10),
('transistor_fet', 'Полевые транзисторы', 1, '', 20),
('diode', 'Диоды и диодные сборки', 1, '', 30),
('zener', 'Стабилитроны', 1, '', 40),
('thyristor', 'Тиристоры (динисторы, тринисторы, симисторы)', 1, '', 50),
('resistor', 'Резисторы', 1, 'Примечание: для серий резисторов поиск выполняется по диапазону номинальных сопротивлений (наличие конкретного номинала из ряда E24/E96 зависит от серии).', 60),
('capacitor', 'Конденсаторы', 1, 'Примечание: для серий конденсаторов указан диапазон допустимых ёмкостей и напряжений.', 70),
('varistor', 'Варисторы', 1, '', 80),
('led', 'Светодиоды', 1, '', 90),
('regulator_ic', 'Стабилизаторы интегральные', 1, '', 100),
('ic', 'Микросхемы (ТТЛ, КМОП, аналоговые)', 1, 'Примечание: для сводных таблиц аналогов (ТТЛ/КМОП) и серий без общих параметров доступен поиск по названию.', 110),
('switch', 'Переключатели', 1, 'Примечание: для серий без таблиц электрических параметров (П, Т, МТ, ТВ1-4, ТП1-2) доступен поиск по названию.', 120),
('transformer', 'Трансформаторы', 1, '', 130)
ON DUPLICATE KEY UPDATE
  `name_ru` = VALUES(`name_ru`),
  `has_specs` = VALUES(`has_specs`),
  `notice_ru` = VALUES(`notice_ru`),
  `sort_order` = VALUES(`sort_order`);

DELETE FROM `component_types` WHERE `slug` = 'other';

-- Биполярные транзисторы
INSERT INTO `component_attributes` (`type_id`, `attr_key`, `label_ru`, `unit`, `unit_multipliers_json`, `input_type`, `match_mode`, `options_json`, `placeholder`, `sort_order`)
SELECT t.id, a.attr_key, a.label_ru, a.unit, a.mult, a.input_type, a.match_mode, a.opts, a.ph, a.ord
FROM `component_types` t
JOIN (
  SELECT 'polarity' AS attr_key, 'Структура' AS label_ru, '' AS unit, NULL AS mult, 'select' AS input_type, 'exact' AS match_mode, '[["","Любая"],["p-n-p","p-n-p"],["n-p-n","n-p-n"]]' AS opts, '' AS ph, 10 AS ord
  UNION ALL SELECT 'origin', 'Происхождение', '', NULL, 'select', 'exact', '[["","Любое"],["rus","Отечественные"],["foreign","Зарубежные"]]', '', 20
  UNION ALL SELECT 'u_cb_max', 'Uкб max (не менее)', 'В', NULL, 'gte', 'gte', NULL, 'например, 30', 30
  UNION ALL SELECT 'u_ce_max', 'Uкэ max (не менее)', 'В', NULL, 'gte', 'gte', NULL, 'например, 30', 35
  UNION ALL SELECT 'i_c_max', 'Iк max (не менее)', 'А', '[["0.001","мА"],["1","А"]]', 'gte', 'gte', NULL, 'например, 100', 40
  UNION ALL SELECT 'p_c_max', 'Pк max (не менее)', 'Вт', '[["0.001","мВт"],["1","Вт"]]', 'gte', 'gte', NULL, 'например, 0.3', 50
  UNION ALL SELECT 'h21e', 'Коэффициент передачи тока h21э', '', NULL, 'overlap', 'overlap', NULL, 'от|до', 60
  UNION ALL SELECT 'f_gr', 'Граничная частота fгр (не менее)', 'Гц', '[["1000000","МГц"],["1000","кГц"]]', 'gte', 'gte', NULL, 'например, 100', 70
) a
WHERE t.slug = 'transistor_bipolar'
ON DUPLICATE KEY UPDATE
  `label_ru` = VALUES(`label_ru`), `unit` = VALUES(`unit`), `unit_multipliers_json` = VALUES(`unit_multipliers_json`),
  `input_type` = VALUES(`input_type`), `match_mode` = VALUES(`match_mode`), `options_json` = VALUES(`options_json`),
  `placeholder` = VALUES(`placeholder`), `sort_order` = VALUES(`sort_order`);

-- Полевые транзисторы
INSERT INTO `component_attributes` (`type_id`, `attr_key`, `label_ru`, `unit`, `unit_multipliers_json`, `input_type`, `match_mode`, `options_json`, `placeholder`, `sort_order`)
SELECT t.id, a.attr_key, a.label_ru, a.unit, a.mult, a.input_type, a.match_mode, a.opts, a.ph, a.ord
FROM `component_types` t
JOIN (
  SELECT 'channel' AS attr_key, 'Тип канала' AS label_ru, '' AS unit, NULL AS mult, 'select' AS input_type, 'exact' AS match_mode, '[["","Любой"],["n","n-канал"],["p","p-канал"]]' AS opts, '' AS ph, 10 AS ord
  UNION ALL SELECT 'u_ds_max', 'Uси max (не менее)', 'В', NULL, 'gte', 'gte', NULL, 'например, 50', 20
  UNION ALL SELECT 'i_d_max', 'Iс max (не менее)', 'А', '[["0.001","мА"],["1","А"]]', 'gte', 'gte', NULL, 'например, 5', 30
  UNION ALL SELECT 'p_max', 'Мощность Pmax (не менее)', 'Вт', '[["0.001","мВт"],["1","Вт"]]', 'gte', 'gte', NULL, 'например, 1', 40
  UNION ALL SELECT 'r_ds_on', 'Сопротивление канала Rси (не более)', 'Ом', '[["1","Ом"],["0.001","мОм"]]', 'lte', 'lte', NULL, 'например, 0.3', 50
) a
WHERE t.slug = 'transistor_fet'
ON DUPLICATE KEY UPDATE
  `label_ru` = VALUES(`label_ru`), `unit` = VALUES(`unit`), `unit_multipliers_json` = VALUES(`unit_multipliers_json`),
  `input_type` = VALUES(`input_type`), `match_mode` = VALUES(`match_mode`), `options_json` = VALUES(`options_json`),
  `placeholder` = VALUES(`placeholder`), `sort_order` = VALUES(`sort_order`);

-- Диоды и диодные сборки
INSERT INTO `component_attributes` (`type_id`, `attr_key`, `label_ru`, `unit`, `unit_multipliers_json`, `input_type`, `match_mode`, `options_json`, `placeholder`, `sort_order`)
SELECT t.id, a.attr_key, a.label_ru, a.unit, a.mult, a.input_type, a.match_mode, a.opts, a.ph, a.ord
FROM `component_types` t
JOIN (
  SELECT 'origin' AS attr_key, 'Происхождение' AS label_ru, '' AS unit, NULL AS mult, 'select' AS input_type, 'exact' AS match_mode, '[["","Любое"],["rus","Отечественные"],["foreign","Зарубежные"]]' AS opts, '' AS ph, 10 AS ord
  UNION ALL SELECT 'u_rev_max', 'Обратное напряжение Uобр max (не менее)', 'В', NULL, 'gte', 'gte', NULL, 'например, 400', 20
  UNION ALL SELECT 'i_fwd_max', 'Прямой ток Iпр max (не менее)', 'А', '[["0.001","мА"],["1","А"]]', 'gte', 'gte', NULL, 'например, 1', 30
  UNION ALL SELECT 'u_fwd_max', 'Прямое напряжение Uпр (не более)', 'В', NULL, 'lte', 'lte', NULL, 'например, 1.1', 40
) a
WHERE t.slug = 'diode'
ON DUPLICATE KEY UPDATE
  `label_ru` = VALUES(`label_ru`), `unit` = VALUES(`unit`), `unit_multipliers_json` = VALUES(`unit_multipliers_json`),
  `input_type` = VALUES(`input_type`), `match_mode` = VALUES(`match_mode`), `options_json` = VALUES(`options_json`),
  `placeholder` = VALUES(`placeholder`), `sort_order` = VALUES(`sort_order`);

-- Стабилитроны
INSERT INTO `component_attributes` (`type_id`, `attr_key`, `label_ru`, `unit`, `unit_multipliers_json`, `input_type`, `match_mode`, `options_json`, `placeholder`, `sort_order`)
SELECT t.id, a.attr_key, a.label_ru, a.unit, a.mult, a.input_type, a.match_mode, a.opts, a.ph, a.ord
FROM `component_types` t
JOIN (
  SELECT 'u_stab' AS attr_key, 'Напряжение стабилизации Uст, В' AS label_ru, 'В' AS unit, NULL AS mult, 'overlap' AS input_type, 'overlap' AS match_mode, NULL AS opts, 'от|до' AS ph, 10 AS ord
  UNION ALL SELECT 'i_stab_max', 'Макс. ток стабилизации Iст max (не менее)', 'А', '[["0.001","мА"],["1","А"]]', 'gte', 'gte', NULL, 'например, 20', 20
  UNION ALL SELECT 'p_max', 'Рассеиваемая мощность Pmax (не менее)', 'Вт', '[["0.001","мВт"],["1","Вт"]]', 'gte', 'gte', NULL, 'например, 0.3', 30
) a
WHERE t.slug = 'zener'
ON DUPLICATE KEY UPDATE
  `label_ru` = VALUES(`label_ru`), `unit` = VALUES(`unit`), `unit_multipliers_json` = VALUES(`unit_multipliers_json`),
  `input_type` = VALUES(`input_type`), `match_mode` = VALUES(`match_mode`), `options_json` = VALUES(`options_json`),
  `placeholder` = VALUES(`placeholder`), `sort_order` = VALUES(`sort_order`);

-- Тиристоры
INSERT INTO `component_attributes` (`type_id`, `attr_key`, `label_ru`, `unit`, `unit_multipliers_json`, `input_type`, `match_mode`, `options_json`, `placeholder`, `sort_order`)
SELECT t.id, a.attr_key, a.label_ru, a.unit, a.mult, a.input_type, a.match_mode, a.opts, a.ph, a.ord
FROM `component_types` t
JOIN (
  SELECT 'kind' AS attr_key, 'Вид' AS label_ru, '' AS unit, NULL AS mult, 'select' AS input_type, 'exact' AS match_mode, '[["","Любой"],["dinistor","Динистор"],["trinistor","Тринистор"],["simistor","Симистор"]]' AS opts, '' AS ph, 10 AS ord
  UNION ALL SELECT 'u_drm', 'Напряжение в закрытом состоянии (не менее)', 'В', NULL, 'gte', 'gte', NULL, 'например, 400', 20
  UNION ALL SELECT 'i_rms', 'Ток в открытом состоянии (не менее)', 'А', '[["1","А"],["0.001","мА"]]', 'gte', 'gte', NULL, 'например, 4', 30
  UNION ALL SELECT 'i_gate', 'Отпирающий ток управления (не более)', 'А', '[["0.001","мА"],["1","А"]]', 'lte', 'lte', NULL, 'например, 35', 40
) a
WHERE t.slug = 'thyristor'
ON DUPLICATE KEY UPDATE
  `label_ru` = VALUES(`label_ru`), `unit` = VALUES(`unit`), `unit_multipliers_json` = VALUES(`unit_multipliers_json`),
  `input_type` = VALUES(`input_type`), `match_mode` = VALUES(`match_mode`), `options_json` = VALUES(`options_json`),
  `placeholder` = VALUES(`placeholder`), `sort_order` = VALUES(`sort_order`);

-- Резисторы
INSERT INTO `component_attributes` (`type_id`, `attr_key`, `label_ru`, `unit`, `unit_multipliers_json`, `input_type`, `match_mode`, `options_json`, `placeholder`, `sort_order`)
SELECT t.id, a.attr_key, a.label_ru, a.unit, a.mult, a.input_type, a.match_mode, a.opts, a.ph, a.ord
FROM `component_types` t
JOIN (
  SELECT 'r_nom' AS attr_key, 'Сопротивление' AS label_ru, 'Ом' AS unit, '[["1","Ом"],["1000","кОм"],["1000000","МОм"]]' AS mult, 'overlap' AS input_type, 'overlap' AS match_mode, NULL AS opts, 'от|до' AS ph, 10 AS ord
  UNION ALL SELECT 'p_nom', 'Номинальная мощность (не менее)', 'Вт', NULL, 'gte', 'gte', NULL, 'например, 0.25', 20
) a
WHERE t.slug = 'resistor'
ON DUPLICATE KEY UPDATE
  `label_ru` = VALUES(`label_ru`), `unit` = VALUES(`unit`), `unit_multipliers_json` = VALUES(`unit_multipliers_json`),
  `input_type` = VALUES(`input_type`), `match_mode` = VALUES(`match_mode`), `options_json` = VALUES(`options_json`),
  `placeholder` = VALUES(`placeholder`), `sort_order` = VALUES(`sort_order`);

-- Конденсаторы
INSERT INTO `component_attributes` (`type_id`, `attr_key`, `label_ru`, `unit`, `unit_multipliers_json`, `input_type`, `match_mode`, `options_json`, `placeholder`, `sort_order`)
SELECT t.id, a.attr_key, a.label_ru, a.unit, a.mult, a.input_type, a.match_mode, a.opts, a.ph, a.ord
FROM `component_types` t
JOIN (
  SELECT 'c_nom' AS attr_key, 'Ёмкость' AS label_ru, 'Ф' AS unit, '[["1e-12","пФ"],["1e-9","нФ"],["1e-6","мкФ"]]' AS mult, 'overlap' AS input_type, 'overlap' AS match_mode, NULL AS opts, 'от|до' AS ph, 10 AS ord
  UNION ALL SELECT 'u_nom', 'Номинальное напряжение (не менее)', 'В', NULL, 'gte', 'gte', NULL, 'например, 16', 20
) a
WHERE t.slug = 'capacitor'
ON DUPLICATE KEY UPDATE
  `label_ru` = VALUES(`label_ru`), `unit` = VALUES(`unit`), `unit_multipliers_json` = VALUES(`unit_multipliers_json`),
  `input_type` = VALUES(`input_type`), `match_mode` = VALUES(`match_mode`), `options_json` = VALUES(`options_json`),
  `placeholder` = VALUES(`placeholder`), `sort_order` = VALUES(`sort_order`);

-- Варисторы
INSERT INTO `component_attributes` (`type_id`, `attr_key`, `label_ru`, `unit`, `unit_multipliers_json`, `input_type`, `match_mode`, `options_json`, `placeholder`, `sort_order`)
SELECT t.id, a.attr_key, a.label_ru, a.unit, a.mult, a.input_type, a.match_mode, a.opts, a.ph, a.ord
FROM `component_types` t
JOIN (
  SELECT 'u_var' AS attr_key, 'Классификационное напряжение Uп, В' AS label_ru, 'В' AS unit, NULL AS mult, 'overlap' AS input_type, 'overlap' AS match_mode, NULL AS opts, 'от|до' AS ph, 10 AS ord
  UNION ALL SELECT 'u_ac_max', 'Макс. переменное напряжение U~, В (не менее)', 'В', NULL, 'gte', 'gte', NULL, 'например, 250', 20
  UNION ALL SELECT 'energy_max', 'Поглощаемая энергия W, Дж (не менее)', 'Дж', NULL, 'gte', 'gte', NULL, 'например, 2', 30
) a
WHERE t.slug = 'varistor'
ON DUPLICATE KEY UPDATE
  `label_ru` = VALUES(`label_ru`), `unit` = VALUES(`unit`), `unit_multipliers_json` = VALUES(`unit_multipliers_json`),
  `input_type` = VALUES(`input_type`), `match_mode` = VALUES(`match_mode`), `options_json` = VALUES(`options_json`),
  `placeholder` = VALUES(`placeholder`), `sort_order` = VALUES(`sort_order`);

-- Светодиоды
INSERT INTO `component_attributes` (`type_id`, `attr_key`, `label_ru`, `unit`, `unit_multipliers_json`, `input_type`, `match_mode`, `options_json`, `placeholder`, `sort_order`)
SELECT t.id, a.attr_key, a.label_ru, a.unit, a.mult, a.input_type, a.match_mode, a.opts, a.ph, a.ord
FROM `component_types` t
JOIN (
  SELECT 'color' AS attr_key, 'Цвет свечения' AS label_ru, '' AS unit, NULL AS mult, 'select' AS input_type, 'exact' AS match_mode, '[["","Любой"],["красный","Красный"],["желтый","Жёлтый"],["зеленый","Зелёный"],["оранжевый","Оранжевый"],["белый","Белый"]]' AS opts, '' AS ph, 10 AS ord
  UNION ALL SELECT 'u_fwd', 'Прямое напряжение Uпр (не более)', 'В', NULL, 'lte', 'lte', NULL, 'например, 2.5', 20
  UNION ALL SELECT 'i_fwd_max', 'Макс. прямой ток Iпр max (не менее)', 'А', '[["0.001","мА"],["1","А"]]', 'gte', 'gte', NULL, 'например, 20', 30
  UNION ALL SELECT 'luminous_intensity', 'Сила света (не менее)', 'мкд', '[["1","мкд"],["0.001","мккд"]]', 'gte', 'gte', NULL, 'например, 5', 40
) a
WHERE t.slug = 'led'
ON DUPLICATE KEY UPDATE
  `label_ru` = VALUES(`label_ru`), `unit` = VALUES(`unit`), `unit_multipliers_json` = VALUES(`unit_multipliers_json`),
  `input_type` = VALUES(`input_type`), `match_mode` = VALUES(`match_mode`), `options_json` = VALUES(`options_json`),
  `placeholder` = VALUES(`placeholder`), `sort_order` = VALUES(`sort_order`);

-- Стабилизаторы интегральные
INSERT INTO `component_attributes` (`type_id`, `attr_key`, `label_ru`, `unit`, `unit_multipliers_json`, `input_type`, `match_mode`, `options_json`, `placeholder`, `sort_order`)
SELECT t.id, a.attr_key, a.label_ru, a.unit, a.mult, a.input_type, a.match_mode, a.opts, a.ph, a.ord
FROM `component_types` t
JOIN (
  SELECT 'u_out' AS attr_key, 'Выходное напряжение Uвых, В' AS label_ru, 'В' AS unit, NULL AS mult, 'overlap' AS input_type, 'overlap' AS match_mode, NULL AS opts, 'от|до' AS ph, 10 AS ord
  UNION ALL SELECT 'u_in_max', 'Макс. входное напряжение Uвх max (не менее)', 'В', NULL, 'gte', 'gte', NULL, 'например, 35', 20
  UNION ALL SELECT 'i_out_max', 'Макс. выходной ток Iвых max (не менее)', 'А', '[["1","А"],["0.001","мА"]]', 'gte', 'gte', NULL, 'например, 1.5', 30
  UNION ALL SELECT 'u_drop', 'Мин. падение напряжения (не более)', 'В', NULL, 'lte', 'lte', NULL, 'например, 2', 40
) a
WHERE t.slug = 'regulator_ic'
ON DUPLICATE KEY UPDATE
  `label_ru` = VALUES(`label_ru`), `unit` = VALUES(`unit`), `unit_multipliers_json` = VALUES(`unit_multipliers_json`),
  `input_type` = VALUES(`input_type`), `match_mode` = VALUES(`match_mode`), `options_json` = VALUES(`options_json`),
  `placeholder` = VALUES(`placeholder`), `sort_order` = VALUES(`sort_order`);

-- Микросхемы
INSERT INTO `component_attributes` (`type_id`, `attr_key`, `label_ru`, `unit`, `unit_multipliers_json`, `input_type`, `match_mode`, `options_json`, `placeholder`, `sort_order`)
SELECT t.id, a.attr_key, a.label_ru, a.unit, a.mult, a.input_type, a.match_mode, a.opts, a.ph, a.ord
FROM `component_types` t
JOIN (
  SELECT 'logic_family' AS attr_key, 'Серия / тип' AS label_ru, '' AS unit, NULL AS mult, 'select' AS input_type, 'exact' AS match_mode, '[["","Любая"],["ttl","ТТЛ (К155)"],["cmos","КМОП (К176/К561)"],["analog","Аналоговые / драйверы"]]' AS opts, '' AS ph, 10 AS ord
  UNION ALL SELECT 'u_cc', 'Напряжение питания Uпит, В', 'В', NULL, 'overlap', 'overlap', NULL, 'от|до', 20
  UNION ALL SELECT 'i_cc_max', 'Ток потребления (не более)', 'А', '[["0.001","мА"],["0.000001","мкА"],["1","А"]]', 'lte', 'lte', NULL, 'например, 10', 30
  UNION ALL SELECT 't_pd', 'Время задержки (не более)', 'с', '[["1e-9","нс"],["1e-6","мкс"]]', 'lte', 'lte', NULL, 'например, 100', 40
) a
WHERE t.slug = 'ic'
ON DUPLICATE KEY UPDATE
  `label_ru` = VALUES(`label_ru`), `unit` = VALUES(`unit`), `unit_multipliers_json` = VALUES(`unit_multipliers_json`),
  `input_type` = VALUES(`input_type`), `match_mode` = VALUES(`match_mode`), `options_json` = VALUES(`options_json`),
  `placeholder` = VALUES(`placeholder`), `sort_order` = VALUES(`sort_order`);

-- Переключатели
INSERT INTO `component_attributes` (`type_id`, `attr_key`, `label_ru`, `unit`, `unit_multipliers_json`, `input_type`, `match_mode`, `options_json`, `placeholder`, `sort_order`)
SELECT t.id, a.attr_key, a.label_ru, a.unit, a.mult, a.input_type, a.match_mode, a.opts, a.ph, a.ord
FROM `component_types` t
JOIN (
  SELECT 'u_max' AS attr_key, 'Макс. напряжение (не менее)' AS label_ru, 'В' AS unit, NULL AS mult, 'gte' AS input_type, 'gte' AS match_mode, NULL AS opts, 'например, 250' AS ph, 10 AS ord
  UNION ALL SELECT 'i_max', 'Макс. ток (не менее)', 'А', '[["1","А"],["0.001","мА"]]', 'gte', 'gte', NULL, 'например, 1', 20
  UNION ALL SELECT 'r_contact', 'Сопротивление контакта (не более)', 'Ом', NULL, 'lte', 'lte', NULL, 'например, 0.05', 30
) a
WHERE t.slug = 'switch'
ON DUPLICATE KEY UPDATE
  `label_ru` = VALUES(`label_ru`), `unit` = VALUES(`unit`), `unit_multipliers_json` = VALUES(`unit_multipliers_json`),
  `input_type` = VALUES(`input_type`), `match_mode` = VALUES(`match_mode`), `options_json` = VALUES(`options_json`),
  `placeholder` = VALUES(`placeholder`), `sort_order` = VALUES(`sort_order`);

-- Трансформаторы
INSERT INTO `component_attributes` (`type_id`, `attr_key`, `label_ru`, `unit`, `unit_multipliers_json`, `input_type`, `match_mode`, `options_json`, `placeholder`, `sort_order`)
SELECT t.id, a.attr_key, a.label_ru, a.unit, a.mult, a.input_type, a.match_mode, a.opts, a.ph, a.ord
FROM `component_types` t
JOIN (
  SELECT 'p_nom' AS attr_key, 'Мощность (не менее)' AS label_ru, 'Вт' AS unit, NULL AS mult, 'gte' AS input_type, 'gte' AS match_mode, NULL AS opts, 'например, 20' AS ph, 10 AS ord
  UNION ALL SELECT 'u_sec', 'Напряжение вторичной обмотки, В', 'В', NULL, 'overlap', 'overlap', NULL, 'от|до', 20
  UNION ALL SELECT 'i_sec', 'Ток вторичной обмотки (не менее)', 'А', NULL, 'gte', 'gte', NULL, 'например, 1', 30
) a
WHERE t.slug = 'transformer'
ON DUPLICATE KEY UPDATE
  `label_ru` = VALUES(`label_ru`), `unit` = VALUES(`unit`), `unit_multipliers_json` = VALUES(`unit_multipliers_json`),
  `input_type` = VALUES(`input_type`), `match_mode` = VALUES(`match_mode`), `options_json` = VALUES(`options_json`),
  `placeholder` = VALUES(`placeholder`), `sort_order` = VALUES(`sort_order`);
