-- Готовый дамп компонентов (сгенерирован tools/import_help.php --dump)
SET NAMES utf8mb4;
START TRANSACTION;
DELETE FROM `component_values`;
DELETE FROM `components`;
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 1, `id`, 'К50-35', 'k5035', 'k5035', '', '', 'help/cap/k50-35.html', '', '' FROM `component_types` WHERE `slug` = 'capacitor';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 2, `id`, 'К73-17', 'k7317', 'k7317', '', '', 'help/cap/k73-17.html', '', '' FROM `component_types` WHERE `slug` = 'capacitor';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 3, `id`, 'КМ5', 'km5', 'km5', '', '', 'help/cap/km5.html', '', '' FROM `component_types` WHERE `slug` = 'capacitor';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 4, `id`, 'МБМ', 'mбm', 'mbm', '', '', 'help/cap/mbm.html', '', '' FROM `component_types` WHERE `slug` = 'capacitor';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 5, `id`, 'К140УД1', 'k140yд1', 'k140ud1', '', '', 'help/ims/ims-analog/k140ud1.html', '', '' FROM `component_types` WHERE `slug` = 'ic';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 6, `id`, 'Зарубежные и отечественные КМОП-микросхемы', 'зapyбeжhыeиoteчectbehhыekmoпmиkpocxemы', 'zarubezhnyeiotechestvennyekmopmikroshemy', '', '', 'help/ims/ims_kmop.html', '', '' FROM `component_types` WHERE `slug` = 'ic';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 7, `id`, 'Зарубежные и отечественные ТТЛ-микросхемы', 'зapyбeжhыeиoteчectbehhыettлmиkpocxemы', 'zarubezhnyeiotechestvennyettlmikroshemy', '', '', 'help/ims/ims_ttl.html', '', '' FROM `component_types` WHERE `slug` = 'ic';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 8, `id`, 'К155ИД1', 'k155ид1', 'k155id1', '', '', 'help/ims/k155id1.html', '', '' FROM `component_types` WHERE `slug` = 'ic';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 9, `id`, 'К155ИД3', 'k155ид3', 'k155id3', '', '', 'help/ims/k155id3.html', '', '' FROM `component_types` WHERE `slug` = 'ic';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 10, `id`, 'К155ИЕ2', 'k155иe2', 'k155ie2', '', '', 'help/ims/k155ie2.html', '', '' FROM `component_types` WHERE `slug` = 'ic';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 11, `id`, 'К155ИЕ5', 'k155иe5', 'k155ie5', '', '', 'help/ims/k155ie5.html', '', '' FROM `component_types` WHERE `slug` = 'ic';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 12, `id`, 'К155ЛА3', 'k155лa3', 'k155la3', '', '', 'help/ims/k155la3.html', '', '' FROM `component_types` WHERE `slug` = 'ic';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 13, `id`, 'К155ЛЕ1', 'k155лe1', 'k155le1', '', '', 'help/ims/k155le1.html', '', '' FROM `component_types` WHERE `slug` = 'ic';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 14, `id`, 'К155ЛИ1', 'k155ли1', 'k155li1', '', '', 'help/ims/k155li1.html', '', '' FROM `component_types` WHERE `slug` = 'ic';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 15, `id`, 'К155ЛН1', 'k155лh1', 'k155ln1', '', '', 'help/ims/k155ln1.html', '', '' FROM `component_types` WHERE `slug` = 'ic';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 16, `id`, 'К155ТЛ2', 'k155tл2', 'k155tl2', '', '', 'help/ims/k155tl.html', '', '' FROM `component_types` WHERE `slug` = 'ic';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 17, `id`, 'К155ТМ2', 'k155tm2', 'k155tm2', '', '', 'help/ims/k155tm2.html', '', '' FROM `component_types` WHERE `slug` = 'ic';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 18, `id`, 'К176ИЕ8', 'k176иe8', 'k176ie8', '', '', 'help/ims/k176ie8.html', '', '' FROM `component_types` WHERE `slug` = 'ic';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 19, `id`, 'К561ИЕ9', 'k561иe9', 'k561ie9', '', '', 'help/ims/k561ie9.html', '', '' FROM `component_types` WHERE `slug` = 'ic';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 20, `id`, 'К561ЛА7', 'k561лa7', 'k561la7', '', '', 'help/ims/k561la7.html', '', '' FROM `component_types` WHERE `slug` = 'ic';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 21, `id`, 'К561ЛЕ5', 'k561лe5', 'k561le5', '', '', 'help/ims/k561le5.html', '', '' FROM `component_types` WHERE `slug` = 'ic';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 22, `id`, 'NA555 NE555 SA555', 'na555ne555sa555', 'na555ne555sa555', '', '', 'help/ims/ne555.html', '', '' FROM `component_types` WHERE `slug` = 'ic';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 23, `id`, 'SE555', 'se555', 'se555', '', '', 'help/ims/ne555.html', '', '' FROM `component_types` WHERE `slug` = 'ic';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 24, `id`, 'ULN2004A', 'uln2004a', 'uln2004a', '', '', 'help/ims/uln2004.html', '', '' FROM `component_types` WHERE `slug` = 'ic';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 25, `id`, 'МЛТ', 'mлt', 'mlt', '', '', 'help/rezistor/mlt.html', '', '' FROM `component_types` WHERE `slug` = 'resistor';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 26, `id`, 'ПЭВ', 'пэb', 'pev', '', '', 'help/rezistor/pev.html', '', '' FROM `component_types` WHERE `slug` = 'resistor';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 27, `id`, 'СП-1', 'cп1', 'sp1', '', '', 'help/rezistor/sp1.html', '', '' FROM `component_types` WHERE `slug` = 'resistor';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 28, `id`, 'СП3-35', 'cп335', 'sp335', '', '', 'help/rezistor/sp3-35.html', '', '' FROM `component_types` WHERE `slug` = 'resistor';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 29, `id`, 'СП3-4М', 'cп34m', 'sp34m', '', '', 'help/rezistor/sp3-4m.html', '', '' FROM `component_types` WHERE `slug` = 'resistor';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 30, `id`, 'L78M09AC', 'l78m09ac', 'l78m09ac', '', '', 'help/stab/L78m09.html', '', '' FROM `component_types` WHERE `slug` = 'regulator_ic';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 31, `id`, 'Д814А', 'д814a', 'd814a', '', '', 'help/stab/d814.html', '', '' FROM `component_types` WHERE `slug` = 'zener';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 32, `id`, 'Д814Б', 'д814б', 'd814b', '', '', 'help/stab/d814.html', '', '' FROM `component_types` WHERE `slug` = 'zener';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 33, `id`, 'Д814В', 'д814b', 'd814v', '', '', 'help/stab/d814.html', '', '' FROM `component_types` WHERE `slug` = 'zener';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 34, `id`, 'Д814Г', 'д814г', 'd814g', '', '', 'help/stab/d814.html', '', '' FROM `component_types` WHERE `slug` = 'zener';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 35, `id`, 'Д814Д', 'д814д', 'd814d', '', '', 'help/stab/d814.html', '', '' FROM `component_types` WHERE `slug` = 'zener';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 36, `id`, 'Д815А', 'д815a', 'd815a', '', '', 'help/stab/d815.html', '', '' FROM `component_types` WHERE `slug` = 'zener';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 37, `id`, 'Д815Б', 'д815б', 'd815b', '', '', 'help/stab/d815.html', '', '' FROM `component_types` WHERE `slug` = 'zener';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 38, `id`, 'Д815В', 'д815b', 'd815v', '', '', 'help/stab/d815.html', '', '' FROM `component_types` WHERE `slug` = 'zener';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 39, `id`, 'Д815Г', 'д815г', 'd815g', '', '', 'help/stab/d815.html', '', '' FROM `component_types` WHERE `slug` = 'zener';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 40, `id`, 'Д815Д', 'д815д', 'd815d', '', '', 'help/stab/d815.html', '', '' FROM `component_types` WHERE `slug` = 'zener';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 41, `id`, 'Д815Е', 'д815e', 'd815e', '', '', 'help/stab/d815.html', '', '' FROM `component_types` WHERE `slug` = 'zener';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 42, `id`, 'Д815Ж', 'д815ж', 'd815zh', '', '', 'help/stab/d815.html', '', '' FROM `component_types` WHERE `slug` = 'zener';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 43, `id`, 'Д818', 'д818', 'd818', '', '', 'help/stab/d818.html', '', '' FROM `component_types` WHERE `slug` = 'zener';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 44, `id`, 'КР142ЕН12А', 'kp142eh12a', 'kr142en12a', '', '', 'help/stab/kr142en12a.html', '', '' FROM `component_types` WHERE `slug` = 'regulator_ic';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 45, `id`, 'КР142ЕН12Б', 'kp142eh12б', 'kr142en12b', '', '', 'help/stab/kr142en12a.html', '', '' FROM `component_types` WHERE `slug` = 'regulator_ic';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 46, `id`, 'КР142ЕН5А', 'kp142eh5a', 'kr142en5a', '', '', 'help/stab/kr142en5a.html', '', '' FROM `component_types` WHERE `slug` = 'regulator_ic';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 47, `id`, 'КС133А', 'kc133a', 'ks133a', '', '', 'help/stab/ks133-ks168.html', '', '' FROM `component_types` WHERE `slug` = 'zener';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 48, `id`, 'L7905CV', 'l7905cv', 'l7905cv', '', '', 'help/stab/l7905cv.html', '', '' FROM `component_types` WHERE `slug` = 'regulator_ic';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 49, `id`, 'LM317', 'lm317', 'lm317', '', '', 'help/stab/lm317.html', '', '' FROM `component_types` WHERE `slug` = 'regulator_ic';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 50, `id`, 'LM338', 'lm338', 'lm338', '', '', 'help/stab/lm338.html', '', '' FROM `component_types` WHERE `slug` = 'regulator_ic';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 51, `id`, 'Cтабилизаторы серии LM78ХХ', 'ctaбилизatopыcepииlm78xx', 'ctabilizatoryseriilm78hh', '', '', 'help/stab/stab-78.html', '', '' FROM `component_types` WHERE `slug` = 'regulator_ic';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 52, `id`, 'Стабилитроны отечественные', 'ctaбилиtpohыoteчectbehhыe', 'stabilitronyotechestvennye', '', '', 'help/stab/stab-rus.html', '', '' FROM `component_types` WHERE `slug` = 'zener';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 53, `id`, 'TL431', 'tl431', 'tl431', '', '', 'help/stab/tl431.html', '', '' FROM `component_types` WHERE `slug` = 'regulator_ic';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 54, `id`, 'МП3, МП9', 'mп3,mп9', 'mp3,mp9', '', '', 'help/swith/mp.html', '', '' FROM `component_types` WHERE `slug` = 'switch';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 55, `id`, 'МТ-1, МТ-3', 'mt1,mt3', 'mt1,mt3', '', '', 'help/swith/mt.html', '', '' FROM `component_types` WHERE `slug` = 'switch';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 56, `id`, 'П1М9-1В, П2Т-1', 'п1m91b,п2t1', 'p1m91v,p2t1', '', '', 'help/swith/p.html', '', '' FROM `component_types` WHERE `slug` = 'switch';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 57, `id`, 'П2K', 'п2k', 'p2k', '', '', 'help/swith/p2k.html', '', '' FROM `component_types` WHERE `slug` = 'switch';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 58, `id`, 'Т-1, Т3', 't1,t3', 't1,t3', '', '', 'help/swith/t.html', '', '' FROM `component_types` WHERE `slug` = 'switch';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 59, `id`, 'ТП1-2', 'tп12', 'tp12', '', '', 'help/swith/tp.html', '', '' FROM `component_types` WHERE `slug` = 'switch';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 60, `id`, 'ТВ1-4, ТВ2-1', 'tb14,tb21', 'tv14,tv21', '', '', 'help/swith/tv.html', '', '' FROM `component_types` WHERE `slug` = 'switch';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 61, `id`, 'BT136-600', 'bt136600', 'bt136600', 'simistor', '', 'help/tiristor/bt136-600.html', '', 'simistor' FROM `component_types` WHERE `slug` = 'thyristor';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 62, `id`, 'BT136-600D', 'bt136600d', 'bt136600d', 'simistor', '', 'help/tiristor/bt136-600.html', '', 'simistor' FROM `component_types` WHERE `slug` = 'thyristor';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 63, `id`, 'BT136-600E', 'bt136600e', 'bt136600e', 'simistor', '', 'help/tiristor/bt136-600.html', '', 'simistor' FROM `component_types` WHERE `slug` = 'thyristor';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 64, `id`, 'BT151-500R', 'bt151500r', 'bt151500r', 'trinistor', '', 'help/tiristor/bt151-500r.html', '', 'trinistor' FROM `component_types` WHERE `slug` = 'thyristor';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 65, `id`, 'DB3', 'db3', 'db3', 'dinistor', '', 'help/tiristor/db3.html', '', 'dinistor' FROM `component_types` WHERE `slug` = 'thyristor';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 66, `id`, 'КУ101', 'ky101', 'ku101', 'trinistor', '', 'help/tiristor/ku101.html', '', 'trinistor' FROM `component_types` WHERE `slug` = 'thyristor';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 67, `id`, 'КУ201', 'ky201', 'ku201', 'trinistor', '', 'help/tiristor/ku201.html', '', 'trinistor' FROM `component_types` WHERE `slug` = 'thyristor';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 68, `id`, 'КУ202', 'ky202', 'ku202', 'trinistor', '', 'help/tiristor/ku202.html', '', 'trinistor' FROM `component_types` WHERE `slug` = 'thyristor';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 69, `id`, 'КУ208', 'ky208', 'ku208', 'simistor', '', 'help/tiristor/ku208.html', '', 'simistor' FROM `component_types` WHERE `slug` = 'thyristor';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 70, `id`, 'Т112, Т122, Т132, Т142', 't112,t122,t132,t142', 't112,t122,t132,t142', 'trinistor', '', 'help/tiristor/t112-t142.html', '', 'trinistor' FROM `component_types` WHERE `slug` = 'thyristor';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 71, `id`, 'Параметры отечественных тиристоров', 'пapametpыoteчectbehhыxtиpиctopob', 'parametryotechestvennyhtiristorov', 'trinistor', '', 'help/tiristor/tiristor-1.html', '', 'trinistor' FROM `component_types` WHERE `slug` = 'thyristor';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 72, `id`, 'ТН1-127/220-50', 'th112722050', 'tn112722050', '', '', 'help/transformator/trans-tn.html', '', '' FROM `component_types` WHERE `slug` = 'transformer';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 73, `id`, 'ТН10-127/220-50', 'th1012722050', 'tn1012722050', '', '', 'help/transformator/trans-tn.html', '', '' FROM `component_types` WHERE `slug` = 'transformer';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 74, `id`, 'ТН10-127/220-50М', 'th1012722050m', 'tn1012722050m', '', '', 'help/transformator/trans-tn.html', '', '' FROM `component_types` WHERE `slug` = 'transformer';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 75, `id`, 'ТН11-127/220-50', 'th1112722050', 'tn1112722050', '', '', 'help/transformator/trans-tn.html', '', '' FROM `component_types` WHERE `slug` = 'transformer';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 76, `id`, 'ТН11-127/220-50М', 'th1112722050m', 'tn1112722050m', '', '', 'help/transformator/trans-tn.html', '', '' FROM `component_types` WHERE `slug` = 'transformer';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 77, `id`, 'ТН12-127/220-50', 'th1212722050', 'tn1212722050', '', '', 'help/transformator/trans-tn.html', '', '' FROM `component_types` WHERE `slug` = 'transformer';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 78, `id`, 'ТН13-127/220-50', 'th1312722050', 'tn1312722050', '', '', 'help/transformator/trans-tn.html', '', '' FROM `component_types` WHERE `slug` = 'transformer';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 79, `id`, 'ТН13-127/220-50М', 'th1312722050m', 'tn1312722050m', '', '', 'help/transformator/trans-tn.html', '', '' FROM `component_types` WHERE `slug` = 'transformer';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 80, `id`, 'ТН14-127/220-50', 'th1412722050', 'tn1412722050', '', '', 'help/transformator/trans-tn.html', '', '' FROM `component_types` WHERE `slug` = 'transformer';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 81, `id`, 'ТН14-127/220-50М', 'th1412722050m', 'tn1412722050m', '', '', 'help/transformator/trans-tn.html', '', '' FROM `component_types` WHERE `slug` = 'transformer';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 82, `id`, 'ТН15-127/220-50', 'th1512722050', 'tn1512722050', '', '', 'help/transformator/trans-tn.html', '', '' FROM `component_types` WHERE `slug` = 'transformer';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 83, `id`, 'ТН15-127/220-50М', 'th1512722050m', 'tn1512722050m', '', '', 'help/transformator/trans-tn.html', '', '' FROM `component_types` WHERE `slug` = 'transformer';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 84, `id`, 'ТН16-127/220-50', 'th1612722050', 'tn1612722050', '', '', 'help/transformator/trans-tn.html', '', '' FROM `component_types` WHERE `slug` = 'transformer';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 85, `id`, 'ТН16-127/220-50М', 'th1612722050m', 'tn1612722050m', '', '', 'help/transformator/trans-tn.html', '', '' FROM `component_types` WHERE `slug` = 'transformer';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 86, `id`, 'ТН17-127/220-50', 'th1712722050', 'tn1712722050', '', '', 'help/transformator/trans-tn.html', '', '' FROM `component_types` WHERE `slug` = 'transformer';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 87, `id`, 'ТН17-127/220-50М', 'th1712722050m', 'tn1712722050m', '', '', 'help/transformator/trans-tn.html', '', '' FROM `component_types` WHERE `slug` = 'transformer';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 88, `id`, 'ТН18-127/220-50', 'th1812722050', 'tn1812722050', '', '', 'help/transformator/trans-tn.html', '', '' FROM `component_types` WHERE `slug` = 'transformer';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 89, `id`, 'ТН18-127/220-50М', 'th1812722050m', 'tn1812722050m', '', '', 'help/transformator/trans-tn.html', '', '' FROM `component_types` WHERE `slug` = 'transformer';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 90, `id`, 'ТН19-127/220-50', 'th1912722050', 'tn1912722050', '', '', 'help/transformator/trans-tn.html', '', '' FROM `component_types` WHERE `slug` = 'transformer';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 91, `id`, 'ТН19-127/220-50М', 'th1912722050m', 'tn1912722050m', '', '', 'help/transformator/trans-tn.html', '', '' FROM `component_types` WHERE `slug` = 'transformer';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 92, `id`, 'ТН2-127/220-50', 'th212722050', 'tn212722050', '', '', 'help/transformator/trans-tn.html', '', '' FROM `component_types` WHERE `slug` = 'transformer';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 93, `id`, 'ТН2-127/220-50М', 'th212722050m', 'tn212722050m', '', '', 'help/transformator/trans-tn.html', '', '' FROM `component_types` WHERE `slug` = 'transformer';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 94, `id`, 'ТН20-127/220-50', 'th2012722050', 'tn2012722050', '', '', 'help/transformator/trans-tn.html', '', '' FROM `component_types` WHERE `slug` = 'transformer';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 95, `id`, 'ТН21-127/220-50', 'th2112722050', 'tn2112722050', '', '', 'help/transformator/trans-tn.html', '', '' FROM `component_types` WHERE `slug` = 'transformer';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 96, `id`, 'ТН22-127/220-50', 'th2212722050', 'tn2212722050', '', '', 'help/transformator/trans-tn.html', '', '' FROM `component_types` WHERE `slug` = 'transformer';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 97, `id`, 'ТН23-127/220-50', 'th2312722050', 'tn2312722050', '', '', 'help/transformator/trans-tn.html', '', '' FROM `component_types` WHERE `slug` = 'transformer';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 98, `id`, 'ТН23-127/220-50М', 'th2312722050m', 'tn2312722050m', '', '', 'help/transformator/trans-tn.html', '', '' FROM `component_types` WHERE `slug` = 'transformer';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 99, `id`, 'ТН24-127/220-50', 'th2412722050', 'tn2412722050', '', '', 'help/transformator/trans-tn.html', '', '' FROM `component_types` WHERE `slug` = 'transformer';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 100, `id`, 'ТН24-127/220-50М', 'th2412722050m', 'tn2412722050m', '', '', 'help/transformator/trans-tn.html', '', '' FROM `component_types` WHERE `slug` = 'transformer';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 101, `id`, 'ТН25-127/220-50', 'th2512722050', 'tn2512722050', '', '', 'help/transformator/trans-tn.html', '', '' FROM `component_types` WHERE `slug` = 'transformer';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 102, `id`, 'ТН25-127/220-50М', 'th2512722050m', 'tn2512722050m', '', '', 'help/transformator/trans-tn.html', '', '' FROM `component_types` WHERE `slug` = 'transformer';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 103, `id`, 'ТН26-127/220-50', 'th2612722050', 'tn2612722050', '', '', 'help/transformator/trans-tn.html', '', '' FROM `component_types` WHERE `slug` = 'transformer';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 104, `id`, 'ТН26-127/220-50М', 'th2612722050m', 'tn2612722050m', '', '', 'help/transformator/trans-tn.html', '', '' FROM `component_types` WHERE `slug` = 'transformer';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 105, `id`, 'ТН27-127/220-50', 'th2712722050', 'tn2712722050', '', '', 'help/transformator/trans-tn.html', '', '' FROM `component_types` WHERE `slug` = 'transformer';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 106, `id`, 'ТН27-127/220-50М', 'th2712722050m', 'tn2712722050m', '', '', 'help/transformator/trans-tn.html', '', '' FROM `component_types` WHERE `slug` = 'transformer';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 107, `id`, 'ТН28-127/220-50', 'th2812722050', 'tn2812722050', '', '', 'help/transformator/trans-tn.html', '', '' FROM `component_types` WHERE `slug` = 'transformer';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 108, `id`, 'ТН28-127/220-50М', 'th2812722050m', 'tn2812722050m', '', '', 'help/transformator/trans-tn.html', '', '' FROM `component_types` WHERE `slug` = 'transformer';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 109, `id`, 'ТН29-127/220-50', 'th2912722050', 'tn2912722050', '', '', 'help/transformator/trans-tn.html', '', '' FROM `component_types` WHERE `slug` = 'transformer';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 110, `id`, 'ТН3-127/220-50', 'th312722050', 'tn312722050', '', '', 'help/transformator/trans-tn.html', '', '' FROM `component_types` WHERE `slug` = 'transformer';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 111, `id`, 'ТН3-127/220-50М', 'th312722050m', 'tn312722050m', '', '', 'help/transformator/trans-tn.html', '', '' FROM `component_types` WHERE `slug` = 'transformer';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 112, `id`, 'ТН30-127/220-50', 'th3012722050', 'tn3012722050', '', '', 'help/transformator/trans-tn.html', '', '' FROM `component_types` WHERE `slug` = 'transformer';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 113, `id`, 'ТН30-127/220-50-М', 'th3012722050m', 'tn3012722050m', '', '', 'help/transformator/trans-tn.html', '', '' FROM `component_types` WHERE `slug` = 'transformer';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 114, `id`, 'ТН31-127/220-50', 'th3112722050', 'tn3112722050', '', '', 'help/transformator/trans-tn.html', '', '' FROM `component_types` WHERE `slug` = 'transformer';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 115, `id`, 'ТН31-127/220-50-М', 'th3112722050m', 'tn3112722050m', '', '', 'help/transformator/trans-tn.html', '', '' FROM `component_types` WHERE `slug` = 'transformer';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 116, `id`, 'ТН32-127/220-50', 'th3212722050', 'tn3212722050', '', '', 'help/transformator/trans-tn.html', '', '' FROM `component_types` WHERE `slug` = 'transformer';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 117, `id`, 'ТН32-127/220-50-М', 'th3212722050m', 'tn3212722050m', '', '', 'help/transformator/trans-tn.html', '', '' FROM `component_types` WHERE `slug` = 'transformer';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 118, `id`, 'ТН33-127/220-50', 'th3312722050', 'tn3312722050', '', '', 'help/transformator/trans-tn.html', '', '' FROM `component_types` WHERE `slug` = 'transformer';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 119, `id`, 'ТН33-127/220-50-М', 'th3312722050m', 'tn3312722050m', '', '', 'help/transformator/trans-tn.html', '', '' FROM `component_types` WHERE `slug` = 'transformer';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 120, `id`, 'ТН34-127/220-50', 'th3412722050', 'tn3412722050', '', '', 'help/transformator/trans-tn.html', '', '' FROM `component_types` WHERE `slug` = 'transformer';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 121, `id`, 'ТН34-127/220-50-М', 'th3412722050m', 'tn3412722050m', '', '', 'help/transformator/trans-tn.html', '', '' FROM `component_types` WHERE `slug` = 'transformer';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 122, `id`, 'ТН35-127/220-50', 'th3512722050', 'tn3512722050', '', '', 'help/transformator/trans-tn.html', '', '' FROM `component_types` WHERE `slug` = 'transformer';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 123, `id`, 'ТН35-127/220-50-М', 'th3512722050m', 'tn3512722050m', '', '', 'help/transformator/trans-tn.html', '', '' FROM `component_types` WHERE `slug` = 'transformer';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 124, `id`, 'ТН36-127/220-50', 'th3612722050', 'tn3612722050', '', '', 'help/transformator/trans-tn.html', '', '' FROM `component_types` WHERE `slug` = 'transformer';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 125, `id`, 'ТН36-127/220-50-М', 'th3612722050m', 'tn3612722050m', '', '', 'help/transformator/trans-tn.html', '', '' FROM `component_types` WHERE `slug` = 'transformer';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 126, `id`, 'ТН37-127/220-50', 'th3712722050', 'tn3712722050', '', '', 'help/transformator/trans-tn.html', '', '' FROM `component_types` WHERE `slug` = 'transformer';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 127, `id`, 'ТН38-127/220-50', 'th3812722050', 'tn3812722050', '', '', 'help/transformator/trans-tn.html', '', '' FROM `component_types` WHERE `slug` = 'transformer';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 128, `id`, 'ТН39-127/220-50', 'th3912722050', 'tn3912722050', '', '', 'help/transformator/trans-tn.html', '', '' FROM `component_types` WHERE `slug` = 'transformer';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 129, `id`, 'ТН4-127/220-50', 'th412722050', 'tn412722050', '', '', 'help/transformator/trans-tn.html', '', '' FROM `component_types` WHERE `slug` = 'transformer';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 130, `id`, 'ТН4-127/220-50М', 'th412722050m', 'tn412722050m', '', '', 'help/transformator/trans-tn.html', '', '' FROM `component_types` WHERE `slug` = 'transformer';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 131, `id`, 'ТН40-127/220-50', 'th4012722050', 'tn4012722050', '', '', 'help/transformator/trans-tn.html', '', '' FROM `component_types` WHERE `slug` = 'transformer';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 132, `id`, 'ТН41-127/220-50', 'th4112722050', 'tn4112722050', '', '', 'help/transformator/trans-tn.html', '', '' FROM `component_types` WHERE `slug` = 'transformer';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 133, `id`, 'ТН41-127/220-50-М', 'th4112722050m', 'tn4112722050m', '', '', 'help/transformator/trans-tn.html', '', '' FROM `component_types` WHERE `slug` = 'transformer';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 134, `id`, 'ТН42-127/220-50', 'th4212722050', 'tn4212722050', '', '', 'help/transformator/trans-tn.html', '', '' FROM `component_types` WHERE `slug` = 'transformer';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 135, `id`, 'ТН42-127/220-50-М', 'th4212722050m', 'tn4212722050m', '', '', 'help/transformator/trans-tn.html', '', '' FROM `component_types` WHERE `slug` = 'transformer';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 136, `id`, 'ТН43-127/220-50', 'th4312722050', 'tn4312722050', '', '', 'help/transformator/trans-tn.html', '', '' FROM `component_types` WHERE `slug` = 'transformer';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 137, `id`, 'ТН43-127/220-50-М', 'th4312722050m', 'tn4312722050m', '', '', 'help/transformator/trans-tn.html', '', '' FROM `component_types` WHERE `slug` = 'transformer';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 138, `id`, 'ТН44-127/220-50', 'th4412722050', 'tn4412722050', '', '', 'help/transformator/trans-tn.html', '', '' FROM `component_types` WHERE `slug` = 'transformer';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 139, `id`, 'ТН44-127/220-50-М', 'th4412722050m', 'tn4412722050m', '', '', 'help/transformator/trans-tn.html', '', '' FROM `component_types` WHERE `slug` = 'transformer';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 140, `id`, 'ТН45-127/220-50', 'th4512722050', 'tn4512722050', '', '', 'help/transformator/trans-tn.html', '', '' FROM `component_types` WHERE `slug` = 'transformer';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 141, `id`, 'ТН45-127/220-50-М', 'th4512722050m', 'tn4512722050m', '', '', 'help/transformator/trans-tn.html', '', '' FROM `component_types` WHERE `slug` = 'transformer';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 142, `id`, 'ТН46-127/220-50', 'th4612722050', 'tn4612722050', '', '', 'help/transformator/trans-tn.html', '', '' FROM `component_types` WHERE `slug` = 'transformer';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 143, `id`, 'ТН46-127/220-50-М', 'th4612722050m', 'tn4612722050m', '', '', 'help/transformator/trans-tn.html', '', '' FROM `component_types` WHERE `slug` = 'transformer';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 144, `id`, 'ТН47-127/220-50', 'th4712722050', 'tn4712722050', '', '', 'help/transformator/trans-tn.html', '', '' FROM `component_types` WHERE `slug` = 'transformer';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 145, `id`, 'ТН47-127/220-50-М', 'th4712722050m', 'tn4712722050m', '', '', 'help/transformator/trans-tn.html', '', '' FROM `component_types` WHERE `slug` = 'transformer';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 146, `id`, 'ТН48-127/220-50', 'th4812722050', 'tn4812722050', '', '', 'help/transformator/trans-tn.html', '', '' FROM `component_types` WHERE `slug` = 'transformer';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 147, `id`, 'ТН48-127/220-50-М', 'th4812722050m', 'tn4812722050m', '', '', 'help/transformator/trans-tn.html', '', '' FROM `component_types` WHERE `slug` = 'transformer';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 148, `id`, 'ТН49-127/220-50', 'th4912722050', 'tn4912722050', '', '', 'help/transformator/trans-tn.html', '', '' FROM `component_types` WHERE `slug` = 'transformer';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 149, `id`, 'ТН49-127/220-50-М', 'th4912722050m', 'tn4912722050m', '', '', 'help/transformator/trans-tn.html', '', '' FROM `component_types` WHERE `slug` = 'transformer';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 150, `id`, 'ТН5-127/220-50', 'th512722050', 'tn512722050', '', '', 'help/transformator/trans-tn.html', '', '' FROM `component_types` WHERE `slug` = 'transformer';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 151, `id`, 'ТН5-127/220-50М', 'th512722050m', 'tn512722050m', '', '', 'help/transformator/trans-tn.html', '', '' FROM `component_types` WHERE `slug` = 'transformer';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 152, `id`, 'ТН50-127/220-50', 'th5012722050', 'tn5012722050', '', '', 'help/transformator/trans-tn.html', '', '' FROM `component_types` WHERE `slug` = 'transformer';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 153, `id`, 'ТН50-127/220-50-М', 'th5012722050m', 'tn5012722050m', '', '', 'help/transformator/trans-tn.html', '', '' FROM `component_types` WHERE `slug` = 'transformer';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 154, `id`, 'ТН51-127/220-50', 'th5112722050', 'tn5112722050', '', '', 'help/transformator/trans-tn.html', '', '' FROM `component_types` WHERE `slug` = 'transformer';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 155, `id`, 'ТН51-127/220-50-М', 'th5112722050m', 'tn5112722050m', '', '', 'help/transformator/trans-tn.html', '', '' FROM `component_types` WHERE `slug` = 'transformer';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 156, `id`, 'ТН52-127/220-50', 'th5212722050', 'tn5212722050', '', '', 'help/transformator/trans-tn.html', '', '' FROM `component_types` WHERE `slug` = 'transformer';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 157, `id`, 'ТН52-127/220-50-М', 'th5212722050m', 'tn5212722050m', '', '', 'help/transformator/trans-tn.html', '', '' FROM `component_types` WHERE `slug` = 'transformer';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 158, `id`, 'ТН53-127/220-50', 'th5312722050', 'tn5312722050', '', '', 'help/transformator/trans-tn.html', '', '' FROM `component_types` WHERE `slug` = 'transformer';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 159, `id`, 'ТН54-127/220-50', 'th5412722050', 'tn5412722050', '', '', 'help/transformator/trans-tn.html', '', '' FROM `component_types` WHERE `slug` = 'transformer';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 160, `id`, 'ТН54-127/220-50-М', 'th5412722050m', 'tn5412722050m', '', '', 'help/transformator/trans-tn.html', '', '' FROM `component_types` WHERE `slug` = 'transformer';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 161, `id`, 'ТН55-127/220-50', 'th5512722050', 'tn5512722050', '', '', 'help/transformator/trans-tn.html', '', '' FROM `component_types` WHERE `slug` = 'transformer';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 162, `id`, 'ТН55-127/220-50-М', 'th5512722050m', 'tn5512722050m', '', '', 'help/transformator/trans-tn.html', '', '' FROM `component_types` WHERE `slug` = 'transformer';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 163, `id`, 'ТН56-127/220-50', 'th5612722050', 'tn5612722050', '', '', 'help/transformator/trans-tn.html', '', '' FROM `component_types` WHERE `slug` = 'transformer';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 164, `id`, 'ТН56-127/220-50-М', 'th5612722050m', 'tn5612722050m', '', '', 'help/transformator/trans-tn.html', '', '' FROM `component_types` WHERE `slug` = 'transformer';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 165, `id`, 'ТН57-127/220-50', 'th5712722050', 'tn5712722050', '', '', 'help/transformator/trans-tn.html', '', '' FROM `component_types` WHERE `slug` = 'transformer';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 166, `id`, 'ТН57-127/220-50-М', 'th5712722050m', 'tn5712722050m', '', '', 'help/transformator/trans-tn.html', '', '' FROM `component_types` WHERE `slug` = 'transformer';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 167, `id`, 'ТН58-127/220-50', 'th5812722050', 'tn5812722050', '', '', 'help/transformator/trans-tn.html', '', '' FROM `component_types` WHERE `slug` = 'transformer';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 168, `id`, 'ТН59-127/220-50', 'th5912722050', 'tn5912722050', '', '', 'help/transformator/trans-tn.html', '', '' FROM `component_types` WHERE `slug` = 'transformer';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 169, `id`, 'ТН6-127/220-50', 'th612722050', 'tn612722050', '', '', 'help/transformator/trans-tn.html', '', '' FROM `component_types` WHERE `slug` = 'transformer';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 170, `id`, 'ТН60-127/220-50', 'th6012722050', 'tn6012722050', '', '', 'help/transformator/trans-tn.html', '', '' FROM `component_types` WHERE `slug` = 'transformer';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 171, `id`, 'ТН61-127/220-50', 'th6112722050', 'tn6112722050', '', '', 'help/transformator/trans-tn.html', '', '' FROM `component_types` WHERE `slug` = 'transformer';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 172, `id`, 'ТН7-127/220-50', 'th712722050', 'tn712722050', '', '', 'help/transformator/trans-tn.html', '', '' FROM `component_types` WHERE `slug` = 'transformer';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 173, `id`, 'ТН8-127/220-50', 'th812722050', 'tn812722050', '', '', 'help/transformator/trans-tn.html', '', '' FROM `component_types` WHERE `slug` = 'transformer';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 174, `id`, 'ТН8-127/220-50М', 'th812722050m', 'tn812722050m', '', '', 'help/transformator/trans-tn.html', '', '' FROM `component_types` WHERE `slug` = 'transformer';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 175, `id`, 'ТН9-127/220-50', 'th912722050', 'tn912722050', '', '', 'help/transformator/trans-tn.html', '', '' FROM `component_types` WHERE `slug` = 'transformer';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 176, `id`, 'ТН9-127/220-50М', 'th912722050m', 'tn912722050m', '', '', 'help/transformator/trans-tn.html', '', '' FROM `component_types` WHERE `slug` = 'transformer';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 177, `id`, 'ТВК-110Л-1', 'tbk110л1', 'tvk110l1', '', '', 'help/transformator/trans-tvk110.html', '', '' FROM `component_types` WHERE `slug` = 'transformer';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 178, `id`, 'ТВК-110Л-2', 'tbk110л2', 'tvk110l2', '', '', 'help/transformator/trans-tvk110.html', '', '' FROM `component_types` WHERE `slug` = 'transformer';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 179, `id`, 'ТВК-110ЛМ', 'tbk110лm', 'tvk110lm', '', '', 'help/transformator/trans-tvk110.html', '', '' FROM `component_types` WHERE `slug` = 'transformer';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 180, `id`, 'Варисторы серии TVR', 'bapиctopыcepииtvr', 'varistoryseriitvr', '', '', 'help/varistor/tvr.html', '', '' FROM `component_types` WHERE `slug` = 'varistor';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 181, `id`, 'Варисторы ВР-1-1, СН2-1, СН2-2', 'bapиctopыbp11,ch21,ch22', 'varistoryvr11,sn21,sn22', '', '', 'help/varistor/vr-1-1_sn2-1_sn2-2.html', '', '' FROM `component_types` WHERE `slug` = 'varistor';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 182, `id`, '1N4001', '1n4001', '1n4001', '', 'foreign', 'help/vd/1n4001.html', '', 'зарубежный' FROM `component_types` WHERE `slug` = 'diode';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 183, `id`, '1N4007', '1n4007', '1n4007', '', 'foreign', 'help/vd/1n4007.html', '', 'зарубежный' FROM `component_types` WHERE `slug` = 'diode';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 184, `id`, '1N5817', '1n5817', '1n5817', '', 'foreign', 'help/vd/1n5819.html', '', 'зарубежный' FROM `component_types` WHERE `slug` = 'diode';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 185, `id`, '1N5818', '1n5818', '1n5818', '', 'foreign', 'help/vd/1n5819.html', '', 'зарубежный' FROM `component_types` WHERE `slug` = 'diode';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 186, `id`, '1N5819', '1n5819', '1n5819', '', 'foreign', 'help/vd/1n5819.html', '', 'зарубежный' FROM `component_types` WHERE `slug` = 'diode';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 187, `id`, 'АЛ307АМ', 'aл307am', 'al307am', '', '', 'help/vd/al307.html', '', '' FROM `component_types` WHERE `slug` = 'led';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 188, `id`, 'АЛ307БМ', 'aл307бm', 'al307bm', '', '', 'help/vd/al307.html', '', '' FROM `component_types` WHERE `slug` = 'led';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 189, `id`, 'АЛ307ВМ', 'aл307bm', 'al307vm', '', '', 'help/vd/al307.html', '', '' FROM `component_types` WHERE `slug` = 'led';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 190, `id`, 'АЛ307ГМ', 'aл307гm', 'al307gm', '', '', 'help/vd/al307.html', '', '' FROM `component_types` WHERE `slug` = 'led';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 191, `id`, 'АЛ307ДМ', 'aл307дm', 'al307dm', '', '', 'help/vd/al307.html', '', '' FROM `component_types` WHERE `slug` = 'led';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 192, `id`, 'АЛ307ЕМ', 'aл307em', 'al307em', '', '', 'help/vd/al307.html', '', '' FROM `component_types` WHERE `slug` = 'led';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 193, `id`, 'АЛ307ЖМ', 'aл307жm', 'al307zhm', '', '', 'help/vd/al307.html', '', '' FROM `component_types` WHERE `slug` = 'led';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 194, `id`, 'АЛ307КМ', 'aл307km', 'al307km', '', '', 'help/vd/al307.html', '', '' FROM `component_types` WHERE `slug` = 'led';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 195, `id`, 'АЛ307ЛМ', 'aл307лm', 'al307lm', '', '', 'help/vd/al307.html', '', '' FROM `component_types` WHERE `slug` = 'led';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 196, `id`, 'АЛ307НМ', 'aл307hm', 'al307nm', '', '', 'help/vd/al307.html', '', '' FROM `component_types` WHERE `slug` = 'led';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 197, `id`, 'АЛ307ПМ', 'aл307пm', 'al307pm', '', '', 'help/vd/al307.html', '', '' FROM `component_types` WHERE `slug` = 'led';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 198, `id`, 'АЛ336А', 'aл336a', 'al336a', '', '', 'help/vd/al336.html', '', '' FROM `component_types` WHERE `slug` = 'led';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 199, `id`, 'АЛ336Б', 'aл336б', 'al336b', '', '', 'help/vd/al336.html', '', '' FROM `component_types` WHERE `slug` = 'led';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 200, `id`, 'АЛ336В', 'aл336b', 'al336v', '', '', 'help/vd/al336.html', '', '' FROM `component_types` WHERE `slug` = 'led';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 201, `id`, 'АЛ336Д', 'aл336д', 'al336d', '', '', 'help/vd/al336.html', '', '' FROM `component_types` WHERE `slug` = 'led';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 202, `id`, 'АЛ336Е', 'aл336e', 'al336e', '', '', 'help/vd/al336.html', '', '' FROM `component_types` WHERE `slug` = 'led';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 203, `id`, 'АЛ336Ж', 'aл336ж', 'al336zh', '', '', 'help/vd/al336.html', '', '' FROM `component_types` WHERE `slug` = 'led';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 204, `id`, 'АЛ336И', 'aл336и', 'al336i', '', '', 'help/vd/al336.html', '', '' FROM `component_types` WHERE `slug` = 'led';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 205, `id`, 'АЛ336К', 'aл336k', 'al336k', '', '', 'help/vd/al336.html', '', '' FROM `component_types` WHERE `slug` = 'led';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 206, `id`, 'АЛ336Н', 'aл336h', 'al336n', '', '', 'help/vd/al336.html', '', '' FROM `component_types` WHERE `slug` = 'led';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 207, `id`, 'Д2', 'д2', 'd2', '', 'rus', 'help/vd/d2.html', '', 'отечественный' FROM `component_types` WHERE `slug` = 'diode';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 208, `id`, 'Д223', 'д223', 'd223', '', 'rus', 'help/vd/d223.html', '', 'отечественный' FROM `component_types` WHERE `slug` = 'diode';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 209, `id`, 'Д226', 'д226', 'd226', '', 'rus', 'help/vd/d226.html', '', 'отечественный' FROM `component_types` WHERE `slug` = 'diode';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 210, `id`, 'Д229', 'д229', 'd229', '', 'rus', 'help/vd/d229.html', '', 'отечественный' FROM `component_types` WHERE `slug` = 'diode';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 211, `id`, 'Д237', 'д237', 'd237', '', 'rus', 'help/vd/d237.html', '', 'отечественный' FROM `component_types` WHERE `slug` = 'diode';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 212, `id`, 'Д242-Д248', 'д242д248', 'd242d248', '', 'rus', 'help/vd/d242-d248.html', '', 'отечественный' FROM `component_types` WHERE `slug` = 'diode';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 213, `id`, 'Д9', 'д9', 'd9', '', 'rus', 'help/vd/d9.html', '', 'отечественный' FROM `component_types` WHERE `slug` = 'diode';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 214, `id`, 'FR207', 'fr207', 'fr207', '', 'rus', 'help/vd/fr207.html', '', 'отечественный' FROM `component_types` WHERE `slug` = 'diode';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 215, `id`, 'HFA25PB60', 'hfa25pb60', 'hfa25pb60', '', 'rus', 'help/vd/hfa25pb60.html', '', 'отечественный' FROM `component_types` WHERE `slug` = 'diode';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 216, `id`, 'КЦ402', 'kц402', 'kts402', '', 'rus', 'help/vd/kc402.html', '', 'отечественный' FROM `component_types` WHERE `slug` = 'diode';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 217, `id`, 'КЦ405', 'kц405', 'kts405', '', 'rus', 'help/vd/kc405.html', '', 'отечественный' FROM `component_types` WHERE `slug` = 'diode';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 218, `id`, 'КД105', 'kд105', 'kd105', '', 'rus', 'help/vd/kd105.html', '', 'отечественный' FROM `component_types` WHERE `slug` = 'diode';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 219, `id`, 'КД202', 'kд202', 'kd202', '', 'rus', 'help/vd/kd202.html', '', 'отечественный' FROM `component_types` WHERE `slug` = 'diode';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 220, `id`, 'КД209', 'kд209', 'kd209', '', 'rus', 'help/vd/kd209.html', '', 'отечественный' FROM `component_types` WHERE `slug` = 'diode';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 221, `id`, 'КД226', 'kд226', 'kd226', '', 'rus', 'help/vd/kd226.html', '', 'отечественный' FROM `component_types` WHERE `slug` = 'diode';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 222, `id`, 'КД521', 'kд521', 'kd521', '', 'rus', 'help/vd/kd521.html', '', 'отечественный' FROM `component_types` WHERE `slug` = 'diode';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 223, `id`, 'КД522', 'kд522', 'kd522', '', 'rus', 'help/vd/kd522.html', '', 'отечественный' FROM `component_types` WHERE `slug` = 'diode';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 224, `id`, '2Л101А', '2л101a', '2l101a', '', '', 'help/vd/led-rus.html', '', '' FROM `component_types` WHERE `slug` = 'led';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 225, `id`, '2Л101Б', '2л101б', '2l101b', '', '', 'help/vd/led-rus.html', '', '' FROM `component_types` WHERE `slug` = 'led';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 226, `id`, '3Л102А', '3л102a', '3l102a', '', '', 'help/vd/led-rus.html', '', '' FROM `component_types` WHERE `slug` = 'led';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 227, `id`, '3Л102Б', '3л102б', '3l102b', '', '', 'help/vd/led-rus.html', '', '' FROM `component_types` WHERE `slug` = 'led';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 228, `id`, '3Л102В', '3л102b', '3l102v', '', '', 'help/vd/led-rus.html', '', '' FROM `component_types` WHERE `slug` = 'led';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 229, `id`, '3Л102Г', '3л102г', '3l102g', '', '', 'help/vd/led-rus.html', '', '' FROM `component_types` WHERE `slug` = 'led';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 230, `id`, '3Л102Д', '3л102д', '3l102d', '', '', 'help/vd/led-rus.html', '', '' FROM `component_types` WHERE `slug` = 'led';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 231, `id`, '3Л360А', '3л360a', '3l360a', '', '', 'help/vd/led-rus.html', '', '' FROM `component_types` WHERE `slug` = 'led';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 232, `id`, '3Л360Б', '3л360б', '3l360b', '', '', 'help/vd/led-rus.html', '', '' FROM `component_types` WHERE `slug` = 'led';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 233, `id`, '3ЛС331А', '3лc331a', '3ls331a', '', '', 'help/vd/led-rus.html', '', '' FROM `component_types` WHERE `slug` = 'led';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 234, `id`, 'АЛ102А', 'aл102a', 'al102a', '', '', 'help/vd/led-rus.html', '', '' FROM `component_types` WHERE `slug` = 'led';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 235, `id`, 'АЛ102АМ', 'aл102am', 'al102am', '', '', 'help/vd/led-rus.html', '', '' FROM `component_types` WHERE `slug` = 'led';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 236, `id`, 'АЛ102Б', 'aл102б', 'al102b', '', '', 'help/vd/led-rus.html', '', '' FROM `component_types` WHERE `slug` = 'led';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 237, `id`, 'АЛ102БМ', 'aл102бm', 'al102bm', '', '', 'help/vd/led-rus.html', '', '' FROM `component_types` WHERE `slug` = 'led';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 238, `id`, 'АЛ102В', 'aл102b', 'al102v', '', '', 'help/vd/led-rus.html', '', '' FROM `component_types` WHERE `slug` = 'led';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 239, `id`, 'АЛ102ВМ', 'aл102bm', 'al102vm', '', '', 'help/vd/led-rus.html', '', '' FROM `component_types` WHERE `slug` = 'led';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 240, `id`, 'АЛ102Г', 'aл102г', 'al102g', '', '', 'help/vd/led-rus.html', '', '' FROM `component_types` WHERE `slug` = 'led';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 241, `id`, 'АЛ102ГМ', 'aл102гm', 'al102gm', '', '', 'help/vd/led-rus.html', '', '' FROM `component_types` WHERE `slug` = 'led';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 242, `id`, 'АЛ102Д', 'aл102д', 'al102d', '', '', 'help/vd/led-rus.html', '', '' FROM `component_types` WHERE `slug` = 'led';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 243, `id`, 'АЛ102ДМ', 'aл102дm', 'al102dm', '', '', 'help/vd/led-rus.html', '', '' FROM `component_types` WHERE `slug` = 'led';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 244, `id`, 'АЛ112А', 'aл112a', 'al112a', '', '', 'help/vd/led-rus.html', '', '' FROM `component_types` WHERE `slug` = 'led';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 245, `id`, 'АЛ112Б', 'aл112б', 'al112b', '', '', 'help/vd/led-rus.html', '', '' FROM `component_types` WHERE `slug` = 'led';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 246, `id`, 'АЛ112В', 'aл112b', 'al112v', '', '', 'help/vd/led-rus.html', '', '' FROM `component_types` WHERE `slug` = 'led';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 247, `id`, 'АЛ112Г', 'aл112г', 'al112g', '', '', 'help/vd/led-rus.html', '', '' FROM `component_types` WHERE `slug` = 'led';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 248, `id`, 'АЛ112Д', 'aл112д', 'al112d', '', '', 'help/vd/led-rus.html', '', '' FROM `component_types` WHERE `slug` = 'led';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 249, `id`, 'АЛ112Е', 'aл112e', 'al112e', '', '', 'help/vd/led-rus.html', '', '' FROM `component_types` WHERE `slug` = 'led';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 250, `id`, 'АЛ112Ж', 'aл112ж', 'al112zh', '', '', 'help/vd/led-rus.html', '', '' FROM `component_types` WHERE `slug` = 'led';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 251, `id`, 'АЛ112И', 'aл112и', 'al112i', '', '', 'help/vd/led-rus.html', '', '' FROM `component_types` WHERE `slug` = 'led';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 252, `id`, 'АЛ112К', 'aл112k', 'al112k', '', '', 'help/vd/led-rus.html', '', '' FROM `component_types` WHERE `slug` = 'led';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 253, `id`, 'АЛ112Л', 'aл112л', 'al112l', '', '', 'help/vd/led-rus.html', '', '' FROM `component_types` WHERE `slug` = 'led';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 254, `id`, 'АЛ112М', 'aл112m', 'al112m', '', '', 'help/vd/led-rus.html', '', '' FROM `component_types` WHERE `slug` = 'led';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 255, `id`, 'АЛ301А-1', 'aл301a1', 'al301a1', '', '', 'help/vd/led-rus.html', '', '' FROM `component_types` WHERE `slug` = 'led';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 256, `id`, 'АЛ301Б-1', 'aл301б1', 'al301b1', '', '', 'help/vd/led-rus.html', '', '' FROM `component_types` WHERE `slug` = 'led';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 257, `id`, 'АЛ307А', 'aл307a', 'al307a', '', '', 'help/vd/led-rus.html', '', '' FROM `component_types` WHERE `slug` = 'led';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 258, `id`, 'АЛ307АМ', 'aл307am', 'al307am', '', '', 'help/vd/led-rus.html', '', '' FROM `component_types` WHERE `slug` = 'led';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 259, `id`, 'АЛ307Б', 'aл307б', 'al307b', '', '', 'help/vd/led-rus.html', '', '' FROM `component_types` WHERE `slug` = 'led';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 260, `id`, 'АЛ307БМ', 'aл307бm', 'al307bm', '', '', 'help/vd/led-rus.html', '', '' FROM `component_types` WHERE `slug` = 'led';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 261, `id`, 'АЛ307В', 'aл307b', 'al307v', '', '', 'help/vd/led-rus.html', '', '' FROM `component_types` WHERE `slug` = 'led';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 262, `id`, 'АЛ307ВМ', 'aл307bm', 'al307vm', '', '', 'help/vd/led-rus.html', '', '' FROM `component_types` WHERE `slug` = 'led';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 263, `id`, 'АЛ307Г', 'aл307г', 'al307g', '', '', 'help/vd/led-rus.html', '', '' FROM `component_types` WHERE `slug` = 'led';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 264, `id`, 'АЛ307ГМ', 'aл307гm', 'al307gm', '', '', 'help/vd/led-rus.html', '', '' FROM `component_types` WHERE `slug` = 'led';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 265, `id`, 'АЛ307Д', 'aл307д', 'al307d', '', '', 'help/vd/led-rus.html', '', '' FROM `component_types` WHERE `slug` = 'led';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 266, `id`, 'АЛ307ДМ', 'aл307дm', 'al307dm', '', '', 'help/vd/led-rus.html', '', '' FROM `component_types` WHERE `slug` = 'led';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 267, `id`, 'АЛ307Е', 'aл307e', 'al307e', '', '', 'help/vd/led-rus.html', '', '' FROM `component_types` WHERE `slug` = 'led';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 268, `id`, 'АЛ307ЕМ', 'aл307em', 'al307em', '', '', 'help/vd/led-rus.html', '', '' FROM `component_types` WHERE `slug` = 'led';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 269, `id`, 'АЛ307ЖМ', 'aл307жm', 'al307zhm', '', '', 'help/vd/led-rus.html', '', '' FROM `component_types` WHERE `slug` = 'led';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 270, `id`, 'АЛ307И', 'aл307и', 'al307i', '', '', 'help/vd/led-rus.html', '', '' FROM `component_types` WHERE `slug` = 'led';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 271, `id`, 'АЛ307КМ', 'aл307km', 'al307km', '', '', 'help/vd/led-rus.html', '', '' FROM `component_types` WHERE `slug` = 'led';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 272, `id`, 'АЛ307Л', 'aл307л', 'al307l', '', '', 'help/vd/led-rus.html', '', '' FROM `component_types` WHERE `slug` = 'led';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 273, `id`, 'АЛ307НМ', 'aл307hm', 'al307nm', '', '', 'help/vd/led-rus.html', '', '' FROM `component_types` WHERE `slug` = 'led';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 274, `id`, 'АЛ310А', 'aл310a', 'al310a', '', '', 'help/vd/led-rus.html', '', '' FROM `component_types` WHERE `slug` = 'led';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 275, `id`, 'АЛ310Б', 'aл310б', 'al310b', '', '', 'help/vd/led-rus.html', '', '' FROM `component_types` WHERE `slug` = 'led';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 276, `id`, 'АЛ316А', 'aл316a', 'al316a', '', '', 'help/vd/led-rus.html', '', '' FROM `component_types` WHERE `slug` = 'led';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 277, `id`, 'АЛ316Б', 'aл316б', 'al316b', '', '', 'help/vd/led-rus.html', '', '' FROM `component_types` WHERE `slug` = 'led';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 278, `id`, 'АЛ341А', 'aл341a', 'al341a', '', '', 'help/vd/led-rus.html', '', '' FROM `component_types` WHERE `slug` = 'led';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 279, `id`, 'АЛ341Б', 'aл341б', 'al341b', '', '', 'help/vd/led-rus.html', '', '' FROM `component_types` WHERE `slug` = 'led';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 280, `id`, 'АЛ341В', 'aл341b', 'al341v', '', '', 'help/vd/led-rus.html', '', '' FROM `component_types` WHERE `slug` = 'led';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 281, `id`, 'АЛ341Г', 'aл341г', 'al341g', '', '', 'help/vd/led-rus.html', '', '' FROM `component_types` WHERE `slug` = 'led';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 282, `id`, 'АЛ341Д', 'aл341д', 'al341d', '', '', 'help/vd/led-rus.html', '', '' FROM `component_types` WHERE `slug` = 'led';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 283, `id`, 'АЛ341Е', 'aл341e', 'al341e', '', '', 'help/vd/led-rus.html', '', '' FROM `component_types` WHERE `slug` = 'led';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 284, `id`, 'АЛ341И', 'aл341и', 'al341i', '', '', 'help/vd/led-rus.html', '', '' FROM `component_types` WHERE `slug` = 'led';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 285, `id`, 'АЛ341К', 'aл341k', 'al341k', '', '', 'help/vd/led-rus.html', '', '' FROM `component_types` WHERE `slug` = 'led';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 286, `id`, 'АЛС331А', 'aлc331a', 'als331a', '', '', 'help/vd/led-rus.html', '', '' FROM `component_types` WHERE `slug` = 'led';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 287, `id`, 'КИПД01А-1Л', 'kипд01a1л', 'kipd01a1l', '', '', 'help/vd/led-rus.html', '', '' FROM `component_types` WHERE `slug` = 'led';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 288, `id`, 'КИПД01Б-1Л', 'kипд01б1л', 'kipd01b1l', '', '', 'help/vd/led-rus.html', '', '' FROM `component_types` WHERE `slug` = 'led';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 289, `id`, 'КИПД02А-1К', 'kипд02a1k', 'kipd02a1k', '', '', 'help/vd/led-rus.html', '', '' FROM `component_types` WHERE `slug` = 'led';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 290, `id`, 'КИПД02Б-1К', 'kипд02б1k', 'kipd02b1k', '', '', 'help/vd/led-rus.html', '', '' FROM `component_types` WHERE `slug` = 'led';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 291, `id`, 'КИПД02В-1Л', 'kипд02b1л', 'kipd02v1l', '', '', 'help/vd/led-rus.html', '', '' FROM `component_types` WHERE `slug` = 'led';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 292, `id`, 'КИПД02Г-1Л', 'kипд02г1л', 'kipd02g1l', '', '', 'help/vd/led-rus.html', '', '' FROM `component_types` WHERE `slug` = 'led';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 293, `id`, 'КИПД02Д-1Ж', 'kипд02д1ж', 'kipd02d1zh', '', '', 'help/vd/led-rus.html', '', '' FROM `component_types` WHERE `slug` = 'led';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 294, `id`, 'КИПД02Е-1Ж', 'kипд02e1ж', 'kipd02e1zh', '', '', 'help/vd/led-rus.html', '', '' FROM `component_types` WHERE `slug` = 'led';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 295, `id`, 'КИПД03А-1Ж', 'kипд03a1ж', 'kipd03a1zh', '', '', 'help/vd/led-rus.html', '', '' FROM `component_types` WHERE `slug` = 'led';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 296, `id`, 'КИПД03А-1К', 'kипд03a1k', 'kipd03a1k', '', '', 'help/vd/led-rus.html', '', '' FROM `component_types` WHERE `slug` = 'led';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 297, `id`, 'КИПД03А-1Л', 'kипд03a1л', 'kipd03a1l', '', '', 'help/vd/led-rus.html', '', '' FROM `component_types` WHERE `slug` = 'led';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 298, `id`, 'КИПД04А-1К', 'kипд04a1k', 'kipd04a1k', '', '', 'help/vd/led-rus.html', '', '' FROM `component_types` WHERE `slug` = 'led';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 299, `id`, 'КИПД04Б-1К', 'kипд04б1k', 'kipd04b1k', '', '', 'help/vd/led-rus.html', '', '' FROM `component_types` WHERE `slug` = 'led';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 300, `id`, 'КИПД05А-1К', 'kипд05a1k', 'kipd05a1k', '', '', 'help/vd/led-rus.html', '', '' FROM `component_types` WHERE `slug` = 'led';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 301, `id`, 'КИПД05Б-1Л', 'kипд05б1л', 'kipd05b1l', '', '', 'help/vd/led-rus.html', '', '' FROM `component_types` WHERE `slug` = 'led';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 302, `id`, 'КИПД05В-1Ж', 'kипд05b1ж', 'kipd05v1zh', '', '', 'help/vd/led-rus.html', '', '' FROM `component_types` WHERE `slug` = 'led';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 303, `id`, 'КИПД06А-1К', 'kипд06a1k', 'kipd06a1k', '', '', 'help/vd/led-rus.html', '', '' FROM `component_types` WHERE `slug` = 'led';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 304, `id`, 'КИПД06Б-1К', 'kипд06б1k', 'kipd06b1k', '', '', 'help/vd/led-rus.html', '', '' FROM `component_types` WHERE `slug` = 'led';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 305, `id`, 'КИПД06В-1Л', 'kипд06b1л', 'kipd06v1l', '', '', 'help/vd/led-rus.html', '', '' FROM `component_types` WHERE `slug` = 'led';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 306, `id`, 'КИПД06Г-1Л', 'kипд06г1л', 'kipd06g1l', '', '', 'help/vd/led-rus.html', '', '' FROM `component_types` WHERE `slug` = 'led';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 307, `id`, 'КИПМ01А-1К', 'kипm01a1k', 'kipm01a1k', '', '', 'help/vd/led-rus.html', '', '' FROM `component_types` WHERE `slug` = 'led';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 308, `id`, 'КИПМ01Б-1К', 'kипm01б1k', 'kipm01b1k', '', '', 'help/vd/led-rus.html', '', '' FROM `component_types` WHERE `slug` = 'led';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 309, `id`, 'КИПМ01В-1Л', 'kипm01b1л', 'kipm01v1l', '', '', 'help/vd/led-rus.html', '', '' FROM `component_types` WHERE `slug` = 'led';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 310, `id`, 'КИПМ01Г-1Л', 'kипm01г1л', 'kipm01g1l', '', '', 'help/vd/led-rus.html', '', '' FROM `component_types` WHERE `slug` = 'led';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 311, `id`, 'КИПМ01Д-1Л', 'kипm01д1л', 'kipm01d1l', '', '', 'help/vd/led-rus.html', '', '' FROM `component_types` WHERE `slug` = 'led';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 312, `id`, 'КИПМ02А-1К', 'kипm02a1k', 'kipm02a1k', '', '', 'help/vd/led-rus.html', '', '' FROM `component_types` WHERE `slug` = 'led';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 313, `id`, 'КИПМ02Б-1К', 'kипm02б1k', 'kipm02b1k', '', '', 'help/vd/led-rus.html', '', '' FROM `component_types` WHERE `slug` = 'led';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 314, `id`, 'КИПМ02В-1Л', 'kипm02b1л', 'kipm02v1l', '', '', 'help/vd/led-rus.html', '', '' FROM `component_types` WHERE `slug` = 'led';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 315, `id`, 'КИПМ02Г-1Л', 'kипm02г1л', 'kipm02g1l', '', '', 'help/vd/led-rus.html', '', '' FROM `component_types` WHERE `slug` = 'led';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 316, `id`, 'КИПМ02Д-1Л', 'kипm02д1л', 'kipm02d1l', '', '', 'help/vd/led-rus.html', '', '' FROM `component_types` WHERE `slug` = 'led';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 317, `id`, 'КИПМ03А-1К', 'kипm03a1k', 'kipm03a1k', '', '', 'help/vd/led-rus.html', '', '' FROM `component_types` WHERE `slug` = 'led';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 318, `id`, 'КИПМ03Б-1К', 'kипm03б1k', 'kipm03b1k', '', '', 'help/vd/led-rus.html', '', '' FROM `component_types` WHERE `slug` = 'led';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 319, `id`, 'КИПМ03В-1Л', 'kипm03b1л', 'kipm03v1l', '', '', 'help/vd/led-rus.html', '', '' FROM `component_types` WHERE `slug` = 'led';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 320, `id`, 'КИПМ03Г-1Л', 'kипm03г1л', 'kipm03g1l', '', '', 'help/vd/led-rus.html', '', '' FROM `component_types` WHERE `slug` = 'led';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 321, `id`, 'КИПМ03Д-1Л', 'kипm03д1л', 'kipm03d1l', '', '', 'help/vd/led-rus.html', '', '' FROM `component_types` WHERE `slug` = 'led';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 322, `id`, 'КИПМ04А-1К', 'kипm04a1k', 'kipm04a1k', '', '', 'help/vd/led-rus.html', '', '' FROM `component_types` WHERE `slug` = 'led';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 323, `id`, 'КИПМ04Б-1К', 'kипm04б1k', 'kipm04b1k', '', '', 'help/vd/led-rus.html', '', '' FROM `component_types` WHERE `slug` = 'led';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 324, `id`, 'КИПМ04В-1Л', 'kипm04b1л', 'kipm04v1l', '', '', 'help/vd/led-rus.html', '', '' FROM `component_types` WHERE `slug` = 'led';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 325, `id`, 'КИПМ04Г-1Л', 'kипm04г1л', 'kipm04g1l', '', '', 'help/vd/led-rus.html', '', '' FROM `component_types` WHERE `slug` = 'led';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 326, `id`, 'КИПМ04Д-1Л', 'kипm04д1л', 'kipm04d1l', '', '', 'help/vd/led-rus.html', '', '' FROM `component_types` WHERE `slug` = 'led';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 327, `id`, 'КЛ101А', 'kл101a', 'kl101a', '', '', 'help/vd/led-rus.html', '', '' FROM `component_types` WHERE `slug` = 'led';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 328, `id`, 'КЛ101Б', 'kл101б', 'kl101b', '', '', 'help/vd/led-rus.html', '', '' FROM `component_types` WHERE `slug` = 'led';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 329, `id`, 'КЛ101В', 'kл101b', 'kl101v', '', '', 'help/vd/led-rus.html', '', '' FROM `component_types` WHERE `slug` = 'led';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 330, `id`, 'КЛ360А', 'kл360a', 'kl360a', '', '', 'help/vd/led-rus.html', '', '' FROM `component_types` WHERE `slug` = 'led';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 331, `id`, 'КЛ360Б', 'kл360б', 'kl360b', '', '', 'help/vd/led-rus.html', '', '' FROM `component_types` WHERE `slug` = 'led';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 332, `id`, 'КЛД901А', 'kлд901a', 'kld901a', '', '', 'help/vd/led-rus.html', '', '' FROM `component_types` WHERE `slug` = 'led';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 333, `id`, 'PBL405', 'pbl405', 'pbl405', '', 'rus', 'help/vd/pbl405.html', '', 'отечественный' FROM `component_types` WHERE `slug` = 'diode';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 334, `id`, 'RS602', 'rs602', 'rs602', '', 'rus', 'help/vd/rs602.html', '', 'отечественный' FROM `component_types` WHERE `slug` = 'diode';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 335, `id`, 'SBL2030CT', 'sbl2030ct', 'sbl2030ct', '', 'rus', 'help/vd/sbl2060.html', '', 'отечественный' FROM `component_types` WHERE `slug` = 'diode';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 336, `id`, 'SBL2040CT', 'sbl2040ct', 'sbl2040ct', '', 'rus', 'help/vd/sbl2060.html', '', 'отечественный' FROM `component_types` WHERE `slug` = 'diode';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 337, `id`, 'SBL2050CT', 'sbl2050ct', 'sbl2050ct', '', 'rus', 'help/vd/sbl2060.html', '', 'отечественный' FROM `component_types` WHERE `slug` = 'diode';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 338, `id`, 'SBL2060CT', 'sbl2060ct', 'sbl2060ct', '', 'rus', 'help/vd/sbl2060.html', '', 'отечественный' FROM `component_types` WHERE `slug` = 'diode';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 339, `id`, 'HV82FI', 'hv82fi', 'hv82fi', '', 'foreign', 'help/vt/vt-field/hv82fi.html', '', 'зарубежный' FROM `component_types` WHERE `slug` = 'transistor_fet';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 340, `id`, 'IRF520', 'irf520', 'irf520', '', 'foreign', 'help/vt/vt-field/irf520.html', '', 'зарубежный' FROM `component_types` WHERE `slug` = 'transistor_fet';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 341, `id`, 'IRF840', 'irf840', 'irf840', '', 'foreign', 'help/vt/vt-field/irf840.html', '', 'зарубежный' FROM `component_types` WHERE `slug` = 'transistor_fet';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 342, `id`, 'IRL3705N', 'irl3705n', 'irl3705n', '', 'foreign', 'help/vt/vt-field/irl3705n.html', '', 'зарубежный' FROM `component_types` WHERE `slug` = 'transistor_fet';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 343, `id`, '2П103 А', '2п103a', '2p103a', '', 'rus', 'help/vt/vt-field/kp103.html', '', 'отечественный' FROM `component_types` WHERE `slug` = 'transistor_fet';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 344, `id`, '2П103 АР', '2п103ap', '2p103ar', '', 'rus', 'help/vt/vt-field/kp103.html', '', 'отечественный' FROM `component_types` WHERE `slug` = 'transistor_fet';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 345, `id`, '2П103 Б', '2п103б', '2p103b', '', 'rus', 'help/vt/vt-field/kp103.html', '', 'отечественный' FROM `component_types` WHERE `slug` = 'transistor_fet';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 346, `id`, '2П103 БР', '2п103бp', '2p103br', '', 'rus', 'help/vt/vt-field/kp103.html', '', 'отечественный' FROM `component_types` WHERE `slug` = 'transistor_fet';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 347, `id`, '2П103 В', '2п103b', '2p103v', '', 'rus', 'help/vt/vt-field/kp103.html', '', 'отечественный' FROM `component_types` WHERE `slug` = 'transistor_fet';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 348, `id`, '2П103 ВР', '2п103bp', '2p103vr', '', 'rus', 'help/vt/vt-field/kp103.html', '', 'отечественный' FROM `component_types` WHERE `slug` = 'transistor_fet';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 349, `id`, '2П103 Г', '2п103г', '2p103g', '', 'rus', 'help/vt/vt-field/kp103.html', '', 'отечественный' FROM `component_types` WHERE `slug` = 'transistor_fet';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 350, `id`, '2П103 ГР', '2п103гp', '2p103gr', '', 'rus', 'help/vt/vt-field/kp103.html', '', 'отечественный' FROM `component_types` WHERE `slug` = 'transistor_fet';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 351, `id`, '2П103 Д', '2п103д', '2p103d', '', 'rus', 'help/vt/vt-field/kp103.html', '', 'отечественный' FROM `component_types` WHERE `slug` = 'transistor_fet';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 352, `id`, '2П103 ДР', '2п103дp', '2p103dr', '', 'rus', 'help/vt/vt-field/kp103.html', '', 'отечественный' FROM `component_types` WHERE `slug` = 'transistor_fet';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 353, `id`, 'КП103 Е1', 'kп103e1', 'kp103e1', '', 'rus', 'help/vt/vt-field/kp103.html', '', 'отечественный' FROM `component_types` WHERE `slug` = 'transistor_fet';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 354, `id`, 'КП103 ЕР', 'kп103ep', 'kp103er', '', 'rus', 'help/vt/vt-field/kp103.html', '', 'отечественный' FROM `component_types` WHERE `slug` = 'transistor_fet';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 355, `id`, 'КП103 Ж1', 'kп103ж1', 'kp103zh1', '', 'rus', 'help/vt/vt-field/kp103.html', '', 'отечественный' FROM `component_types` WHERE `slug` = 'transistor_fet';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 356, `id`, 'КП103 ЖР', 'kп103жp', 'kp103zhr', '', 'rus', 'help/vt/vt-field/kp103.html', '', 'отечественный' FROM `component_types` WHERE `slug` = 'transistor_fet';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 357, `id`, 'КП103 И1', 'kп103и1', 'kp103i1', '', 'rus', 'help/vt/vt-field/kp103.html', '', 'отечественный' FROM `component_types` WHERE `slug` = 'transistor_fet';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 358, `id`, 'КП103 ИР', 'kп103иp', 'kp103ir', '', 'rus', 'help/vt/vt-field/kp103.html', '', 'отечественный' FROM `component_types` WHERE `slug` = 'transistor_fet';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 359, `id`, 'КП103 К1', 'kп103k1', 'kp103k1', '', 'rus', 'help/vt/vt-field/kp103.html', '', 'отечественный' FROM `component_types` WHERE `slug` = 'transistor_fet';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 360, `id`, 'КП103 КР', 'kп103kp', 'kp103kr', '', 'rus', 'help/vt/vt-field/kp103.html', '', 'отечественный' FROM `component_types` WHERE `slug` = 'transistor_fet';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 361, `id`, 'КП103 Л1', 'kп103л1', 'kp103l1', '', 'rus', 'help/vt/vt-field/kp103.html', '', 'отечественный' FROM `component_types` WHERE `slug` = 'transistor_fet';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 362, `id`, 'КП103 ЛР', 'kп103лp', 'kp103lr', '', 'rus', 'help/vt/vt-field/kp103.html', '', 'отечественный' FROM `component_types` WHERE `slug` = 'transistor_fet';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 363, `id`, 'КП103 М1', 'kп103m1', 'kp103m1', '', 'rus', 'help/vt/vt-field/kp103.html', '', 'отечественный' FROM `component_types` WHERE `slug` = 'transistor_fet';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 364, `id`, 'КП103 МР', 'kп103mp', 'kp103mr', '', 'rus', 'help/vt/vt-field/kp103.html', '', 'отечественный' FROM `component_types` WHERE `slug` = 'transistor_fet';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 365, `id`, 'КП103Е', 'kп103e', 'kp103e', '', 'rus', 'help/vt/vt-field/kp103.html', '', 'отечественный' FROM `component_types` WHERE `slug` = 'transistor_fet';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 366, `id`, 'КП103Е1', 'kп103e1', 'kp103e1', '', 'rus', 'help/vt/vt-field/kp103.html', '', 'отечественный' FROM `component_types` WHERE `slug` = 'transistor_fet';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 367, `id`, 'КП103ЕР', 'kп103ep', 'kp103er', '', 'rus', 'help/vt/vt-field/kp103.html', '', 'отечественный' FROM `component_types` WHERE `slug` = 'transistor_fet';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 368, `id`, 'КП103Ж', 'kп103ж', 'kp103zh', '', 'rus', 'help/vt/vt-field/kp103.html', '', 'отечественный' FROM `component_types` WHERE `slug` = 'transistor_fet';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 369, `id`, 'КП103И', 'kп103и', 'kp103i', '', 'rus', 'help/vt/vt-field/kp103.html', '', 'отечественный' FROM `component_types` WHERE `slug` = 'transistor_fet';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 370, `id`, 'КП103К', 'kп103k', 'kp103k', '', 'rus', 'help/vt/vt-field/kp103.html', '', 'отечественный' FROM `component_types` WHERE `slug` = 'transistor_fet';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 371, `id`, 'КП103Л', 'kп103л', 'kp103l', '', 'rus', 'help/vt/vt-field/kp103.html', '', 'отечественный' FROM `component_types` WHERE `slug` = 'transistor_fet';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 372, `id`, 'КП103М', 'kп103m', 'kp103m', '', 'rus', 'help/vt/vt-field/kp103.html', '', 'отечественный' FROM `component_types` WHERE `slug` = 'transistor_fet';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 373, `id`, 'КП302', 'kп302', 'kp302', '', 'rus', 'help/vt/vt-field/kp302.html', '', 'отечественный' FROM `component_types` WHERE `slug` = 'transistor_fet';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 374, `id`, 'КП303А', 'kп303a', 'kp303a', '', 'rus', 'help/vt/vt-field/kp303.html', '', 'отечественный' FROM `component_types` WHERE `slug` = 'transistor_fet';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 375, `id`, 'КП303Б', 'kп303б', 'kp303b', '', 'rus', 'help/vt/vt-field/kp303.html', '', 'отечественный' FROM `component_types` WHERE `slug` = 'transistor_fet';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 376, `id`, 'КП303В', 'kп303b', 'kp303v', '', 'rus', 'help/vt/vt-field/kp303.html', '', 'отечественный' FROM `component_types` WHERE `slug` = 'transistor_fet';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 377, `id`, 'КП303Г', 'kп303г', 'kp303g', '', 'rus', 'help/vt/vt-field/kp303.html', '', 'отечественный' FROM `component_types` WHERE `slug` = 'transistor_fet';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 378, `id`, 'КП303Д', 'kп303д', 'kp303d', '', 'rus', 'help/vt/vt-field/kp303.html', '', 'отечественный' FROM `component_types` WHERE `slug` = 'transistor_fet';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 379, `id`, 'КП303Е', 'kп303e', 'kp303e', '', 'rus', 'help/vt/vt-field/kp303.html', '', 'отечественный' FROM `component_types` WHERE `slug` = 'transistor_fet';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 380, `id`, 'КП303Ж', 'kп303ж', 'kp303zh', '', 'rus', 'help/vt/vt-field/kp303.html', '', 'отечественный' FROM `component_types` WHERE `slug` = 'transistor_fet';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 381, `id`, 'КП303И', 'kп303и', 'kp303i', '', 'rus', 'help/vt/vt-field/kp303.html', '', 'отечественный' FROM `component_types` WHERE `slug` = 'transistor_fet';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 382, `id`, '13003', '13003', '13003', 'n-p-n', 'foreign', 'help/vt/vtb-import/vtb-import-npn/13003.html', '', 'n-p-n, зарубежный' FROM `component_types` WHERE `slug` = 'transistor_bipolar';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 383, `id`, '2N2222', '2n2222', '2n2222', 'n-p-n', 'foreign', 'help/vt/vtb-import/vtb-import-npn/2n2222.html', '', 'n-p-n, зарубежный' FROM `component_types` WHERE `slug` = 'transistor_bipolar';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 384, `id`, '2N3904', '2n3904', '2n3904', 'n-p-n', 'foreign', 'help/vt/vtb-import/vtb-import-npn/2n3904.html', '', 'n-p-n, зарубежный' FROM `component_types` WHERE `slug` = 'transistor_bipolar';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 385, `id`, '2SC4596', '2sc4596', '2sc4596', 'n-p-n', 'foreign', 'help/vt/vtb-import/vtb-import-npn/2s4596.html', '', 'n-p-n, зарубежный' FROM `component_types` WHERE `slug` = 'transistor_bipolar';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 386, `id`, '2SC4106', '2sc4106', '2sc4106', 'n-p-n', 'foreign', 'help/vt/vtb-import/vtb-import-npn/2sc4106.html', '', 'n-p-n, зарубежный' FROM `component_types` WHERE `slug` = 'transistor_bipolar';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 387, `id`, '2SC4242', '2sc4242', '2sc4242', 'n-p-n', 'foreign', 'help/vt/vtb-import/vtb-import-npn/2sc4242.html', '', 'n-p-n, зарубежный' FROM `component_types` WHERE `slug` = 'transistor_bipolar';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 388, `id`, 'BC337', 'bc337', 'bc337', 'n-p-n', 'foreign', 'help/vt/vtb-import/vtb-import-npn/bc337.html', '', 'n-p-n, зарубежный' FROM `component_types` WHERE `slug` = 'transistor_bipolar';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 389, `id`, 'BC547', 'bc547', 'bc547', 'n-p-n', 'foreign', 'help/vt/vtb-import/vtb-import-npn/bc547.html', '', 'n-p-n, зарубежный' FROM `component_types` WHERE `slug` = 'transistor_bipolar';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 390, `id`, 'C1815', 'c1815', 'c1815', 'n-p-n', 'foreign', 'help/vt/vtb-import/vtb-import-npn/c1815.html', '', 'n-p-n, зарубежный' FROM `component_types` WHERE `slug` = 'transistor_bipolar';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 391, `id`, 'C3207', 'c3207', 'c3207', 'n-p-n', 'foreign', 'help/vt/vtb-import/vtb-import-npn/c3207.html', '', 'n-p-n, зарубежный' FROM `component_types` WHERE `slug` = 'transistor_bipolar';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 392, `id`, 'C4046', 'c4046', 'c4046', 'n-p-n', 'foreign', 'help/vt/vtb-import/vtb-import-npn/c4046.html', '', 'n-p-n, зарубежный' FROM `component_types` WHERE `slug` = 'transistor_bipolar';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 393, `id`, 'C8050', 'c8050', 'c8050', 'n-p-n', 'foreign', 'help/vt/vtb-import/vtb-import-npn/c8050.html', '', 'n-p-n, зарубежный' FROM `component_types` WHERE `slug` = 'transistor_bipolar';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 394, `id`, 'C945', 'c945', 'c945', 'n-p-n', 'foreign', 'help/vt/vtb-import/vtb-import-npn/c945.html', '', 'n-p-n, зарубежный' FROM `component_types` WHERE `slug` = 'transistor_bipolar';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 395, `id`, 'D1415a', 'd1415a', 'd1415a', 'n-p-n', 'foreign', 'help/vt/vtb-import/vtb-import-npn/d1415a.html', '', 'n-p-n, зарубежный' FROM `component_types` WHERE `slug` = 'transistor_bipolar';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 396, `id`, 'S8050', 's8050', 's8050', 'n-p-n', 'foreign', 'help/vt/vtb-import/vtb-import-npn/s8050.html', '', 'n-p-n, зарубежный' FROM `component_types` WHERE `slug` = 'transistor_bipolar';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 397, `id`, 'S90140', 's90140', 's90140', 'n-p-n', 'foreign', 'help/vt/vtb-import/vtb-import-npn/s9014.html', '', 'n-p-n, зарубежный' FROM `component_types` WHERE `slug` = 'transistor_bipolar';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 398, `id`, '2N2907', '2n2907', '2n2907', 'p-n-p', 'foreign', 'help/vt/vtb-import/vtb-import-pnp/2n2907.html', '', 'p-n-p, зарубежный' FROM `component_types` WHERE `slug` = 'transistor_bipolar';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 399, `id`, '2N3906', '2n3906', '2n3906', 'p-n-p', 'foreign', 'help/vt/vtb-import/vtb-import-pnp/2n3906.html', '', 'p-n-p, зарубежный' FROM `component_types` WHERE `slug` = 'transistor_bipolar';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 400, `id`, 'A1015', 'a1015', 'a1015', 'p-n-p', 'foreign', 'help/vt/vtb-import/vtb-import-pnp/a1015.html', '', 'p-n-p, зарубежный' FROM `component_types` WHERE `slug` = 'transistor_bipolar';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 401, `id`, 'A733', 'a733', 'a733', 'p-n-p', 'foreign', 'help/vt/vtb-import/vtb-import-pnp/a733.html', '', 'p-n-p, зарубежный' FROM `component_types` WHERE `slug` = 'transistor_bipolar';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 402, `id`, 'BC327', 'bc327', 'bc327', 'p-n-p', 'foreign', 'help/vt/vtb-import/vtb-import-pnp/bc327.html', '', 'p-n-p, зарубежный' FROM `component_types` WHERE `slug` = 'transistor_bipolar';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 403, `id`, 'BC557', 'bc557', 'bc557', 'p-n-p', 'foreign', 'help/vt/vtb-import/vtb-import-pnp/bc557.html', '', 'p-n-p, зарубежный' FROM `component_types` WHERE `slug` = 'transistor_bipolar';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 404, `id`, 'C8550', 'c8550', 'c8550', 'p-n-p', 'foreign', 'help/vt/vtb-import/vtb-import-pnp/c8550.html', '', 'p-n-p, зарубежный' FROM `component_types` WHERE `slug` = 'transistor_bipolar';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 405, `id`, 'KSA614', 'ksa614', 'ksa614', 'p-n-p', 'foreign', 'help/vt/vtb-import/vtb-import-pnp/ksa614y.html', '', 'p-n-p, зарубежный' FROM `component_types` WHERE `slug` = 'transistor_bipolar';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 406, `id`, 'S8550', 's8550', 's8550', 'p-n-p', 'foreign', 'help/vt/vtb-import/vtb-import-pnp/s8550.html', '', 'p-n-p, зарубежный' FROM `component_types` WHERE `slug` = 'transistor_bipolar';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 407, `id`, 'КТ306-КТ3168', 'kt306kt3168', 'kt306kt3168', '', 'rus', 'help/vt/vtb-rus/kt306-kt3168.html', '', 'отечественный' FROM `component_types` WHERE `slug` = 'transistor_bipolar';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 408, `id`, 'МП25', 'mп25', 'mp25', '', 'rus', 'help/vt/vtb-rus/mp25-42.html', '', 'отечественный' FROM `component_types` WHERE `slug` = 'transistor_bipolar';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 409, `id`, 'ГТ404А', 'гt404a', 'gt404a', 'n-p-n', 'rus', 'help/vt/vtb-rus/vtb-rus-npn/gt404.html', '', 'n-p-n, отечественный' FROM `component_types` WHERE `slug` = 'transistor_bipolar';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 410, `id`, 'ГТ404Б', 'гt404б', 'gt404b', 'n-p-n', 'rus', 'help/vt/vtb-rus/vtb-rus-npn/gt404.html', '', 'n-p-n, отечественный' FROM `component_types` WHERE `slug` = 'transistor_bipolar';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 411, `id`, 'ГТ404В', 'гt404b', 'gt404v', 'n-p-n', 'rus', 'help/vt/vtb-rus/vtb-rus-npn/gt404.html', '', 'n-p-n, отечественный' FROM `component_types` WHERE `slug` = 'transistor_bipolar';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 412, `id`, 'ГТ404Г', 'гt404г', 'gt404g', 'n-p-n', 'rus', 'help/vt/vtb-rus/vtb-rus-npn/gt404.html', '', 'n-p-n, отечественный' FROM `component_types` WHERE `slug` = 'transistor_bipolar';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 413, `id`, 'ГТ404Е', 'гt404e', 'gt404e', 'n-p-n', 'rus', 'help/vt/vtb-rus/vtb-rus-npn/gt404.html', '', 'n-p-n, отечественный' FROM `component_types` WHERE `slug` = 'transistor_bipolar';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 414, `id`, 'КТ3102', 'kt3102', 'kt3102', 'n-p-n', 'rus', 'help/vt/vtb-rus/vtb-rus-npn/kt3102.html', '', 'n-p-n, отечественный' FROM `component_types` WHERE `slug` = 'transistor_bipolar';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 415, `id`, 'КТ315', 'kt315', 'kt315', 'n-p-n', 'rus', 'help/vt/vtb-rus/vtb-rus-npn/kt315.html', '', 'n-p-n, отечественный' FROM `component_types` WHERE `slug` = 'transistor_bipolar';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 416, `id`, 'КТ372', 'kt372', 'kt372', 'n-p-n', 'rus', 'help/vt/vtb-rus/vtb-rus-npn/kt372.html', '', 'n-p-n, отечественный' FROM `component_types` WHERE `slug` = 'transistor_bipolar';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 417, `id`, 'КТ503', 'kt503', 'kt503', 'n-p-n', 'rus', 'help/vt/vtb-rus/vtb-rus-npn/kt503.html', '', 'n-p-n, отечественный' FROM `component_types` WHERE `slug` = 'transistor_bipolar';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 418, `id`, 'КТ602', 'kt602', 'kt602', 'n-p-n', 'rus', 'help/vt/vtb-rus/vtb-rus-npn/kt602.html', '', 'n-p-n, отечественный' FROM `component_types` WHERE `slug` = 'transistor_bipolar';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 419, `id`, 'КТ603', 'kt603', 'kt603', 'n-p-n', 'rus', 'help/vt/vtb-rus/vtb-rus-npn/kt603.html', '', 'n-p-n, отечественный' FROM `component_types` WHERE `slug` = 'transistor_bipolar';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 420, `id`, 'КТ803', 'kt803', 'kt803', 'n-p-n', 'rus', 'help/vt/vtb-rus/vtb-rus-npn/kt803.html', '', 'n-p-n, отечественный' FROM `component_types` WHERE `slug` = 'transistor_bipolar';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 421, `id`, 'КТ805', 'kt805', 'kt805', 'n-p-n', 'rus', 'help/vt/vtb-rus/vtb-rus-npn/kt805.html', '', 'n-p-n, отечественный' FROM `component_types` WHERE `slug` = 'transistor_bipolar';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 422, `id`, 'КТ815', 'kt815', 'kt815', 'n-p-n', 'rus', 'help/vt/vtb-rus/vtb-rus-npn/kt815.html', '', 'n-p-n, отечественный' FROM `component_types` WHERE `slug` = 'transistor_bipolar';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 423, `id`, 'КТ817', 'kt817', 'kt817', 'n-p-n', 'rus', 'help/vt/vtb-rus/vtb-rus-npn/kt817.html', '', 'n-p-n, отечественный' FROM `component_types` WHERE `slug` = 'transistor_bipolar';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 424, `id`, 'КТ819', 'kt819', 'kt819', 'n-p-n', 'rus', 'help/vt/vtb-rus/vtb-rus-npn/kt819.html', '', 'n-p-n, отечественный' FROM `component_types` WHERE `slug` = 'transistor_bipolar';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 425, `id`, 'КТ828', 'kt828', 'kt828', 'n-p-n', 'rus', 'help/vt/vtb-rus/vtb-rus-npn/kt828.html', '', 'n-p-n, отечественный' FROM `component_types` WHERE `slug` = 'transistor_bipolar';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 426, `id`, 'КТ846', 'kt846', 'kt846', 'n-p-n', 'rus', 'help/vt/vtb-rus/vtb-rus-npn/kt846.html', '', 'n-p-n, отечественный' FROM `component_types` WHERE `slug` = 'transistor_bipolar';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 427, `id`, 'КТ940', 'kt940', 'kt940', 'n-p-n', 'rus', 'help/vt/vtb-rus/vtb-rus-npn/kt940.html', '', 'n-p-n, отечественный' FROM `component_types` WHERE `slug` = 'transistor_bipolar';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 428, `id`, 'КТ961', 'kt961', 'kt961', 'n-p-n', 'rus', 'help/vt/vtb-rus/vtb-rus-npn/kt961.html', '', 'n-p-n, отечественный' FROM `component_types` WHERE `slug` = 'transistor_bipolar';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 429, `id`, 'КТ972', 'kt972', 'kt972', 'n-p-n', 'rus', 'help/vt/vtb-rus/vtb-rus-npn/kt972.html', '', 'n-p-n, отечественный' FROM `component_types` WHERE `slug` = 'transistor_bipolar';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 430, `id`, 'ГТ402А', 'гt402a', 'gt402a', 'p-n-p', 'rus', 'help/vt/vtb-rus/vtb-rus-pnp/gt402.html', '', 'p-n-p, отечественный' FROM `component_types` WHERE `slug` = 'transistor_bipolar';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 431, `id`, 'ГТ402Б', 'гt402б', 'gt402b', 'p-n-p', 'rus', 'help/vt/vtb-rus/vtb-rus-pnp/gt402.html', '', 'p-n-p, отечественный' FROM `component_types` WHERE `slug` = 'transistor_bipolar';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 432, `id`, 'ГТ402В', 'гt402b', 'gt402v', 'p-n-p', 'rus', 'help/vt/vtb-rus/vtb-rus-pnp/gt402.html', '', 'p-n-p, отечественный' FROM `component_types` WHERE `slug` = 'transistor_bipolar';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 433, `id`, 'ГТ402Г', 'гt402г', 'gt402g', 'p-n-p', 'rus', 'help/vt/vtb-rus/vtb-rus-pnp/gt402.html', '', 'p-n-p, отечественный' FROM `component_types` WHERE `slug` = 'transistor_bipolar';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 434, `id`, 'ГТ402Е', 'гt402e', 'gt402e', 'p-n-p', 'rus', 'help/vt/vtb-rus/vtb-rus-pnp/gt402.html', '', 'p-n-p, отечественный' FROM `component_types` WHERE `slug` = 'transistor_bipolar';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 435, `id`, 'ГТ403', 'гt403', 'gt403', 'p-n-p', 'rus', 'help/vt/vtb-rus/vtb-rus-pnp/gt403.html', '', 'p-n-p, отечественный' FROM `component_types` WHERE `slug` = 'transistor_bipolar';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 436, `id`, 'КТ203', 'kt203', 'kt203', 'p-n-p', 'rus', 'help/vt/vtb-rus/vtb-rus-pnp/kt203.html', '', 'p-n-p, отечественный' FROM `component_types` WHERE `slug` = 'transistor_bipolar';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 437, `id`, 'КТ209', 'kt209', 'kt209', 'p-n-p', 'rus', 'help/vt/vtb-rus/vtb-rus-pnp/kt209.html', '', 'p-n-p, отечественный' FROM `component_types` WHERE `slug` = 'transistor_bipolar';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 438, `id`, 'КТ3107', 'kt3107', 'kt3107', 'p-n-p', 'rus', 'help/vt/vtb-rus/vtb-rus-pnp/kt3107.html', '', 'p-n-p, отечественный' FROM `component_types` WHERE `slug` = 'transistor_bipolar';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 439, `id`, 'КТ313А', 'kt313a', 'kt313a', 'p-n-p', 'rus', 'help/vt/vtb-rus/vtb-rus-pnp/kt313.html', '', 'p-n-p, отечественный' FROM `component_types` WHERE `slug` = 'transistor_bipolar';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 440, `id`, 'КТ313АМ', 'kt313am', 'kt313am', 'p-n-p', 'rus', 'help/vt/vtb-rus/vtb-rus-pnp/kt313.html', '', 'p-n-p, отечественный' FROM `component_types` WHERE `slug` = 'transistor_bipolar';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 441, `id`, 'КТ313Б', 'kt313б', 'kt313b', 'p-n-p', 'rus', 'help/vt/vtb-rus/vtb-rus-pnp/kt313.html', '', 'p-n-p, отечественный' FROM `component_types` WHERE `slug` = 'transistor_bipolar';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 442, `id`, 'КТ313БМ', 'kt313бm', 'kt313bm', 'p-n-p', 'rus', 'help/vt/vtb-rus/vtb-rus-pnp/kt313.html', '', 'p-n-p, отечественный' FROM `component_types` WHERE `slug` = 'transistor_bipolar';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 443, `id`, 'КТ326', 'kt326', 'kt326', 'p-n-p', 'rus', 'help/vt/vtb-rus/vtb-rus-pnp/kt326.html', '', 'p-n-p, отечественный' FROM `component_types` WHERE `slug` = 'transistor_bipolar';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 444, `id`, 'КТ361', 'kt361', 'kt361', 'p-n-p', 'rus', 'help/vt/vtb-rus/vtb-rus-pnp/kt361.html', '', 'p-n-p, отечественный' FROM `component_types` WHERE `slug` = 'transistor_bipolar';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 445, `id`, 'КТ502', 'kt502', 'kt502', 'p-n-p', 'rus', 'help/vt/vtb-rus/vtb-rus-pnp/kt502.html', '', 'p-n-p, отечественный' FROM `component_types` WHERE `slug` = 'transistor_bipolar';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 446, `id`, 'КТ626', 'kt626', 'kt626', 'p-n-p', 'rus', 'help/vt/vtb-rus/vtb-rus-pnp/kt626.html', '', 'p-n-p, отечественный' FROM `component_types` WHERE `slug` = 'transistor_bipolar';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 447, `id`, 'КТ814', 'kt814', 'kt814', 'p-n-p', 'rus', 'help/vt/vtb-rus/vtb-rus-pnp/kt814.html', '', 'p-n-p, отечественный' FROM `component_types` WHERE `slug` = 'transistor_bipolar';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 448, `id`, 'КТ816', 'kt816', 'kt816', 'p-n-p', 'rus', 'help/vt/vtb-rus/vtb-rus-pnp/kt816.html', '', 'p-n-p, отечественный' FROM `component_types` WHERE `slug` = 'transistor_bipolar';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 449, `id`, 'КТ818', 'kt818', 'kt818', 'p-n-p', 'rus', 'help/vt/vtb-rus/vtb-rus-pnp/kt818.html', '', 'p-n-p, отечественный' FROM `component_types` WHERE `slug` = 'transistor_bipolar';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 450, `id`, 'КТ835', 'kt835', 'kt835', 'p-n-p', 'rus', 'help/vt/vtb-rus/vtb-rus-pnp/kt835.html', '', 'p-n-p, отечественный' FROM `component_types` WHERE `slug` = 'transistor_bipolar';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 451, `id`, 'КТ837', 'kt837', 'kt837', 'p-n-p', 'rus', 'help/vt/vtb-rus/vtb-rus-pnp/kt837.html', '', 'p-n-p, отечественный' FROM `component_types` WHERE `slug` = 'transistor_bipolar';
INSERT INTO `components` (`id`, `type_id`, `name`, `name_norm`, `name_translit`, `subtype`, `origin`, `page_url`, `anchor`, `summary`) SELECT 452, `id`, 'П213', 'п213', 'p213', 'p-n-p', 'rus', 'help/vt/vtb-rus/vtb-rus-pnp/p213.html', '', 'p-n-p, отечественный' FROM `component_types` WHERE `slug` = 'transistor_bipolar';
INSERT INTO `component_values` (`component_id`, `attr_key`, `val_num_min`, `val_num_max`, `val_text`) VALUES
  (1, 'c_nom', 50, 50, ''),
  (2, 'u_nom', 63, 63, ''),
  (2, 'c_nom', 0, 18, ''),
  (4, 'u_nom', 160, 1000, ''),
  (4, 'c_nom', 1.0E-8, 1.0E-6, ''),
  (5, 'u_cc', 6.3, 6.3, ''),
  (5, 'i_cc_max', 0, 0.0045, ''),
  (5, 'logic_family', NULL, NULL, 'analog'),
  (6, 'logic_family', NULL, NULL, 'cmos'),
  (7, 'logic_family', NULL, NULL, 'ttl'),
  (8, 'u_cc', 5, 5, ''),
  (8, 'i_cc_max', 0.025, 0.025, ''),
  (8, 'logic_family', NULL, NULL, 'ttl'),
  (9, 'u_cc', 5, 5, ''),
  (9, 'i_cc_max', 0, 0.056, ''),
  (9, 't_pd', 0, 3.6E-8, ''),
  (9, 'logic_family', NULL, NULL, 'ttl'),
  (10, 'u_cc', 7, 7, ''),
  (10, 'logic_family', NULL, NULL, 'ttl'),
  (11, 'u_cc', 0, 6, ''),
  (11, 'i_cc_max', 0, 0.053, ''),
  (11, 't_pd', 0, 1.35E-7, ''),
  (11, 'logic_family', NULL, NULL, 'ttl'),
  (12, 'u_cc', 5, 5, ''),
  (12, 'i_cc_max', 0, 0.022, ''),
  (12, 't_pd', 0, 2.2E-8, ''),
  (12, 'logic_family', NULL, NULL, 'ttl'),
  (13, 'u_cc', 5, 5, ''),
  (13, 'i_cc_max', 0.016, 0.027, ''),
  (13, 'logic_family', NULL, NULL, 'ttl'),
  (14, 'u_cc', 5, 5, ''),
  (14, 'i_cc_max', 0.021, 0.033, ''),
  (14, 't_pd', 1.9E-8, 2.7E-8, ''),
  (14, 'logic_family', NULL, NULL, 'ttl'),
  (15, 'u_cc', 5, 5, ''),
  (15, 'i_cc_max', 0.012, 0.033, ''),
  (15, 't_pd', 1.5E-8, 2.2E-8, ''),
  (15, 'logic_family', NULL, NULL, 'ttl'),
  (16, 'u_cc', 5, 5, ''),
  (16, 'i_cc_max', 0, 0.06, ''),
  (16, 't_pd', 0, 2.8E-8, ''),
  (16, 'logic_family', NULL, NULL, 'ttl'),
  (17, 'u_cc', 5, 5, ''),
  (17, 'i_cc_max', 0, 0.03, ''),
  (17, 't_pd', 0, 4.0E-8, ''),
  (17, 'logic_family', NULL, NULL, 'ttl'),
  (18, 'u_cc', 3, 15, ''),
  (18, 'i_cc_max', 0, 0.1, ''),
  (18, 't_pd', 1.7E-6, 1.7E-6, ''),
  (18, 'logic_family', NULL, NULL, 'cmos'),
  (19, 'u_cc', 3, 3, ''),
  (19, 'i_cc_max', 2.0E-5, 2.0E-5, ''),
  (19, 't_pd', 3.5E-7, 3.5E-7, ''),
  (19, 'logic_family', NULL, NULL, 'cmos'),
  (20, 'u_cc', 3, 30, ''),
  (20, 't_pd', 8.0E-8, 8.0E-8, ''),
  (20, 'logic_family', NULL, NULL, 'cmos'),
  (21, 'u_cc', 3, 3, ''),
  (21, 'logic_family', NULL, NULL, 'cmos'),
  (22, 'logic_family', NULL, NULL, 'analog'),
  (23, 'logic_family', NULL, NULL, 'analog'),
  (24, 'logic_family', NULL, NULL, 'analog'),
  (25, 'r_nom', 1, 10000000, ''),
  (25, 'p_nom', 0.125, 2, ''),
  (26, 'p_nom', 3, 100, ''),
  (27, 'p_nom', 1, 1, ''),
  (27, 'r_nom', 0.1, 5000000000, ''),
  (28, 'r_nom', 100000, 1000000000, ''),
  (29, 'p_nom', 0.05, 0.25, ''),
  (29, 'r_nom', 4700000, 100000000, ''),
  (30, 'u_in_max', 11.5, 24, ''),
  (30, 'u_out', 9, 9, ''),
  (30, 'i_out_max', 0.35, 0.35, ''),
  (30, 'u_drop', 2, 2, ''),
  (31, 'u_stab', 6, 9.5, ''),
  (31, 'i_stab_max', 0.0115, 0.04, ''),
  (31, 'p_max', 0.1, 0.34, ''),
  (32, 'u_stab', 7, 10.5, ''),
  (32, 'i_stab_max', 0.0105, 0.036, ''),
  (32, 'p_max', 0.1, 0.34, ''),
  (33, 'u_stab', 8, 11.5, ''),
  (33, 'i_stab_max', 0.0095, 0.032, ''),
  (33, 'p_max', 0.1, 0.34, ''),
  (34, 'u_stab', 9, 13.5, ''),
  (34, 'i_stab_max', 0.0083, 0.029, ''),
  (34, 'p_max', 0.1, 0.34, ''),
  (35, 'u_stab', 10, 15.5, ''),
  (35, 'i_stab_max', 0.0072, 0.024, ''),
  (35, 'p_max', 0.1, 0.34, ''),
  (36, 'u_stab', 5, 5.6, ''),
  (37, 'u_stab', 6.1, 6.8, ''),
  (38, 'u_stab', 7.4, 8.2, ''),
  (39, 'u_stab', 9, 10, ''),
  (40, 'u_stab', 10.8, 12, ''),
  (41, 'u_stab', 13.3, 15, ''),
  (42, 'u_stab', 16.2, 18, ''),
  (43, 'i_stab_max', 0.011, 0.033, ''),
  (43, 'p_max', -60, 125, ''),
  (44, 'u_out', 1.2, 1.2, ''),
  (44, 'u_drop', 3.5, 3.5, '');
INSERT INTO `component_values` (`component_id`, `attr_key`, `val_num_min`, `val_num_max`, `val_text`) VALUES
  (45, 'u_out', 1.2, 1.2, ''),
  (45, 'u_drop', 3.5, 3.5, ''),
  (46, 'u_out', 4.75, 5.25, ''),
  (46, 'i_out_max', 2, 2, ''),
  (46, 'u_in_max', 15, 15, ''),
  (47, 'u_stab', -0.11, 7.48, ''),
  (47, 'i_stab_max', 45, 81, ''),
  (48, 'u_in_max', -35, -7, ''),
  (48, 'u_out', -5, -5, ''),
  (48, 'i_out_max', 1.5, 1.5, ''),
  (48, 'u_drop', 1.4, 1.4, ''),
  (49, 'u_in_max', 40, 40, ''),
  (49, 'u_out', 1, 2, ''),
  (49, 'i_out_max', 1.5, 1.5, ''),
  (50, 'u_in_max', 40, 40, ''),
  (50, 'u_out', 1.25, 30, ''),
  (50, 'i_out_max', 5, 5, ''),
  (51, 'u_out', 5.2, 5.25, ''),
  (52, 'u_stab', 0.63, 96, ''),
  (52, 'i_stab_max', 0.0017, 0.1, ''),
  (52, 'p_max', 0.02, 0.34, ''),
  (53, 'u_out', 2.495, 36, ''),
  (54, 'u_max', 0.2, 250, ''),
  (54, 'i_max', 70, 300, ''),
  (54, 'r_contact', 0.05, 0.05, ''),
  (57, 'i_max', 0.001, 1.5, ''),
  (57, 'u_max', 0.1, 250, ''),
  (57, 'r_contact', 0, 0.025, ''),
  (61, 'u_drm', 600, 600, ''),
  (61, 'i_rms', 1.7, 4, ''),
  (61, 'i_gate', 0, 0.035, ''),
  (61, 'kind', NULL, NULL, 'simistor'),
  (62, 'u_drm', 600, 600, ''),
  (62, 'i_rms', 1.7, 4, ''),
  (62, 'i_gate', 0, 0.005, ''),
  (62, 'kind', NULL, NULL, 'simistor'),
  (63, 'u_drm', 600, 600, ''),
  (63, 'i_rms', 1.7, 4, ''),
  (63, 'i_gate', 0, 0.01, ''),
  (63, 'kind', NULL, NULL, 'simistor'),
  (64, 'u_drm', 130, 500, ''),
  (64, 'i_rms', 1.75, 130, ''),
  (64, 'kind', NULL, NULL, 'trinistor'),
  (65, 'kind', NULL, NULL, 'dinistor'),
  (66, 'u_drm', 50, 150, ''),
  (66, 'i_rms', 0.075, 1, ''),
  (66, 'kind', NULL, NULL, 'trinistor'),
  (67, 'u_drm', 25, 300, ''),
  (67, 'i_rms', 2, 30, ''),
  (67, 'kind', NULL, NULL, 'trinistor'),
  (68, 'u_drm', 25, 400, ''),
  (68, 'i_rms', 10, 30, ''),
  (68, 'kind', NULL, NULL, 'trinistor'),
  (69, 'i_rms', 2, 2, ''),
  (69, 'u_drm', 5, 150, ''),
  (69, 'kind', NULL, NULL, 'simistor'),
  (70, 'u_drm', 100, 1600, ''),
  (70, 'i_rms', 15, 25, ''),
  (70, 'i_gate', 0.04, 0.04, ''),
  (70, 'kind', NULL, NULL, 'trinistor'),
  (71, 'u_drm', 5, 1000, ''),
  (71, 'i_rms', 0, 2000, ''),
  (71, 'kind', NULL, NULL, 'trinistor'),
  (72, 'p_nom', 8.8, 8.8, ''),
  (72, 'u_sec', 5, 6.3, ''),
  (72, 'i_sec', 0.6, 0.8, ''),
  (73, 'p_nom', 77, 77, ''),
  (73, 'u_sec', 5, 6.3, ''),
  (73, 'i_sec', 6, 6, ''),
  (74, 'p_nom', 75, 75, ''),
  (74, 'u_sec', 5, 6.3, ''),
  (74, 'i_sec', 5.95, 5.95, ''),
  (75, 'p_nom', 98, 98, ''),
  (75, 'u_sec', 5, 6.3, ''),
  (75, 'i_sec', 7.8, 7.8, ''),
  (76, 'p_nom', 110, 110, ''),
  (76, 'u_sec', 5, 6.3, ''),
  (76, 'i_sec', 8.7, 8.7, ''),
  (77, 'p_nom', 8.7, 8.7, ''),
  (77, 'u_sec', 5, 6.3, ''),
  (77, 'i_sec', 0.37, 0.51, ''),
  (78, 'p_nom', 13.3, 13.3, ''),
  (78, 'u_sec', 5, 6.3, ''),
  (78, 'i_sec', 0.71, 0.71, ''),
  (79, 'p_nom', 14.5, 14.5, ''),
  (79, 'u_sec', 5, 6.3, ''),
  (79, 'i_sec', 0.78, 0.78, ''),
  (80, 'p_nom', 20, 20, ''),
  (80, 'u_sec', 5, 6.3, ''),
  (80, 'i_sec', 0.92, 1.4, ''),
  (81, 'p_nom', 21, 21, ''),
  (81, 'u_sec', 5, 6.3, ''),
  (81, 'i_sec', 0.8, 1.28, ''),
  (82, 'p_nom', 20, 20, ''),
  (82, 'u_sec', 5, 6.3, ''),
  (82, 'i_sec', 0.92, 1.13, ''),
  (83, 'p_nom', 21, 21, ''),
  (83, 'u_sec', 5, 6.3, ''),
  (83, 'i_sec', 0.8, 1.28, ''),
  (84, 'p_nom', 20, 20, '');
INSERT INTO `component_values` (`component_id`, `attr_key`, `val_num_min`, `val_num_max`, `val_text`) VALUES
  (84, 'u_sec', 5, 6.3, ''),
  (84, 'i_sec', 0.8, 1.2, ''),
  (85, 'p_nom', 21, 21, ''),
  (85, 'u_sec', 5, 6.3, ''),
  (85, 'i_sec', 0.8, 1.28, ''),
  (86, 'p_nom', 30, 30, ''),
  (86, 'u_sec', 5, 6.3, ''),
  (86, 'i_sec', 0.8, 2, ''),
  (87, 'p_nom', 33, 33, ''),
  (87, 'u_sec', 5, 6.3, ''),
  (87, 'i_sec', 1, 2.3, ''),
  (88, 'p_nom', 30, 30, ''),
  (88, 'u_sec', 5, 6.3, ''),
  (88, 'i_sec', 0.8, 3.3, ''),
  (89, 'p_nom', 33, 33, ''),
  (89, 'u_sec', 5, 6.3, ''),
  (89, 'i_sec', 1, 2.3, ''),
  (90, 'p_nom', 30, 30, ''),
  (90, 'u_sec', 5, 6.3, ''),
  (90, 'i_sec', 0.8, 2.4, ''),
  (91, 'p_nom', 33, 33, ''),
  (91, 'u_sec', 5, 6.3, ''),
  (91, 'i_sec', 1, 2.3, ''),
  (92, 'p_nom', 13.3, 13.3, ''),
  (92, 'u_sec', 5, 6.3, ''),
  (92, 'i_sec', 0.1, 2, ''),
  (93, 'p_nom', 14.5, 14.5, ''),
  (93, 'u_sec', 5, 6.3, ''),
  (93, 'i_sec', 1.14, 1.14, ''),
  (94, 'p_nom', 41, 41, ''),
  (94, 'u_sec', 5, 6.3, ''),
  (94, 'i_sec', 0.9, 2.8, ''),
  (95, 'p_nom', 41, 41, ''),
  (95, 'u_sec', 5, 6.3, ''),
  (95, 'i_sec', 0.9, 4.5, ''),
  (96, 'p_nom', 41.5, 41.5, ''),
  (96, 'u_sec', 5, 6.3, ''),
  (96, 'i_sec', 1.4, 3.8, ''),
  (97, 'p_nom', 58, 58, ''),
  (97, 'u_sec', 5, 6.3, ''),
  (97, 'i_sec', 1.4, 3.9, ''),
  (98, 'p_nom', 60, 60, ''),
  (98, 'u_sec', 5, 6.3, ''),
  (98, 'i_sec', 1.55, 4, ''),
  (99, 'p_nom', 58, 58, ''),
  (99, 'u_sec', 5, 6.3, ''),
  (99, 'i_sec', 1.4, 6.3, ''),
  (100, 'p_nom', 60, 60, ''),
  (100, 'u_sec', 5, 6.3, ''),
  (100, 'i_sec', 1.6, 6.3, ''),
  (101, 'p_nom', 58, 58, ''),
  (101, 'u_sec', 5, 6.3, ''),
  (101, 'i_sec', 1.8, 5.6, ''),
  (102, 'p_nom', 60, 60, ''),
  (102, 'u_sec', 5, 6.3, ''),
  (102, 'i_sec', 2, 5.6, ''),
  (103, 'p_nom', 58, 58, ''),
  (103, 'u_sec', 5, 6.3, ''),
  (103, 'i_sec', 1.6, 7.8, ''),
  (104, 'p_nom', 60, 60, ''),
  (104, 'u_sec', 5, 6.3, ''),
  (104, 'i_sec', 1.8, 7.94, ''),
  (105, 'p_nom', 77, 77, ''),
  (105, 'u_sec', 5, 6.3, ''),
  (105, 'i_sec', 0.73, 7.8, ''),
  (106, 'p_nom', 75, 75, ''),
  (106, 'u_sec', 5, 6.3, ''),
  (106, 'i_sec', 1.04, 7.25, ''),
  (107, 'p_nom', 77, 77, ''),
  (107, 'u_sec', 5, 6.3, ''),
  (107, 'i_sec', 1.8, 5.7, ''),
  (108, 'p_nom', 75, 75, ''),
  (108, 'u_sec', 5, 6.3, ''),
  (108, 'i_sec', 1.94, 5.43, ''),
  (109, 'p_nom', 98, 98, ''),
  (109, 'u_sec', 5, 6.3, ''),
  (109, 'i_sec', 2.2, 9.1, ''),
  (110, 'p_nom', 13.3, 13.3, ''),
  (110, 'u_sec', 5, 6.3, ''),
  (110, 'i_sec', 0.25, 1.8, ''),
  (111, 'p_nom', 14.5, 14.5, ''),
  (111, 'u_sec', 5, 6.3, ''),
  (111, 'i_sec', 0.48, 1.86, ''),
  (112, 'p_nom', 13.3, 13.3, ''),
  (112, 'u_sec', 5, 6.3, ''),
  (112, 'i_sec', 0.55, 0.55, ''),
  (113, 'p_nom', 14, 14, ''),
  (113, 'u_sec', 5, 6.3, ''),
  (113, 'i_sec', 0.58, 0.58, ''),
  (114, 'p_nom', 20, 20, ''),
  (114, 'u_sec', 5, 6.3, ''),
  (114, 'i_sec', 0.13, 2.8, ''),
  (115, 'p_nom', 21, 21, ''),
  (115, 'u_sec', 5, 6.3, ''),
  (115, 'i_sec', 0.22, 2.7, ''),
  (116, 'p_nom', 20, 20, ''),
  (116, 'u_sec', 5, 6.3, ''),
  (116, 'i_sec', 0.65, 1, ''),
  (117, 'p_nom', 21, 21, ''),
  (117, 'u_sec', 5, 6.3, '');
INSERT INTO `component_values` (`component_id`, `attr_key`, `val_num_min`, `val_num_max`, `val_text`) VALUES
  (117, 'i_sec', 0.68, 1, ''),
  (118, 'p_nom', 20, 20, ''),
  (118, 'u_sec', 5, 6.3, ''),
  (118, 'i_sec', 0.2, 1, ''),
  (119, 'p_nom', 21, 21, ''),
  (119, 'u_sec', 5, 6.3, ''),
  (119, 'i_sec', 0.35, 1, ''),
  (120, 'p_nom', 30, 30, ''),
  (120, 'u_sec', 5, 6.3, ''),
  (120, 'i_sec', 0.8, 2.4, ''),
  (121, 'p_nom', 33, 33, ''),
  (121, 'u_sec', 5, 6.3, ''),
  (121, 'i_sec', 0.92, 2.5, ''),
  (122, 'p_nom', 30, 30, ''),
  (122, 'u_sec', 5, 6.3, ''),
  (122, 'i_sec', 0.8, 2, ''),
  (123, 'p_nom', 33, 33, ''),
  (123, 'u_sec', 5, 6.3, ''),
  (123, 'i_sec', 1.05, 2.1, ''),
  (124, 'p_nom', 30, 30, ''),
  (124, 'u_sec', 5, 6.3, ''),
  (124, 'i_sec', 1.2, 1.2, ''),
  (125, 'p_nom', 33, 33, ''),
  (125, 'u_sec', 5, 6.3, ''),
  (125, 'i_sec', 1.3, 1.3, ''),
  (126, 'p_nom', 41, 41, ''),
  (126, 'u_sec', 5, 6.3, ''),
  (126, 'i_sec', 0.8, 4, ''),
  (127, 'p_nom', 41, 41, ''),
  (127, 'u_sec', 5, 6.3, ''),
  (127, 'i_sec', 0.85, 2.8, ''),
  (128, 'p_nom', 41, 41, ''),
  (128, 'u_sec', 5, 6.3, ''),
  (128, 'i_sec', 0.8, 2.4, ''),
  (129, 'p_nom', 20, 20, ''),
  (129, 'u_sec', 5, 6.3, ''),
  (129, 'i_sec', 1.65, 1.65, ''),
  (130, 'p_nom', 21, 21, ''),
  (130, 'u_sec', 5, 6.3, ''),
  (130, 'i_sec', 1.5, 1.85, ''),
  (131, 'p_nom', 41, 41, ''),
  (131, 'u_sec', 5, 6.3, ''),
  (131, 'i_sec', 1.2, 2.8, ''),
  (132, 'p_nom', 58, 58, ''),
  (132, 'u_sec', 5, 6.3, ''),
  (132, 'i_sec', 0.6, 4.4, ''),
  (133, 'p_nom', 60, 60, ''),
  (133, 'u_sec', 5, 6.3, ''),
  (133, 'i_sec', 1.2, 4.2, ''),
  (134, 'p_nom', 58, 58, ''),
  (134, 'u_sec', 5, 6.3, ''),
  (134, 'i_sec', 1.4, 2.6, ''),
  (135, 'p_nom', 60, 60, ''),
  (135, 'u_sec', 5, 6.3, ''),
  (135, 'i_sec', 1.45, 2.7, ''),
  (136, 'p_nom', 58, 58, ''),
  (136, 'u_sec', 5, 6.3, ''),
  (136, 'i_sec', 1.5, 4.7, ''),
  (137, 'p_nom', 60, 60, ''),
  (137, 'u_sec', 5, 6.3, ''),
  (137, 'i_sec', 1.58, 4.8, ''),
  (138, 'p_nom', 58, 58, ''),
  (138, 'u_sec', 5, 6.3, ''),
  (138, 'i_sec', 0.86, 3, ''),
  (139, 'p_nom', 60, 60, ''),
  (139, 'u_sec', 5, 6.3, ''),
  (139, 'i_sec', 1, 3, ''),
  (140, 'p_nom', 58, 58, ''),
  (140, 'u_sec', 5, 6.3, ''),
  (140, 'i_sec', 0.95, 2.64, ''),
  (141, 'p_nom', 60, 60, ''),
  (141, 'u_sec', 5, 6.3, ''),
  (141, 'i_sec', 1, 2.75, ''),
  (142, 'p_nom', 58, 58, ''),
  (142, 'u_sec', 5, 6.3, ''),
  (142, 'i_sec', 2.3, 2.3, ''),
  (143, 'p_nom', 60, 60, ''),
  (143, 'u_sec', 5, 6.3, ''),
  (143, 'i_sec', 2.38, 2.38, ''),
  (144, 'p_nom', 58, 58, ''),
  (144, 'u_sec', 5, 6.3, ''),
  (144, 'i_sec', 0.92, 3.5, ''),
  (145, 'p_nom', 60, 60, ''),
  (145, 'u_sec', 5, 6.3, ''),
  (145, 'i_sec', 1, 3.5, ''),
  (146, 'p_nom', 58, 58, ''),
  (146, 'u_sec', 5, 6.3, ''),
  (146, 'i_sec', 1, 4.8, ''),
  (147, 'p_nom', 60, 60, ''),
  (147, 'u_sec', 5, 6.3, ''),
  (147, 'i_sec', 1.15, 4.8, ''),
  (148, 'p_nom', 77, 77, ''),
  (148, 'u_sec', 5, 6.3, ''),
  (148, 'i_sec', 1.43, 4.9, ''),
  (149, 'p_nom', 75, 75, ''),
  (149, 'u_sec', 5, 6.3, ''),
  (149, 'i_sec', 2.3, 4.4, ''),
  (150, 'p_nom', 30, 30, ''),
  (150, 'u_sec', 5, 6.3, ''),
  (150, 'i_sec', 0.48, 4.3, '');
INSERT INTO `component_values` (`component_id`, `attr_key`, `val_num_min`, `val_num_max`, `val_text`) VALUES
  (151, 'p_nom', 33, 33, ''),
  (151, 'u_sec', 5, 6.3, ''),
  (151, 'i_sec', 1, 2.3, ''),
  (152, 'p_nom', 77, 77, ''),
  (152, 'u_sec', 5, 6.3, ''),
  (152, 'i_sec', 1.6, 5.6, ''),
  (153, 'p_nom', 75, 75, ''),
  (153, 'u_sec', 5, 6.3, ''),
  (153, 'i_sec', 1.8, 5.1, ''),
  (154, 'p_nom', 77, 77, ''),
  (154, 'u_sec', 5, 6.3, ''),
  (154, 'i_sec', 1.5, 4.7, ''),
  (155, 'p_nom', 75, 75, ''),
  (155, 'u_sec', 5, 6.3, ''),
  (155, 'i_sec', 1.55, 4.4, ''),
  (156, 'p_nom', 77, 77, ''),
  (156, 'u_sec', 5, 6.3, ''),
  (156, 'i_sec', 0.45, 5.9, ''),
  (157, 'p_nom', 75, 75, ''),
  (157, 'u_sec', 5, 6.3, ''),
  (157, 'i_sec', 0.6, 5.3, ''),
  (158, 'p_nom', 98, 98, ''),
  (158, 'u_sec', 5, 6.3, ''),
  (158, 'i_sec', 0.82, 5.7, ''),
  (159, 'p_nom', 98, 98, ''),
  (159, 'u_sec', 5, 6.3, ''),
  (159, 'i_sec', 2.2, 4.45, ''),
  (160, 'p_nom', 110, 110, ''),
  (160, 'u_sec', 5, 6.3, ''),
  (160, 'i_sec', 2.5, 5, ''),
  (161, 'p_nom', 98, 98, ''),
  (161, 'u_sec', 5, 6.3, ''),
  (161, 'i_sec', 0.76, 7, ''),
  (162, 'p_nom', 110, 110, ''),
  (162, 'u_sec', 5, 6.3, ''),
  (162, 'i_sec', 0.75, 8, ''),
  (163, 'p_nom', 98, 98, ''),
  (163, 'u_sec', 5, 6.3, ''),
  (163, 'i_sec', 3.4, 5.4, ''),
  (164, 'p_nom', 110, 110, ''),
  (164, 'u_sec', 5, 6.3, ''),
  (164, 'i_sec', 3.89, 5.8, ''),
  (165, 'p_nom', 98, 98, ''),
  (165, 'u_sec', 5, 6.3, ''),
  (165, 'i_sec', 1.64, 5.5, ''),
  (166, 'p_nom', 110, 110, ''),
  (166, 'u_sec', 5, 6.3, ''),
  (166, 'i_sec', 2, 5.8, ''),
  (167, 'p_nom', 122, 122, ''),
  (167, 'u_sec', 5, 6.3, ''),
  (167, 'i_sec', 2.7, 5.5, ''),
  (168, 'p_nom', 122, 122, ''),
  (168, 'u_sec', 5, 6.3, ''),
  (168, 'i_sec', 1.8, 6.6, ''),
  (169, 'p_nom', 41, 41, ''),
  (169, 'u_sec', 5, 6.3, ''),
  (169, 'i_sec', 0.43, 6, ''),
  (170, 'p_nom', 152, 152, ''),
  (170, 'u_sec', 5, 6.3, ''),
  (170, 'i_sec', 5.9, 6.1, ''),
  (171, 'p_nom', 190, 190, ''),
  (171, 'u_sec', 5, 6.3, ''),
  (171, 'i_sec', 6.1, 8, ''),
  (172, 'p_nom', 42, 42, ''),
  (172, 'u_sec', 5, 6.3, ''),
  (172, 'i_sec', 3.3, 3.3, ''),
  (173, 'p_nom', 58, 58, ''),
  (173, 'u_sec', 5, 6.3, ''),
  (173, 'i_sec', 4.6, 4.6, ''),
  (174, 'p_nom', 60, 60, ''),
  (174, 'u_sec', 5, 6.3, ''),
  (174, 'i_sec', 0.52, 9, ''),
  (175, 'p_nom', 58, 58, ''),
  (175, 'u_sec', 5, 6.3, ''),
  (175, 'i_sec', 0.5, 8.6, ''),
  (176, 'p_nom', 60, 60, ''),
  (176, 'u_sec', 5, 6.3, ''),
  (176, 'i_sec', 0.52, 9, ''),
  (177, 'u_sec', 22, 220, ''),
  (178, 'u_sec', 13.6, 220, ''),
  (179, 'u_sec', 13.6, 220, ''),
  (180, 'u_ac_max', 11, 275, ''),
  (180, 'u_var', 18, 430, ''),
  (180, 'energy_max', 0.4, 190, ''),
  (181, 'u_ac_max', 6, 275, ''),
  (181, 'u_var', 10, 430, ''),
  (181, 'energy_max', 0.18, 138, ''),
  (182, 'u_rev_max', 50, 60, ''),
  (182, 'i_fwd_max', 1, 1, ''),
  (182, 'u_fwd_max', 1.1, 1.1, ''),
  (182, 'origin', NULL, NULL, 'foreign'),
  (183, 'u_rev_max', 1000, 1000, ''),
  (183, 'i_fwd_max', 1, 1, ''),
  (183, 'u_fwd_max', 1.1, 1.1, ''),
  (183, 'origin', NULL, NULL, 'foreign'),
  (184, 'u_rev_max', 20, 20, ''),
  (184, 'u_fwd_max', 0.45, 0.45, ''),
  (184, 'i_fwd_max', 1, 1, ''),
  (184, 'origin', NULL, NULL, 'foreign'),
  (185, 'u_rev_max', 30, 30, '');
INSERT INTO `component_values` (`component_id`, `attr_key`, `val_num_min`, `val_num_max`, `val_text`) VALUES
  (185, 'u_fwd_max', 0.55, 0.55, ''),
  (185, 'i_fwd_max', 1, 1, ''),
  (185, 'origin', NULL, NULL, 'foreign'),
  (186, 'u_rev_max', 40, 40, ''),
  (186, 'u_fwd_max', 0.6, 0.6, ''),
  (186, 'i_fwd_max', 1, 1, ''),
  (186, 'origin', NULL, NULL, 'foreign'),
  (187, 'color', NULL, NULL, 'красный'),
  (187, 'luminous_intensity', 0.15, 0.15, ''),
  (187, 'u_fwd', 2, 2, ''),
  (187, 'i_fwd_max', 0.01, 0.02, ''),
  (188, 'color', NULL, NULL, 'красный'),
  (188, 'luminous_intensity', 0.9, 0.9, ''),
  (188, 'u_fwd', 2, 2, ''),
  (188, 'i_fwd_max', 0.01, 0.02, ''),
  (189, 'color', NULL, NULL, 'зеленый'),
  (189, 'luminous_intensity', 0.4, 0.4, ''),
  (189, 'u_fwd', 2.8, 2.8, ''),
  (189, 'i_fwd_max', 0.02, 0.022, ''),
  (190, 'color', NULL, NULL, 'зеленый'),
  (190, 'luminous_intensity', 1.5, 1.5, ''),
  (190, 'u_fwd', 2.8, 2.8, ''),
  (190, 'i_fwd_max', 0.02, 0.022, ''),
  (191, 'color', NULL, NULL, 'желтый'),
  (191, 'luminous_intensity', 0.4, 0.4, ''),
  (191, 'u_fwd', 2.5, 2.5, ''),
  (191, 'i_fwd_max', 0.01, 0.02, ''),
  (192, 'color', NULL, NULL, 'желтый'),
  (192, 'luminous_intensity', 1.5, 1.5, ''),
  (192, 'u_fwd', 2.5, 2.5, ''),
  (192, 'i_fwd_max', 0.01, 0.02, ''),
  (193, 'color', NULL, NULL, 'желтый'),
  (193, 'luminous_intensity', 6, 6, ''),
  (193, 'u_fwd', 2.5, 2.5, ''),
  (193, 'i_fwd_max', 0.01, 0.02, ''),
  (194, 'color', NULL, NULL, 'красный'),
  (194, 'luminous_intensity', 2, 2, ''),
  (194, 'u_fwd', 2, 2, ''),
  (194, 'i_fwd_max', 0.01, 0.02, ''),
  (195, 'color', NULL, NULL, 'красный'),
  (195, 'luminous_intensity', 6, 6, ''),
  (195, 'u_fwd', 2, 2, ''),
  (195, 'i_fwd_max', 0.01, 0.02, ''),
  (196, 'color', NULL, NULL, 'зеленый'),
  (196, 'luminous_intensity', 6, 6, ''),
  (196, 'u_fwd', 2.8, 2.8, ''),
  (196, 'i_fwd_max', 0.02, 0.022, ''),
  (197, 'color', NULL, NULL, 'зеленый'),
  (197, 'luminous_intensity', 16, 16, ''),
  (197, 'u_fwd', 2.8, 2.8, ''),
  (197, 'i_fwd_max', 0.02, 0.022, ''),
  (198, 'color', NULL, NULL, 'красный'),
  (198, 'luminous_intensity', 6, 6, ''),
  (198, 'u_fwd', 2, 2, ''),
  (198, 'i_fwd_max', 0.02, 0.02, ''),
  (199, 'color', NULL, NULL, 'красный'),
  (199, 'luminous_intensity', 20, 20, ''),
  (199, 'u_fwd', 2, 2, ''),
  (199, 'i_fwd_max', 0.02, 0.02, ''),
  (200, 'color', NULL, NULL, 'зеленый'),
  (200, 'luminous_intensity', 10, 10, ''),
  (200, 'u_fwd', 2.8, 2.8, ''),
  (200, 'i_fwd_max', 0.02, 0.02, ''),
  (201, 'color', NULL, NULL, 'желтый'),
  (201, 'luminous_intensity', 4, 4, ''),
  (201, 'u_fwd', 2.8, 2.8, ''),
  (201, 'i_fwd_max', 0.02, 0.02, ''),
  (202, 'color', NULL, NULL, 'желтый'),
  (202, 'luminous_intensity', 10, 10, ''),
  (202, 'u_fwd', 2.8, 2.8, ''),
  (202, 'i_fwd_max', 0.02, 0.02, ''),
  (203, 'color', NULL, NULL, 'желтый'),
  (203, 'luminous_intensity', 15, 15, ''),
  (203, 'u_fwd', 2.8, 2.8, ''),
  (203, 'i_fwd_max', 0.02, 0.02, ''),
  (204, 'color', NULL, NULL, 'зеленый'),
  (204, 'luminous_intensity', 20, 20, ''),
  (204, 'u_fwd', 2.8, 2.8, ''),
  (204, 'i_fwd_max', 0.02, 0.02, ''),
  (205, 'color', NULL, NULL, 'красный'),
  (205, 'luminous_intensity', 40, 40, ''),
  (205, 'u_fwd', 2, 2, ''),
  (205, 'i_fwd_max', 0.02, 0.02, ''),
  (206, 'color', NULL, NULL, 'зеленый'),
  (206, 'luminous_intensity', 50, 50, ''),
  (206, 'u_fwd', 2.8, 2.8, ''),
  (206, 'i_fwd_max', 0.02, 0.02, ''),
  (207, 'u_fwd_max', 1, 7, ''),
  (207, 'u_rev_max', 10, 150, ''),
  (207, 'origin', NULL, NULL, 'rus'),
  (208, 'u_fwd_max', 1, 1, ''),
  (208, 'i_fwd_max', 0.5, 0.5, ''),
  (208, 'origin', NULL, NULL, 'rus'),
  (209, 'u_rev_max', 200, 400, ''),
  (209, 'i_fwd_max', 0.3, 0.3, ''),
  (209, 'u_fwd_max', 1, 1, ''),
  (209, 'origin', NULL, NULL, 'rus'),
  (210, 'u_rev_max', 100, 400, ''),
  (210, 'u_fwd_max', 1, 1, ''),
  (210, 'origin', NULL, NULL, 'rus');
INSERT INTO `component_values` (`component_id`, `attr_key`, `val_num_min`, `val_num_max`, `val_text`) VALUES
  (211, 'u_rev_max', 1, 600, ''),
  (211, 'i_fwd_max', 5, 10, ''),
  (211, 'origin', NULL, NULL, 'rus'),
  (212, 'u_fwd_max', 1, 3, ''),
  (212, 'u_rev_max', 100, 600, ''),
  (212, 'i_fwd_max', -60, 130, ''),
  (212, 'origin', NULL, NULL, 'rus'),
  (213, 'u_fwd_max', 1, 1, ''),
  (213, 'u_rev_max', 10, 100, ''),
  (213, 'i_fwd_max', -60, 70, ''),
  (213, 'origin', NULL, NULL, 'rus'),
  (214, 'u_rev_max', 1000, 1000, ''),
  (214, 'i_fwd_max', 70, 70, ''),
  (214, 'origin', NULL, NULL, 'rus'),
  (215, 'u_rev_max', 600, 600, ''),
  (215, 'i_fwd_max', 25, 25, ''),
  (215, 'origin', NULL, NULL, 'rus'),
  (216, 'u_rev_max', 200, 600, ''),
  (216, 'u_fwd_max', 4, 4, ''),
  (216, 'origin', NULL, NULL, 'rus'),
  (217, 'u_rev_max', 200, 600, ''),
  (217, 'u_fwd_max', 4, 4, ''),
  (217, 'origin', NULL, NULL, 'rus'),
  (218, 'u_fwd_max', 1, 1, ''),
  (218, 'u_rev_max', -60, 1000, ''),
  (218, 'origin', NULL, NULL, 'rus'),
  (219, 'u_fwd_max', 1, 1, ''),
  (219, 'u_rev_max', -60, 600, ''),
  (219, 'origin', NULL, NULL, 'rus'),
  (220, 'u_fwd_max', 1, 1.2, ''),
  (220, 'u_rev_max', 100, 300, ''),
  (220, 'origin', NULL, NULL, 'rus'),
  (221, 'u_rev_max', 100, 800, ''),
  (221, 'u_fwd_max', 1.4, 1.4, ''),
  (221, 'origin', NULL, NULL, 'rus'),
  (222, 'u_rev_max', 4, 80, ''),
  (222, 'u_fwd_max', 1, 1, ''),
  (222, 'origin', NULL, NULL, 'rus'),
  (223, 'u_fwd_max', 1.1, 1.5, ''),
  (223, 'u_rev_max', 2, 100, ''),
  (223, 'origin', NULL, NULL, 'rus'),
  (224, 'color', NULL, NULL, 'желтый'),
  (224, 'luminous_intensity', 0.01, 0.01, ''),
  (224, 'u_fwd', 5, 5, ''),
  (224, 'i_fwd_max', 0.01, 0.01, ''),
  (225, 'color', NULL, NULL, 'желтый'),
  (225, 'luminous_intensity', 0.015, 0.015, ''),
  (225, 'u_fwd', 5, 5, ''),
  (225, 'i_fwd_max', 0.02, 0.02, ''),
  (226, 'color', NULL, NULL, 'красный'),
  (226, 'luminous_intensity', 0.02, 0.02, ''),
  (226, 'u_fwd', 3, 3, ''),
  (226, 'i_fwd_max', 0.02, 0.02, ''),
  (227, 'color', NULL, NULL, 'красный'),
  (227, 'luminous_intensity', 0.1, 0.1, ''),
  (227, 'u_fwd', 3, 3, ''),
  (227, 'i_fwd_max', 0.02, 0.02, ''),
  (228, 'color', NULL, NULL, 'зеленый'),
  (228, 'luminous_intensity', 0.25, 0.25, ''),
  (228, 'u_fwd', 2.8, 2.8, ''),
  (228, 'i_fwd_max', 0.022, 0.022, ''),
  (229, 'color', NULL, NULL, 'красный'),
  (229, 'luminous_intensity', 0.06, 0.06, ''),
  (229, 'u_fwd', 3, 3, ''),
  (229, 'i_fwd_max', 0.02, 0.02, ''),
  (230, 'color', NULL, NULL, 'красный'),
  (230, 'luminous_intensity', 0.2, 0.2, ''),
  (230, 'u_fwd', 3, 3, ''),
  (230, 'i_fwd_max', 0.02, 0.02, ''),
  (231, 'color', NULL, NULL, 'зеленый'),
  (231, 'luminous_intensity', 0.3, 0.3, ''),
  (231, 'u_fwd', 1.7, 1.7, ''),
  (231, 'i_fwd_max', 0.02, 0.02, ''),
  (232, 'color', NULL, NULL, 'зеленый'),
  (232, 'luminous_intensity', 0.6, 0.6, ''),
  (232, 'u_fwd', 1.7, 1.7, ''),
  (232, 'i_fwd_max', 0.02, 0.02, ''),
  (233, 'luminous_intensity', 0.25, 0.25, ''),
  (233, 'u_fwd', 3, 3, ''),
  (233, 'i_fwd_max', 0.02, 0.02, ''),
  (234, 'color', NULL, NULL, 'красный'),
  (234, 'luminous_intensity', 0.04, 0.04, ''),
  (234, 'u_fwd', 2.8, 2.8, ''),
  (234, 'i_fwd_max', 0.01, 0.01, ''),
  (235, 'color', NULL, NULL, 'красный'),
  (235, 'luminous_intensity', 0.04, 0.04, ''),
  (235, 'i_fwd_max', 0.02, 0.02, ''),
  (236, 'color', NULL, NULL, 'красный'),
  (236, 'luminous_intensity', 0.1, 0.1, ''),
  (236, 'u_fwd', 2.8, 2.8, ''),
  (236, 'i_fwd_max', 0.02, 0.02, ''),
  (237, 'color', NULL, NULL, 'красный'),
  (237, 'luminous_intensity', 0.1, 0.1, ''),
  (237, 'i_fwd_max', 0.02, 0.02, ''),
  (238, 'color', NULL, NULL, 'зеленый'),
  (238, 'luminous_intensity', 0.2, 0.2, ''),
  (238, 'u_fwd', 2.8, 2.8, ''),
  (238, 'i_fwd_max', 0.022, 0.022, ''),
  (239, 'color', NULL, NULL, 'зеленый'),
  (239, 'luminous_intensity', 0.2, 0.2, '');
INSERT INTO `component_values` (`component_id`, `attr_key`, `val_num_min`, `val_num_max`, `val_text`) VALUES
  (239, 'i_fwd_max', 0.022, 0.022, ''),
  (240, 'color', NULL, NULL, 'красный'),
  (240, 'luminous_intensity', 0.25, 0.25, ''),
  (240, 'u_fwd', 2.8, 2.8, ''),
  (240, 'i_fwd_max', 0.02, 0.02, ''),
  (241, 'color', NULL, NULL, 'красный'),
  (241, 'luminous_intensity', 0.25, 0.25, ''),
  (241, 'i_fwd_max', 0.02, 0.02, ''),
  (242, 'color', NULL, NULL, 'зеленый'),
  (242, 'luminous_intensity', 0.4, 0.4, ''),
  (242, 'u_fwd', 2.8, 2.8, ''),
  (242, 'i_fwd_max', 0.022, 0.022, ''),
  (243, 'color', NULL, NULL, 'зеленый'),
  (243, 'luminous_intensity', 0.4, 0.4, ''),
  (243, 'i_fwd_max', 0.022, 0.022, ''),
  (244, 'color', NULL, NULL, 'красный'),
  (244, 'luminous_intensity', 1, 1, ''),
  (244, 'u_fwd', 2, 2, ''),
  (244, 'i_fwd_max', 0.012, 0.012, ''),
  (245, 'color', NULL, NULL, 'красный'),
  (245, 'luminous_intensity', 0.6, 0.6, ''),
  (245, 'u_fwd', 2, 2, ''),
  (245, 'i_fwd_max', 0.012, 0.012, ''),
  (246, 'color', NULL, NULL, 'красный'),
  (246, 'luminous_intensity', 0.25, 0.25, ''),
  (246, 'u_fwd', 2, 2, ''),
  (246, 'i_fwd_max', 0.012, 0.012, ''),
  (247, 'color', NULL, NULL, 'красный'),
  (247, 'luminous_intensity', 0.35, 0.35, ''),
  (247, 'u_fwd', 2, 2, ''),
  (247, 'i_fwd_max', 0.012, 0.012, ''),
  (248, 'color', NULL, NULL, 'красный'),
  (248, 'luminous_intensity', 0.15, 0.15, ''),
  (248, 'u_fwd', 2, 2, ''),
  (248, 'i_fwd_max', 0.012, 0.012, ''),
  (249, 'color', NULL, NULL, 'красный'),
  (249, 'luminous_intensity', 1, 1, ''),
  (249, 'u_fwd', 2, 2, ''),
  (249, 'i_fwd_max', 0.012, 0.012, ''),
  (250, 'color', NULL, NULL, 'красный'),
  (250, 'luminous_intensity', 0.6, 0.6, ''),
  (250, 'u_fwd', 2, 2, ''),
  (250, 'i_fwd_max', 0.012, 0.012, ''),
  (251, 'color', NULL, NULL, 'красный'),
  (251, 'luminous_intensity', 0.25, 0.25, ''),
  (251, 'u_fwd', 2, 2, ''),
  (251, 'i_fwd_max', 0.012, 0.012, ''),
  (252, 'color', NULL, NULL, 'красный'),
  (252, 'luminous_intensity', 1, 1, ''),
  (252, 'u_fwd', 2, 2, ''),
  (252, 'i_fwd_max', 0.012, 0.012, ''),
  (253, 'color', NULL, NULL, 'красный'),
  (253, 'luminous_intensity', 0.6, 0.6, ''),
  (253, 'u_fwd', 2, 2, ''),
  (253, 'i_fwd_max', 0.012, 0.012, ''),
  (254, 'color', NULL, NULL, 'красный'),
  (254, 'luminous_intensity', 0.25, 0.25, ''),
  (254, 'u_fwd', 2, 2, ''),
  (254, 'i_fwd_max', 0.012, 0.012, ''),
  (255, 'color', NULL, NULL, 'красный'),
  (255, 'luminous_intensity', 0.025, 0.025, ''),
  (255, 'u_fwd', 2.8, 2.8, ''),
  (255, 'i_fwd_max', 0.011, 0.011, ''),
  (256, 'color', NULL, NULL, 'красный'),
  (256, 'luminous_intensity', 0.1, 0.1, ''),
  (256, 'u_fwd', 2.8, 2.8, ''),
  (256, 'i_fwd_max', 0.011, 0.011, ''),
  (257, 'color', NULL, NULL, 'красный'),
  (257, 'luminous_intensity', 0.15, 0.15, ''),
  (257, 'u_fwd', 2, 2, ''),
  (257, 'i_fwd_max', 0.02, 0.02, ''),
  (258, 'color', NULL, NULL, 'красный'),
  (258, 'luminous_intensity', 0.15, 0.15, ''),
  (258, 'u_fwd', 2, 2, ''),
  (258, 'i_fwd_max', 0.02, 0.02, ''),
  (259, 'color', NULL, NULL, 'красный'),
  (259, 'luminous_intensity', 0.9, 0.9, ''),
  (259, 'u_fwd', 2, 2, ''),
  (259, 'i_fwd_max', 0.02, 0.02, ''),
  (260, 'color', NULL, NULL, 'красный'),
  (260, 'luminous_intensity', 0.9, 0.9, ''),
  (260, 'u_fwd', 2, 2, ''),
  (260, 'i_fwd_max', 0.02, 0.02, ''),
  (261, 'color', NULL, NULL, 'зеленый'),
  (261, 'luminous_intensity', 0.4, 0.4, ''),
  (261, 'u_fwd', 2.8, 2.8, ''),
  (261, 'i_fwd_max', 0.022, 0.022, ''),
  (262, 'color', NULL, NULL, 'зеленый'),
  (262, 'luminous_intensity', 0.4, 0.4, ''),
  (262, 'u_fwd', 2.8, 2.8, ''),
  (262, 'i_fwd_max', 0.022, 0.022, ''),
  (263, 'color', NULL, NULL, 'зеленый'),
  (263, 'luminous_intensity', 1.5, 1.5, ''),
  (263, 'u_fwd', 2.8, 2.8, ''),
  (263, 'i_fwd_max', 0.022, 0.022, ''),
  (264, 'color', NULL, NULL, 'зеленый'),
  (264, 'luminous_intensity', 1.5, 1.5, ''),
  (264, 'u_fwd', 2.8, 2.8, ''),
  (264, 'i_fwd_max', 0.022, 0.022, ''),
  (265, 'color', NULL, NULL, 'желтый');
INSERT INTO `component_values` (`component_id`, `attr_key`, `val_num_min`, `val_num_max`, `val_text`) VALUES
  (265, 'luminous_intensity', 0.4, 0.4, ''),
  (265, 'u_fwd', 2.8, 2.8, ''),
  (265, 'i_fwd_max', 0.022, 0.022, ''),
  (266, 'color', NULL, NULL, 'желтый'),
  (266, 'luminous_intensity', 0.4, 0.4, ''),
  (266, 'u_fwd', 2.5, 2.5, ''),
  (266, 'i_fwd_max', 0.022, 0.022, ''),
  (267, 'color', NULL, NULL, 'желтый'),
  (267, 'luminous_intensity', 1.5, 1.5, ''),
  (267, 'u_fwd', 2.8, 2.8, ''),
  (267, 'i_fwd_max', 0.022, 0.022, ''),
  (268, 'color', NULL, NULL, 'желтый'),
  (268, 'luminous_intensity', 1.5, 1.5, ''),
  (268, 'u_fwd', 2.5, 2.5, ''),
  (268, 'i_fwd_max', 0.022, 0.022, ''),
  (269, 'color', NULL, NULL, 'желтый'),
  (269, 'luminous_intensity', 3.5, 3.5, ''),
  (269, 'u_fwd', 2.5, 2.5, ''),
  (269, 'i_fwd_max', 0.022, 0.022, ''),
  (270, 'color', NULL, NULL, 'оранжевый'),
  (270, 'luminous_intensity', 0.4, 0.4, ''),
  (270, 'u_fwd', 2.8, 2.8, ''),
  (270, 'i_fwd_max', 0.022, 0.022, ''),
  (271, 'color', NULL, NULL, 'красный'),
  (271, 'luminous_intensity', 2, 2, ''),
  (271, 'u_fwd', 2, 2, ''),
  (271, 'i_fwd_max', 0.02, 0.02, ''),
  (272, 'color', NULL, NULL, 'оранжевый'),
  (272, 'luminous_intensity', 1.5, 1.5, ''),
  (272, 'u_fwd', 2.8, 2.8, ''),
  (272, 'i_fwd_max', 0.022, 0.022, ''),
  (273, 'color', NULL, NULL, 'зеленый'),
  (273, 'luminous_intensity', 6, 6, ''),
  (273, 'u_fwd', 2.8, 2.8, ''),
  (273, 'i_fwd_max', 0.022, 0.022, ''),
  (274, 'color', NULL, NULL, 'красный'),
  (274, 'luminous_intensity', 0.61, 0.61, ''),
  (274, 'u_fwd', 2, 2, ''),
  (274, 'i_fwd_max', 0.012, 0.012, ''),
  (275, 'color', NULL, NULL, 'красный'),
  (275, 'luminous_intensity', 0.25, 0.25, ''),
  (275, 'u_fwd', 2, 2, ''),
  (275, 'i_fwd_max', 0.012, 0.012, ''),
  (276, 'color', NULL, NULL, 'красный'),
  (276, 'luminous_intensity', 0.8, 0.8, ''),
  (276, 'u_fwd', 2, 2, ''),
  (276, 'i_fwd_max', 0.02, 0.02, ''),
  (277, 'color', NULL, NULL, 'красный'),
  (277, 'luminous_intensity', 0.25, 0.25, ''),
  (277, 'u_fwd', 2, 2, ''),
  (277, 'i_fwd_max', 0.02, 0.02, ''),
  (278, 'color', NULL, NULL, 'красный'),
  (278, 'luminous_intensity', 0.15, 0.15, ''),
  (278, 'u_fwd', 2.8, 2.8, ''),
  (278, 'i_fwd_max', 0.02, 0.02, ''),
  (279, 'color', NULL, NULL, 'красный'),
  (279, 'luminous_intensity', 0.5, 0.5, ''),
  (279, 'u_fwd', 2.8, 2.8, ''),
  (279, 'i_fwd_max', 0.02, 0.02, ''),
  (280, 'color', NULL, NULL, 'зеленый'),
  (280, 'luminous_intensity', 0.15, 0.15, ''),
  (280, 'u_fwd', 2.8, 2.8, ''),
  (280, 'i_fwd_max', 0.022, 0.022, ''),
  (281, 'color', NULL, NULL, 'зеленый'),
  (281, 'luminous_intensity', 0.5, 0.5, ''),
  (281, 'u_fwd', 2.8, 2.8, ''),
  (281, 'i_fwd_max', 0.022, 0.022, ''),
  (282, 'color', NULL, NULL, 'желтый'),
  (282, 'luminous_intensity', 0.15, 0.15, ''),
  (282, 'u_fwd', 2.8, 2.8, ''),
  (282, 'i_fwd_max', 0.022, 0.022, ''),
  (283, 'color', NULL, NULL, 'желтый'),
  (283, 'luminous_intensity', 0.5, 0.5, ''),
  (283, 'u_fwd', 2.8, 2.8, ''),
  (283, 'i_fwd_max', 0.022, 0.022, ''),
  (284, 'color', NULL, NULL, 'красный'),
  (284, 'luminous_intensity', 0.3, 0.3, ''),
  (284, 'u_fwd', 2, 2, ''),
  (284, 'i_fwd_max', 0.03, 0.03, ''),
  (285, 'color', NULL, NULL, 'красный'),
  (285, 'luminous_intensity', 0.7, 0.7, ''),
  (285, 'u_fwd', 2, 2, ''),
  (285, 'i_fwd_max', 0.03, 0.03, ''),
  (286, 'luminous_intensity', 0.6, 0.6, ''),
  (286, 'u_fwd', 4, 4, ''),
  (286, 'i_fwd_max', 0.02, 0.02, ''),
  (287, 'color', NULL, NULL, 'зеленый'),
  (287, 'luminous_intensity', 0.8, 0.8, ''),
  (287, 'u_fwd', 7, 7, ''),
  (287, 'i_fwd_max', 0.012, 0.012, ''),
  (288, 'color', NULL, NULL, 'зеленый'),
  (288, 'luminous_intensity', 0.6, 0.6, ''),
  (288, 'u_fwd', 7, 7, ''),
  (288, 'i_fwd_max', 0.012, 0.012, ''),
  (289, 'color', NULL, NULL, 'красный'),
  (289, 'luminous_intensity', 0.4, 0.4, ''),
  (289, 'u_fwd', 1.8, 1.8, ''),
  (289, 'i_fwd_max', 0.02, 0.02, ''),
  (290, 'color', NULL, NULL, 'красный'),
  (290, 'luminous_intensity', 0.9, 0.9, '');
INSERT INTO `component_values` (`component_id`, `attr_key`, `val_num_min`, `val_num_max`, `val_text`) VALUES
  (290, 'u_fwd', 1.8, 1.8, ''),
  (290, 'i_fwd_max', 0.02, 0.02, ''),
  (291, 'color', NULL, NULL, 'зеленый'),
  (291, 'luminous_intensity', 0.25, 0.25, ''),
  (291, 'u_fwd', 2.5, 2.5, ''),
  (291, 'i_fwd_max', 0.02, 0.02, ''),
  (292, 'color', NULL, NULL, 'зеленый'),
  (292, 'luminous_intensity', 0.5, 0.5, ''),
  (292, 'u_fwd', 2.5, 2.5, ''),
  (292, 'i_fwd_max', 0.02, 0.02, ''),
  (293, 'color', NULL, NULL, 'желтый'),
  (293, 'luminous_intensity', 0.25, 0.25, ''),
  (293, 'u_fwd', 2.5, 2.5, ''),
  (293, 'i_fwd_max', 0.02, 0.02, ''),
  (294, 'color', NULL, NULL, 'желтый'),
  (294, 'luminous_intensity', 0.65, 0.65, ''),
  (294, 'u_fwd', 2.5, 2.5, ''),
  (294, 'i_fwd_max', 0.02, 0.02, ''),
  (295, 'color', NULL, NULL, 'желтый'),
  (295, 'luminous_intensity', 0.03, 0.03, ''),
  (295, 'u_fwd', 2.5, 2.5, ''),
  (295, 'i_fwd_max', 0.008, 0.008, ''),
  (296, 'color', NULL, NULL, 'красный'),
  (296, 'luminous_intensity', 0.06, 0.06, ''),
  (296, 'u_fwd', 2, 2, ''),
  (296, 'i_fwd_max', 0.008, 0.008, ''),
  (297, 'color', NULL, NULL, 'зеленый'),
  (297, 'luminous_intensity', 0.032, 0.032, ''),
  (297, 'u_fwd', 3, 3, ''),
  (297, 'i_fwd_max', 0.008, 0.008, ''),
  (298, 'color', NULL, NULL, 'красный'),
  (298, 'luminous_intensity', 15, 15, ''),
  (298, 'u_fwd', 2, 2, ''),
  (298, 'i_fwd_max', 0.03, 0.03, ''),
  (299, 'color', NULL, NULL, 'красный'),
  (299, 'luminous_intensity', 10, 10, ''),
  (299, 'u_fwd', 2, 2, ''),
  (299, 'i_fwd_max', 0.03, 0.03, ''),
  (300, 'color', NULL, NULL, 'красный'),
  (300, 'luminous_intensity', 0.2, 0.2, ''),
  (300, 'u_fwd', 1.8, 1.8, ''),
  (300, 'i_fwd_max', 0.006, 0.006, ''),
  (301, 'color', NULL, NULL, 'зеленый'),
  (301, 'luminous_intensity', 0.1, 0.1, ''),
  (301, 'u_fwd', 2.5, 2.5, ''),
  (301, 'i_fwd_max', 0.006, 0.006, ''),
  (302, 'color', NULL, NULL, 'желтый'),
  (302, 'luminous_intensity', 0.1, 0.1, ''),
  (302, 'u_fwd', 2.5, 2.5, ''),
  (302, 'i_fwd_max', 0.006, 0.006, ''),
  (303, 'color', NULL, NULL, 'красный'),
  (303, 'luminous_intensity', 4, 4, ''),
  (303, 'u_fwd', 5.5, 5.5, ''),
  (303, 'i_fwd_max', 0.025, 0.025, ''),
  (304, 'color', NULL, NULL, 'красный'),
  (304, 'luminous_intensity', 6, 6, ''),
  (304, 'u_fwd', 5.5, 5.5, ''),
  (304, 'i_fwd_max', 0.025, 0.025, ''),
  (305, 'color', NULL, NULL, 'зеленый'),
  (305, 'luminous_intensity', 3, 3, ''),
  (305, 'u_fwd', 7.5, 7.5, ''),
  (305, 'i_fwd_max', 0.025, 0.025, ''),
  (306, 'color', NULL, NULL, 'зеленый'),
  (306, 'luminous_intensity', 5, 5, ''),
  (306, 'u_fwd', 7.5, 7.5, ''),
  (306, 'i_fwd_max', 0.025, 0.025, ''),
  (307, 'color', NULL, NULL, 'красный'),
  (307, 'luminous_intensity', 0.4, 0.4, ''),
  (307, 'u_fwd', 2, 2, ''),
  (307, 'i_fwd_max', 0.03, 0.03, ''),
  (308, 'color', NULL, NULL, 'красный'),
  (308, 'luminous_intensity', 1, 1, ''),
  (308, 'u_fwd', 2, 2, ''),
  (308, 'i_fwd_max', 0.03, 0.03, ''),
  (309, 'luminous_intensity', 0.4, 0.4, ''),
  (309, 'u_fwd', 2.8, 2.8, ''),
  (309, 'i_fwd_max', 0.03, 0.03, ''),
  (310, 'luminous_intensity', 1, 1, ''),
  (310, 'u_fwd', 2.8, 2.8, ''),
  (310, 'i_fwd_max', 0.03, 0.03, ''),
  (311, 'luminous_intensity', 2, 2, ''),
  (311, 'u_fwd', 2.8, 2.8, ''),
  (311, 'i_fwd_max', 0.03, 0.03, ''),
  (312, 'color', NULL, NULL, 'красный'),
  (312, 'luminous_intensity', 0.4, 0.4, ''),
  (312, 'u_fwd', 2, 2, ''),
  (312, 'i_fwd_max', 0.03, 0.03, ''),
  (313, 'color', NULL, NULL, 'красный'),
  (313, 'luminous_intensity', 1, 1, ''),
  (313, 'u_fwd', 2, 2, ''),
  (313, 'i_fwd_max', 0.03, 0.03, ''),
  (314, 'luminous_intensity', 0.4, 0.4, ''),
  (314, 'u_fwd', 2.8, 2.8, ''),
  (314, 'i_fwd_max', 0.03, 0.03, ''),
  (315, 'luminous_intensity', 1, 1, ''),
  (315, 'u_fwd', 2.8, 2.8, ''),
  (315, 'i_fwd_max', 0.03, 0.03, ''),
  (316, 'luminous_intensity', 2, 2, ''),
  (316, 'u_fwd', 2.8, 2.8, ''),
  (316, 'i_fwd_max', 0.03, 0.03, '');
INSERT INTO `component_values` (`component_id`, `attr_key`, `val_num_min`, `val_num_max`, `val_text`) VALUES
  (317, 'color', NULL, NULL, 'красный'),
  (317, 'luminous_intensity', 0.4, 0.4, ''),
  (317, 'u_fwd', 2, 2, ''),
  (317, 'i_fwd_max', 0.03, 0.03, ''),
  (318, 'color', NULL, NULL, 'красный'),
  (318, 'luminous_intensity', 1, 1, ''),
  (318, 'u_fwd', 2, 2, ''),
  (318, 'i_fwd_max', 0.03, 0.03, ''),
  (319, 'luminous_intensity', 0.4, 0.4, ''),
  (319, 'u_fwd', 2.8, 2.8, ''),
  (319, 'i_fwd_max', 0.03, 0.03, ''),
  (320, 'luminous_intensity', 1, 1, ''),
  (320, 'u_fwd', 2.8, 2.8, ''),
  (320, 'i_fwd_max', 0.03, 0.03, ''),
  (321, 'luminous_intensity', 2, 2, ''),
  (321, 'u_fwd', 2.8, 2.8, ''),
  (321, 'i_fwd_max', 0.03, 0.03, ''),
  (322, 'color', NULL, NULL, 'красный'),
  (322, 'luminous_intensity', 0.4, 0.4, ''),
  (322, 'u_fwd', 2, 2, ''),
  (322, 'i_fwd_max', 0.03, 0.03, ''),
  (323, 'color', NULL, NULL, 'красный'),
  (323, 'luminous_intensity', 1, 1, ''),
  (323, 'u_fwd', 2, 2, ''),
  (323, 'i_fwd_max', 0.03, 0.03, ''),
  (324, 'luminous_intensity', 0.4, 0.4, ''),
  (324, 'u_fwd', 2.8, 2.8, ''),
  (324, 'i_fwd_max', 0.03, 0.03, ''),
  (325, 'luminous_intensity', 1, 1, ''),
  (325, 'u_fwd', 2.8, 2.8, ''),
  (325, 'i_fwd_max', 0.03, 0.03, ''),
  (326, 'luminous_intensity', 2, 2, ''),
  (326, 'u_fwd', 2.8, 2.8, ''),
  (326, 'i_fwd_max', 0.03, 0.03, ''),
  (327, 'color', NULL, NULL, 'желтый'),
  (327, 'luminous_intensity', 0.01, 0.01, ''),
  (327, 'u_fwd', 5.5, 5.5, ''),
  (327, 'i_fwd_max', 0.01, 0.01, ''),
  (328, 'color', NULL, NULL, 'желтый'),
  (328, 'luminous_intensity', 0.015, 0.015, ''),
  (328, 'u_fwd', 5.5, 5.5, ''),
  (328, 'i_fwd_max', 0.02, 0.02, ''),
  (329, 'color', NULL, NULL, 'желтый'),
  (329, 'luminous_intensity', 0.02, 0.02, ''),
  (329, 'u_fwd', 5.5, 5.5, ''),
  (329, 'i_fwd_max', 0.04, 0.04, ''),
  (330, 'color', NULL, NULL, 'зеленый'),
  (330, 'luminous_intensity', 0.3, 0.3, ''),
  (330, 'u_fwd', 1.7, 1.7, ''),
  (330, 'i_fwd_max', 0.02, 0.02, ''),
  (331, 'color', NULL, NULL, 'зеленый'),
  (331, 'luminous_intensity', 0.6, 0.6, ''),
  (331, 'u_fwd', 1.7, 1.7, ''),
  (331, 'i_fwd_max', 0.02, 0.02, ''),
  (332, 'luminous_intensity', 0.15, 0.15, ''),
  (332, 'u_fwd', 12, 12, ''),
  (332, 'i_fwd_max', 0.006, 0.006, ''),
  (333, 'u_rev_max', 600, 720, ''),
  (333, 'u_fwd_max', 1, 1, ''),
  (333, 'origin', NULL, NULL, 'rus'),
  (334, 'u_rev_max', 100, 100, ''),
  (334, 'u_fwd_max', 1, 1, ''),
  (334, 'i_fwd_max', 6, 6, ''),
  (334, 'origin', NULL, NULL, 'rus'),
  (335, 'i_fwd_max', 20, 250, ''),
  (335, 'u_rev_max', 30, 30, ''),
  (335, 'u_fwd_max', 0.55, 0.55, ''),
  (335, 'origin', NULL, NULL, 'rus'),
  (336, 'i_fwd_max', 20, 250, ''),
  (336, 'u_rev_max', 40, 40, ''),
  (336, 'u_fwd_max', 0.55, 0.55, ''),
  (336, 'origin', NULL, NULL, 'rus'),
  (337, 'i_fwd_max', 20, 250, ''),
  (337, 'u_rev_max', 50, 50, ''),
  (337, 'u_fwd_max', 0.75, 0.75, ''),
  (337, 'origin', NULL, NULL, 'rus'),
  (338, 'i_fwd_max', 20, 250, ''),
  (338, 'u_rev_max', 60, 60, ''),
  (338, 'u_fwd_max', 0.75, 0.75, ''),
  (338, 'origin', NULL, NULL, 'rus'),
  (339, 'u_ds_max', 800, 800, ''),
  (339, 'i_d_max', 4, 4, ''),
  (339, 'r_ds_on', 2, 2, ''),
  (339, 'p_max', 150, 150, ''),
  (339, 'channel', NULL, NULL, 'n'),
  (340, 'u_ds_max', 100, 100, ''),
  (340, 'i_d_max', 9.2, 9.2, ''),
  (340, 'r_ds_on', 0.27, 0.27, ''),
  (340, 'p_max', 60, 60, ''),
  (340, 'channel', NULL, NULL, 'n'),
  (341, 'u_ds_max', 500, 500, ''),
  (341, 'i_d_max', 8, 8, ''),
  (341, 'r_ds_on', 0.85, 0.85, ''),
  (341, 'p_max', 125, 125, ''),
  (341, 'channel', NULL, NULL, 'n'),
  (342, 'u_ds_max', 55, 55, ''),
  (342, 'i_d_max', 89, 89, ''),
  (342, 'r_ds_on', 0.01, 0.01, ''),
  (342, 'p_max', 130, 130, ''),
  (342, 'channel', NULL, NULL, 'n');
INSERT INTO `component_values` (`component_id`, `attr_key`, `val_num_min`, `val_num_max`, `val_text`) VALUES
  (343, 'p_max', 0.12, 0.12, ''),
  (343, 'u_ds_max', 10, 10, ''),
  (343, 'i_d_max', 0.085, 0.085, ''),
  (343, 'channel', NULL, NULL, 'p'),
  (344, 'p_max', 0.12, 0.12, ''),
  (344, 'u_ds_max', 10, 10, ''),
  (344, 'i_d_max', 0.085, 0.085, ''),
  (344, 'channel', NULL, NULL, 'p'),
  (345, 'p_max', 0.12, 0.12, ''),
  (345, 'u_ds_max', 10, 10, ''),
  (345, 'i_d_max', 0.085, 0.085, ''),
  (345, 'channel', NULL, NULL, 'p'),
  (346, 'p_max', 0.12, 0.12, ''),
  (346, 'u_ds_max', 10, 10, ''),
  (346, 'i_d_max', 0.085, 0.085, ''),
  (346, 'channel', NULL, NULL, 'p'),
  (347, 'p_max', 0.12, 0.12, ''),
  (347, 'u_ds_max', 10, 10, ''),
  (347, 'i_d_max', 0.085, 0.085, ''),
  (347, 'channel', NULL, NULL, 'p'),
  (348, 'p_max', 0.12, 0.12, ''),
  (348, 'u_ds_max', 10, 10, ''),
  (348, 'i_d_max', 0.085, 0.085, ''),
  (348, 'channel', NULL, NULL, 'p'),
  (349, 'p_max', 0.12, 0.12, ''),
  (349, 'u_ds_max', 10, 10, ''),
  (349, 'i_d_max', 0.085, 0.085, ''),
  (349, 'channel', NULL, NULL, 'p'),
  (350, 'p_max', 0.12, 0.12, ''),
  (350, 'u_ds_max', 10, 10, ''),
  (350, 'i_d_max', 0.085, 0.085, ''),
  (350, 'channel', NULL, NULL, 'p'),
  (351, 'p_max', 0.12, 0.12, ''),
  (351, 'u_ds_max', 10, 10, ''),
  (351, 'i_d_max', 0.085, 0.085, ''),
  (351, 'channel', NULL, NULL, 'p'),
  (352, 'p_max', 0.12, 0.12, ''),
  (352, 'u_ds_max', 10, 10, ''),
  (352, 'i_d_max', 0.085, 0.085, ''),
  (352, 'channel', NULL, NULL, 'p'),
  (353, 'p_max', 0.007, 0.007, ''),
  (353, 'u_ds_max', 10, 10, ''),
  (353, 'channel', NULL, NULL, 'p'),
  (354, 'p_max', 0.007, 0.007, ''),
  (354, 'u_ds_max', 10, 10, ''),
  (354, 'channel', NULL, NULL, 'p'),
  (355, 'p_max', 0.012, 0.012, ''),
  (355, 'u_ds_max', 10, 10, ''),
  (355, 'channel', NULL, NULL, 'p'),
  (356, 'p_max', 0.012, 0.012, ''),
  (356, 'u_ds_max', 10, 10, ''),
  (356, 'channel', NULL, NULL, 'p'),
  (357, 'p_max', 0.021, 0.021, ''),
  (357, 'u_ds_max', 12, 12, ''),
  (357, 'channel', NULL, NULL, 'p'),
  (358, 'p_max', 0.021, 0.021, ''),
  (358, 'u_ds_max', 12, 12, ''),
  (358, 'channel', NULL, NULL, 'p'),
  (359, 'p_max', 0.038, 0.038, ''),
  (359, 'u_ds_max', 10, 10, ''),
  (359, 'channel', NULL, NULL, 'p'),
  (360, 'p_max', 0.038, 0.038, ''),
  (360, 'u_ds_max', 10, 10, ''),
  (360, 'channel', NULL, NULL, 'p'),
  (361, 'p_max', 0.066, 0.066, ''),
  (361, 'u_ds_max', 12, 12, ''),
  (361, 'i_d_max', 0.085, 0.085, ''),
  (361, 'channel', NULL, NULL, 'p'),
  (362, 'p_max', 0.066, 0.066, ''),
  (362, 'u_ds_max', 12, 12, ''),
  (362, 'i_d_max', 0.085, 0.085, ''),
  (362, 'channel', NULL, NULL, 'p'),
  (363, 'p_max', 0.12, 0.12, ''),
  (363, 'u_ds_max', 10, 10, ''),
  (363, 'i_d_max', 0.085, 0.085, ''),
  (363, 'channel', NULL, NULL, 'p'),
  (364, 'p_max', 0.12, 0.12, ''),
  (364, 'u_ds_max', 10, 10, ''),
  (364, 'i_d_max', 0.085, 0.085, ''),
  (364, 'channel', NULL, NULL, 'p'),
  (365, 'p_max', 0.007, 0.007, ''),
  (365, 'u_ds_max', 10, 10, ''),
  (365, 'channel', NULL, NULL, 'p'),
  (366, 'u_ds_max', 10, 10, ''),
  (366, 'i_d_max', 0.0025, 0.0025, ''),
  (366, 'channel', NULL, NULL, 'p'),
  (367, 'u_ds_max', 10, 10, ''),
  (367, 'i_d_max', 0.0003, 0.0025, ''),
  (367, 'channel', NULL, NULL, 'p'),
  (368, 'p_max', 0.012, 0.012, ''),
  (368, 'u_ds_max', 10, 10, ''),
  (368, 'channel', NULL, NULL, 'p'),
  (369, 'p_max', 0.021, 0.021, ''),
  (369, 'u_ds_max', 12, 12, ''),
  (369, 'channel', NULL, NULL, 'p'),
  (370, 'p_max', 0.038, 0.038, ''),
  (370, 'u_ds_max', 10, 10, ''),
  (370, 'channel', NULL, NULL, 'p'),
  (371, 'p_max', 0.066, 0.066, ''),
  (371, 'u_ds_max', 12, 12, '');
INSERT INTO `component_values` (`component_id`, `attr_key`, `val_num_min`, `val_num_max`, `val_text`) VALUES
  (371, 'channel', NULL, NULL, 'p'),
  (372, 'p_max', 0.12, 0.12, ''),
  (372, 'u_ds_max', 10, 10, ''),
  (372, 'channel', NULL, NULL, 'p'),
  (373, 'u_ds_max', 0.6, 200, ''),
  (373, 'i_d_max', 0.005, 0.02, ''),
  (373, 'channel', NULL, NULL, 'n'),
  (374, 'p_max', 0.2, 0.2, ''),
  (374, 'u_ds_max', 25, 25, ''),
  (374, 'i_d_max', 0.02, 0.02, ''),
  (374, 'channel', NULL, NULL, 'n'),
  (375, 'p_max', 0.2, 0.2, ''),
  (375, 'u_ds_max', 25, 25, ''),
  (375, 'i_d_max', 0.02, 0.02, ''),
  (375, 'channel', NULL, NULL, 'n'),
  (376, 'p_max', 0.2, 0.2, ''),
  (376, 'u_ds_max', 25, 25, ''),
  (376, 'i_d_max', 0.02, 0.02, ''),
  (376, 'channel', NULL, NULL, 'n'),
  (377, 'p_max', 0.2, 0.2, ''),
  (377, 'u_ds_max', 25, 25, ''),
  (377, 'i_d_max', 0.02, 0.02, ''),
  (377, 'channel', NULL, NULL, 'n'),
  (378, 'p_max', 0.2, 0.2, ''),
  (378, 'u_ds_max', 25, 25, ''),
  (378, 'i_d_max', 0.02, 0.02, ''),
  (378, 'channel', NULL, NULL, 'n'),
  (379, 'p_max', 0.2, 0.2, ''),
  (379, 'u_ds_max', 25, 25, ''),
  (379, 'i_d_max', 0.02, 0.02, ''),
  (379, 'channel', NULL, NULL, 'n'),
  (380, 'p_max', 0.2, 0.2, ''),
  (380, 'u_ds_max', 25, 25, ''),
  (380, 'i_d_max', 0.02, 0.02, ''),
  (380, 'channel', NULL, NULL, 'n'),
  (381, 'p_max', 0.2, 0.2, ''),
  (381, 'u_ds_max', 25, 25, ''),
  (381, 'i_d_max', 0.02, 0.02, ''),
  (381, 'channel', NULL, NULL, 'n'),
  (382, 'u_ce_max', 400, 400, ''),
  (382, 'u_cb_max', 700, 700, ''),
  (382, 'i_c_max', 1.5, 1.5, ''),
  (382, 'p_c_max', 20, 20, ''),
  (382, 'f_gr', 4000000, 4000000, ''),
  (382, 'polarity', NULL, NULL, 'n-p-n'),
  (382, 'origin', NULL, NULL, 'foreign'),
  (383, 'u_ce_max', 30, 30, ''),
  (383, 'u_cb_max', 60, 60, ''),
  (383, 'i_c_max', 0.8, 0.8, ''),
  (383, 'p_c_max', 0.5, 0.5, ''),
  (383, 'h21e', 100, 300, ''),
  (383, 'f_gr', 250000000, 250000000, ''),
  (383, 'polarity', NULL, NULL, 'n-p-n'),
  (383, 'origin', NULL, NULL, 'foreign'),
  (384, 'u_ce_max', 40, 40, ''),
  (384, 'u_cb_max', 60, 60, ''),
  (384, 'i_c_max', 0.2, 0.2, ''),
  (384, 'p_c_max', 0.625, 0.625, ''),
  (384, 'h21e', 100, 300, ''),
  (384, 'f_gr', 300000000, 300000000, ''),
  (384, 'polarity', NULL, NULL, 'n-p-n'),
  (384, 'origin', NULL, NULL, 'foreign'),
  (385, 'u_ce_max', 60, 60, ''),
  (385, 'u_cb_max', 100, 100, ''),
  (385, 'i_c_max', 5.0E-5, 3, ''),
  (385, 'p_c_max', 25, 25, ''),
  (385, 'h21e', 60, 320, ''),
  (385, 'polarity', NULL, NULL, 'n-p-n'),
  (385, 'origin', NULL, NULL, 'foreign'),
  (386, 'u_ce_max', 400, 400, ''),
  (386, 'u_cb_max', 500, 500, ''),
  (386, 'i_c_max', 7, 7, ''),
  (386, 'p_c_max', 50, 50, ''),
  (386, 'h21e', 15, 50, ''),
  (386, 'f_gr', 20000000, 20000000, ''),
  (386, 'polarity', NULL, NULL, 'n-p-n'),
  (386, 'origin', NULL, NULL, 'foreign'),
  (387, 'u_ce_max', 400, 400, ''),
  (387, 'u_cb_max', 450, 450, ''),
  (387, 'i_c_max', 7, 7, ''),
  (387, 'p_c_max', 40, 40, ''),
  (387, 'h21e', 10, 10, ''),
  (387, 'polarity', NULL, NULL, 'n-p-n'),
  (387, 'origin', NULL, NULL, 'foreign'),
  (388, 'u_ce_max', 45, 45, ''),
  (388, 'u_cb_max', 50, 50, ''),
  (388, 'i_c_max', 0.8, 0.8, ''),
  (388, 'p_c_max', 0.625, 0.625, ''),
  (388, 'f_gr', 100000000, 100000000, ''),
  (388, 'polarity', NULL, NULL, 'n-p-n'),
  (388, 'origin', NULL, NULL, 'foreign'),
  (389, 'u_ce_max', 45, 45, ''),
  (389, 'u_cb_max', 50, 50, ''),
  (389, 'i_c_max', 0.1, 0.1, ''),
  (389, 'p_c_max', 0.63, 0.63, ''),
  (389, 'h21e', 450, 450, ''),
  (389, 'f_gr', 150000000, 150000000, ''),
  (389, 'polarity', NULL, NULL, 'n-p-n'),
  (389, 'origin', NULL, NULL, 'foreign'),
  (390, 'u_ce_max', 50, 50, '');
INSERT INTO `component_values` (`component_id`, `attr_key`, `val_num_min`, `val_num_max`, `val_text`) VALUES
  (390, 'u_cb_max', 60, 60, ''),
  (390, 'i_c_max', 0.15, 0.15, ''),
  (390, 'p_c_max', 0.4, 0.4, ''),
  (390, 'f_gr', 80000000, 80000000, ''),
  (390, 'polarity', NULL, NULL, 'n-p-n'),
  (390, 'origin', NULL, NULL, 'foreign'),
  (391, 'u_cb_max', 300, 300, ''),
  (391, 'u_ce_max', 200, 200, ''),
  (391, 'i_c_max', 0.1, 0.1, ''),
  (391, 'p_c_max', 0.9, 0.9, ''),
  (391, 'h21e', 90, 90, ''),
  (391, 'f_gr', 70000000, 70000000, ''),
  (391, 'polarity', NULL, NULL, 'n-p-n'),
  (391, 'origin', NULL, NULL, 'foreign'),
  (392, 'u_ce_max', 120, 120, ''),
  (392, 'u_cb_max', 120, 120, ''),
  (392, 'i_c_max', 0.2, 0.2, ''),
  (392, 'p_c_max', 8, 8, ''),
  (392, 'f_gr', 350000000, 350000000, ''),
  (392, 'h21e', 250, 250, ''),
  (392, 'polarity', NULL, NULL, 'n-p-n'),
  (392, 'origin', NULL, NULL, 'foreign'),
  (393, 'u_cb_max', 40, 40, ''),
  (393, 'u_ce_max', 25, 25, ''),
  (393, 'i_c_max', 1.5, 1.5, ''),
  (393, 'f_gr', 100000000, 100000000, ''),
  (393, 'p_c_max', 1, 1, ''),
  (393, 'polarity', NULL, NULL, 'n-p-n'),
  (393, 'origin', NULL, NULL, 'foreign'),
  (394, 'u_ce_max', 50, 50, ''),
  (394, 'u_cb_max', 60, 60, ''),
  (394, 'i_c_max', 0.15, 0.15, ''),
  (394, 'p_c_max', 0.4, 0.4, ''),
  (394, 'h21e', 70, 700, ''),
  (394, 'f_gr', 150000000, 150000000, ''),
  (394, 'polarity', NULL, NULL, 'n-p-n'),
  (394, 'origin', NULL, NULL, 'foreign'),
  (395, 'u_ce_max', 100, 100, ''),
  (395, 'u_cb_max', 120, 120, ''),
  (395, 'i_c_max', 7, 7, ''),
  (395, 'p_c_max', 25, 25, ''),
  (395, 'h21e', 2000, 15000, ''),
  (395, 'polarity', NULL, NULL, 'n-p-n'),
  (395, 'origin', NULL, NULL, 'foreign'),
  (396, 'u_ce_max', 20, 20, ''),
  (396, 'u_cb_max', 0.1, 40, ''),
  (396, 'i_c_max', 0.7, 0.7, ''),
  (396, 'p_c_max', 1, 1, ''),
  (396, 'h21e', 85, 300, ''),
  (396, 'f_gr', 100000000, 100000000, ''),
  (396, 'polarity', NULL, NULL, 'n-p-n'),
  (396, 'origin', NULL, NULL, 'foreign'),
  (397, 'u_ce_max', 400, 400, ''),
  (397, 'u_cb_max', 700, 700, ''),
  (397, 'i_c_max', 1.5, 1.5, ''),
  (397, 'p_c_max', 20, 20, ''),
  (397, 'f_gr', 4000000, 4000000, ''),
  (397, 'polarity', NULL, NULL, 'n-p-n'),
  (397, 'origin', NULL, NULL, 'foreign'),
  (398, 'u_ce_max', 60, 60, ''),
  (398, 'u_cb_max', 60, 60, ''),
  (398, 'i_c_max', 0.6, 0.6, ''),
  (398, 'p_c_max', 0.4, 0.4, ''),
  (398, 'h21e', 100, 300, ''),
  (398, 'f_gr', 250000000, 250000000, ''),
  (398, 'polarity', NULL, NULL, 'p-n-p'),
  (398, 'origin', NULL, NULL, 'foreign'),
  (399, 'u_ce_max', 40, 40, ''),
  (399, 'u_cb_max', 40, 40, ''),
  (399, 'i_c_max', 0.2, 0.2, ''),
  (399, 'p_c_max', 0.31, 0.31, ''),
  (399, 'h21e', 100, 300, ''),
  (399, 'f_gr', 250000000, 250000000, ''),
  (399, 'polarity', NULL, NULL, 'p-n-p'),
  (399, 'origin', NULL, NULL, 'foreign'),
  (400, 'u_ce_max', 50, 50, ''),
  (400, 'u_cb_max', 50, 50, ''),
  (400, 'i_c_max', 0.15, 0.15, ''),
  (400, 'p_c_max', 0.2, 0.2, ''),
  (400, 'f_gr', 80000000, 80000000, ''),
  (400, 'polarity', NULL, NULL, 'p-n-p'),
  (400, 'origin', NULL, NULL, 'foreign'),
  (401, 'u_cb_max', 0, 60, ''),
  (401, 'u_ce_max', 0.3, 50, ''),
  (401, 'i_c_max', 0.1, 0.1, ''),
  (401, 'p_c_max', 0.25, 0.25, ''),
  (401, 'polarity', NULL, NULL, 'p-n-p'),
  (401, 'origin', NULL, NULL, 'foreign'),
  (402, 'u_ce_max', 45, 45, ''),
  (402, 'u_cb_max', 50, 50, ''),
  (402, 'i_c_max', 0.8, 0.8, ''),
  (402, 'p_c_max', 0.625, 0.625, ''),
  (402, 'f_gr', 100000000, 100000000, ''),
  (402, 'polarity', NULL, NULL, 'p-n-p'),
  (402, 'origin', NULL, NULL, 'foreign'),
  (403, 'u_cb_max', 50, 50, ''),
  (403, 'u_ce_max', 45, 45, ''),
  (403, 'i_c_max', 0.1, 0.1, ''),
  (403, 'f_gr', 150000000, 150000000, ''),
  (403, 'p_c_max', 0.5, 0.5, '');
INSERT INTO `component_values` (`component_id`, `attr_key`, `val_num_min`, `val_num_max`, `val_text`) VALUES
  (403, 'polarity', NULL, NULL, 'p-n-p'),
  (403, 'origin', NULL, NULL, 'foreign'),
  (404, 'u_cb_max', 40, 40, ''),
  (404, 'u_ce_max', 25, 25, ''),
  (404, 'i_c_max', 1.5, 100, ''),
  (404, 'f_gr', 200000000, 200000000, ''),
  (404, 'p_c_max', 1, 1, ''),
  (404, 'polarity', NULL, NULL, 'p-n-p'),
  (404, 'origin', NULL, NULL, 'foreign'),
  (405, 'u_ce_max', 55, 55, ''),
  (405, 'u_cb_max', 80, 80, ''),
  (405, 'i_c_max', 5.0E-5, 3, ''),
  (405, 'p_c_max', 25, 25, ''),
  (405, 'polarity', NULL, NULL, 'p-n-p'),
  (405, 'origin', NULL, NULL, 'foreign'),
  (406, 'u_ce_max', 25, 25, ''),
  (406, 'u_cb_max', 40, 40, ''),
  (406, 'i_c_max', 0.5, 0.5, ''),
  (406, 'p_c_max', 0.625, 0.625, ''),
  (406, 'h21e', 85, 300, ''),
  (406, 'f_gr', 150000000, 150000000, ''),
  (406, 'polarity', NULL, NULL, 'p-n-p'),
  (406, 'origin', NULL, NULL, 'foreign'),
  (407, 'u_cb_max', 6, 250, ''),
  (407, 'u_ce_max', 6, 250, ''),
  (407, 'i_c_max', 0.00026, 0.6, ''),
  (407, 'p_c_max', 0.05, 40, ''),
  (407, 'h21e', 1, 1000, ''),
  (407, 'f_gr', 60000000, 5800000000, ''),
  (407, 'origin', NULL, NULL, 'rus'),
  (408, 'i_c_max', 0.02, 0.2, ''),
  (408, 'u_ce_max', 10, 70, ''),
  (408, 'p_c_max', 0.15, 0.2, ''),
  (408, 'u_cb_max', 15, 15, ''),
  (408, 'origin', NULL, NULL, 'rus'),
  (409, 'u_ce_max', 0, 25, ''),
  (409, 'i_c_max', 0.5, 0.5, ''),
  (409, 'h21e', 0.03, 1000000, ''),
  (409, 'polarity', NULL, NULL, 'n-p-n'),
  (409, 'origin', NULL, NULL, 'rus'),
  (410, 'u_ce_max', 0, 25, ''),
  (410, 'i_c_max', 0.5, 0.5, ''),
  (410, 'h21e', 0.06, 1000000, ''),
  (410, 'polarity', NULL, NULL, 'n-p-n'),
  (410, 'origin', NULL, NULL, 'rus'),
  (411, 'u_ce_max', 0, 40, ''),
  (411, 'i_c_max', 0.5, 0.5, ''),
  (411, 'h21e', 0.03, 1000000, ''),
  (411, 'polarity', NULL, NULL, 'n-p-n'),
  (411, 'origin', NULL, NULL, 'rus'),
  (412, 'u_ce_max', 0, 40, ''),
  (412, 'i_c_max', 0.5, 0.5, ''),
  (412, 'h21e', 0.06, 1000000, ''),
  (412, 'polarity', NULL, NULL, 'n-p-n'),
  (412, 'origin', NULL, NULL, 'rus'),
  (413, 'u_ce_max', 0, 25, ''),
  (413, 'i_c_max', 0.5, 0.5, ''),
  (413, 'h21e', 0.06, 1000000, ''),
  (413, 'polarity', NULL, NULL, 'n-p-n'),
  (413, 'origin', NULL, NULL, 'rus'),
  (414, 'u_cb_max', 0.015, 300, ''),
  (414, 'u_ce_max', -40, 250, ''),
  (414, 'polarity', NULL, NULL, 'n-p-n'),
  (414, 'origin', NULL, NULL, 'rus'),
  (415, 'h21e', 0.02, 250000000, ''),
  (415, 'u_cb_max', 0, 1000, ''),
  (415, 'u_ce_max', 1, 100, ''),
  (415, 'i_c_max', 0.05, 0.1, ''),
  (415, 'p_c_max', -60, 120, ''),
  (415, 'polarity', NULL, NULL, 'n-p-n'),
  (415, 'origin', NULL, NULL, 'rus'),
  (416, 'i_c_max', 0.01, 0.01, ''),
  (416, 'u_ce_max', 15, 15, ''),
  (416, 'u_cb_max', 15, 15, ''),
  (416, 'polarity', NULL, NULL, 'n-p-n'),
  (416, 'origin', NULL, NULL, 'rus'),
  (417, 'i_c_max', 0.15, 0.15, ''),
  (417, 'u_ce_max', 25, 80, ''),
  (417, 'u_cb_max', 40, 100, ''),
  (417, 'p_c_max', 0.35, 0.35, ''),
  (417, 'polarity', NULL, NULL, 'n-p-n'),
  (417, 'origin', NULL, NULL, 'rus'),
  (418, 'u_ce_max', 10, 150, ''),
  (418, 'u_cb_max', 4, 300, ''),
  (418, 'polarity', NULL, NULL, 'n-p-n'),
  (418, 'origin', NULL, NULL, 'rus'),
  (419, 'h21e', 10, 60, ''),
  (419, 'u_ce_max', 0, 1, ''),
  (419, 'polarity', NULL, NULL, 'n-p-n'),
  (419, 'origin', NULL, NULL, 'rus'),
  (420, 'u_cb_max', 20, 20, ''),
  (420, 'h21e', 3.0E-10, 70, ''),
  (420, 'u_ce_max', 5, 80, ''),
  (420, 'i_c_max', 10, 10, ''),
  (420, 'p_c_max', 1.66, 149.85, ''),
  (420, 'polarity', NULL, NULL, 'n-p-n'),
  (420, 'origin', NULL, NULL, 'rus'),
  (421, 'i_c_max', 5, 5, ''),
  (421, 'u_ce_max', 135, 160, ''),
  (421, 'p_c_max', 30, 30, '');
INSERT INTO `component_values` (`component_id`, `attr_key`, `val_num_min`, `val_num_max`, `val_text`) VALUES
  (421, 'polarity', NULL, NULL, 'n-p-n'),
  (421, 'origin', NULL, NULL, 'rus'),
  (422, 'u_cb_max', 40, 100, ''),
  (422, 'u_ce_max', 0, 85, ''),
  (422, 'h21e', 30, 275, ''),
  (422, 'f_gr', 3000000, 3000000, ''),
  (422, 'polarity', NULL, NULL, 'n-p-n'),
  (422, 'origin', NULL, NULL, 'rus'),
  (423, 'h21e', 25, 25, ''),
  (423, 'u_ce_max', 0.6, 2, ''),
  (423, 'f_gr', 3000000, 3000000, ''),
  (423, 'polarity', NULL, NULL, 'n-p-n'),
  (423, 'origin', NULL, NULL, 'rus'),
  (424, 'i_c_max', 10, 15, ''),
  (424, 'u_ce_max', 25, 80, ''),
  (424, 'p_c_max', 40, 100, ''),
  (424, 'u_cb_max', 60, 100, ''),
  (424, 'polarity', NULL, NULL, 'n-p-n'),
  (424, 'origin', NULL, NULL, 'rus'),
  (425, 'u_ce_max', 3, 800, ''),
  (425, 'u_cb_max', 600, 800, ''),
  (425, 'p_c_max', 50, 50, ''),
  (425, 'h21e', 2.25, 2.25, ''),
  (425, 'f_gr', 5000000, 5000000, ''),
  (425, 'polarity', NULL, NULL, 'n-p-n'),
  (425, 'origin', NULL, NULL, 'rus'),
  (426, 'polarity', NULL, NULL, 'n-p-n'),
  (426, 'origin', NULL, NULL, 'rus'),
  (427, 'i_c_max', 0.1, 0.1, ''),
  (427, 'u_ce_max', 0, 300, ''),
  (427, 'u_cb_max', 160, 300, ''),
  (427, 'h21e', 25, 25, ''),
  (427, 'polarity', NULL, NULL, 'n-p-n'),
  (427, 'origin', NULL, NULL, 'rus'),
  (428, 'i_c_max', 1.5, 2, ''),
  (428, 'u_ce_max', 40, 100, ''),
  (428, 'u_cb_max', 40, 100, ''),
  (428, 'polarity', NULL, NULL, 'n-p-n'),
  (428, 'origin', NULL, NULL, 'rus'),
  (429, 'h21e', 0.0015, 0.9, ''),
  (429, 'u_ce_max', 1, 10, ''),
  (429, 'polarity', NULL, NULL, 'n-p-n'),
  (429, 'origin', NULL, NULL, 'rus'),
  (430, 'u_ce_max', 0, 25, ''),
  (430, 'i_c_max', 0.5, 0.5, ''),
  (430, 'h21e', 0.03, 1000000, ''),
  (430, 'polarity', NULL, NULL, 'p-n-p'),
  (430, 'origin', NULL, NULL, 'rus'),
  (431, 'u_ce_max', 0, 25, ''),
  (431, 'i_c_max', 0.5, 0.5, ''),
  (431, 'h21e', 0.06, 1000000, ''),
  (431, 'polarity', NULL, NULL, 'p-n-p'),
  (431, 'origin', NULL, NULL, 'rus'),
  (432, 'u_ce_max', 0, 40, ''),
  (432, 'i_c_max', 0.5, 0.5, ''),
  (432, 'h21e', 0.03, 1000000, ''),
  (432, 'polarity', NULL, NULL, 'p-n-p'),
  (432, 'origin', NULL, NULL, 'rus'),
  (433, 'u_ce_max', 0, 40, ''),
  (433, 'i_c_max', 0.5, 0.5, ''),
  (433, 'h21e', 0.06, 1000000, ''),
  (433, 'polarity', NULL, NULL, 'p-n-p'),
  (433, 'origin', NULL, NULL, 'rus'),
  (434, 'u_ce_max', 0, 25, ''),
  (434, 'i_c_max', 0.5, 0.5, ''),
  (434, 'h21e', 0.06, 1000000, ''),
  (434, 'polarity', NULL, NULL, 'p-n-p'),
  (434, 'origin', NULL, NULL, 'rus'),
  (435, 'i_c_max', 1.25, 1.25, ''),
  (435, 'u_ce_max', 30, 60, ''),
  (435, 'u_cb_max', 45, 80, ''),
  (435, 'polarity', NULL, NULL, 'p-n-p'),
  (435, 'origin', NULL, NULL, 'rus'),
  (436, 'u_cb_max', 1, 300, ''),
  (436, 'polarity', NULL, NULL, 'p-n-p'),
  (436, 'origin', NULL, NULL, 'rus'),
  (437, 'u_cb_max', 5, 50, ''),
  (437, 'u_ce_max', 5, 2500, ''),
  (437, 'polarity', NULL, NULL, 'p-n-p'),
  (437, 'origin', NULL, NULL, 'rus'),
  (438, 'u_cb_max', 0.1, 200, ''),
  (438, 'i_c_max', 0.1, 0.2, ''),
  (438, 'p_c_max', -60, 150, ''),
  (438, 'polarity', NULL, NULL, 'p-n-p'),
  (438, 'origin', NULL, NULL, 'rus'),
  (439, 'u_cb_max', 60, 60, ''),
  (439, 'u_ce_max', 60, 60, ''),
  (439, 'i_c_max', 5.0E-7, 0.7, ''),
  (439, 'p_c_max', 0.3, 0.3, ''),
  (439, 'h21e', 30, 120, ''),
  (439, 'f_gr', 200000000, 200000000, ''),
  (439, 'polarity', NULL, NULL, 'p-n-p'),
  (439, 'origin', NULL, NULL, 'rus'),
  (440, 'u_cb_max', 60, 60, ''),
  (440, 'u_ce_max', 60, 60, ''),
  (440, 'i_c_max', 5.0E-7, 0.7, ''),
  (440, 'p_c_max', 0.3, 0.3, ''),
  (440, 'h21e', 30, 120, ''),
  (440, 'f_gr', 200000000, 200000000, ''),
  (440, 'polarity', NULL, NULL, 'p-n-p');
INSERT INTO `component_values` (`component_id`, `attr_key`, `val_num_min`, `val_num_max`, `val_text`) VALUES
  (440, 'origin', NULL, NULL, 'rus'),
  (441, 'u_cb_max', 60, 60, ''),
  (441, 'u_ce_max', 60, 60, ''),
  (441, 'i_c_max', 5.0E-7, 0.7, ''),
  (441, 'p_c_max', 0.3, 0.3, ''),
  (441, 'h21e', 80, 300, ''),
  (441, 'f_gr', 200000000, 200000000, ''),
  (441, 'polarity', NULL, NULL, 'p-n-p'),
  (441, 'origin', NULL, NULL, 'rus'),
  (442, 'u_cb_max', 60, 60, ''),
  (442, 'u_ce_max', 60, 60, ''),
  (442, 'i_c_max', 5.0E-7, 0.7, ''),
  (442, 'p_c_max', 0.3, 0.3, ''),
  (442, 'h21e', 80, 300, ''),
  (442, 'f_gr', 200000000, 200000000, ''),
  (442, 'polarity', NULL, NULL, 'p-n-p'),
  (442, 'origin', NULL, NULL, 'rus'),
  (443, 'u_cb_max', 0.3, 450, ''),
  (443, 'polarity', NULL, NULL, 'p-n-p'),
  (443, 'origin', NULL, NULL, 'rus'),
  (444, 'u_ce_max', 250, 250, ''),
  (444, 'u_cb_max', 1, 1000, ''),
  (444, 'i_c_max', 0.05, 0.05, ''),
  (444, 'p_c_max', -60, 120, ''),
  (444, 'polarity', NULL, NULL, 'p-n-p'),
  (444, 'origin', NULL, NULL, 'rus'),
  (445, 'i_c_max', 0.15, 0.15, ''),
  (445, 'u_ce_max', 25, 80, ''),
  (445, 'u_cb_max', 40, 90, ''),
  (445, 'p_c_max', 0.35, 0.35, ''),
  (445, 'polarity', NULL, NULL, 'p-n-p'),
  (445, 'origin', NULL, NULL, 'rus'),
  (446, 'u_ce_max', 1, 75, ''),
  (446, 'u_cb_max', 1, 500, ''),
  (446, 'polarity', NULL, NULL, 'p-n-p'),
  (446, 'origin', NULL, NULL, 'rus'),
  (447, 'i_c_max', 1.5, 3, ''),
  (447, 'u_ce_max', 0.6, 60, ''),
  (447, 'u_cb_max', 50, 50, ''),
  (447, 'f_gr', 3000000, 3000000, ''),
  (447, 'polarity', NULL, NULL, 'p-n-p'),
  (447, 'origin', NULL, NULL, 'rus'),
  (448, 'u_ce_max', 1, 115, ''),
  (448, 'u_cb_max', 100, 100, ''),
  (448, 'i_c_max', 3, 6, ''),
  (448, 'polarity', NULL, NULL, 'p-n-p'),
  (448, 'origin', NULL, NULL, 'rus'),
  (449, 'i_c_max', 10, 15, ''),
  (449, 'u_ce_max', 25, 80, ''),
  (449, 'p_c_max', 40, 100, ''),
  (449, 'u_cb_max', 60, 100, ''),
  (449, 'polarity', NULL, NULL, 'p-n-p'),
  (449, 'origin', NULL, NULL, 'rus'),
  (450, 'i_c_max', 3, 3, ''),
  (450, 'u_ce_max', 0.35, 30, ''),
  (450, 'u_cb_max', 30, 45, ''),
  (450, 'p_c_max', 25, 25, ''),
  (450, 'polarity', NULL, NULL, 'p-n-p'),
  (450, 'origin', NULL, NULL, 'rus'),
  (451, 'u_cb_max', 45, 80, ''),
  (451, 'u_ce_max', 0, 60, ''),
  (451, 'i_c_max', 7.5, 7.5, ''),
  (451, 'p_c_max', 30, 30, ''),
  (451, 'h21e', 10, 150, ''),
  (451, 'f_gr', 1000000, 1000000, ''),
  (451, 'polarity', NULL, NULL, 'p-n-p'),
  (451, 'origin', NULL, NULL, 'rus'),
  (452, 'polarity', NULL, NULL, 'p-n-p'),
  (452, 'origin', NULL, NULL, 'rus');
ALTER TABLE `components` AUTO_INCREMENT = 453;
COMMIT;
