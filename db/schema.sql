-- Схема базы данных для поиска компонентов (MySQL 5.7+ / 8.0+ / MariaDB 10+)
SET NAMES utf8mb4;

CREATE TABLE IF NOT EXISTS `component_types` (
  `id` INT UNSIGNED NOT NULL AUTO_INCREMENT,
  `slug` VARCHAR(64) NOT NULL,
  `name_ru` VARCHAR(128) NOT NULL,
  `has_specs` TINYINT(1) NOT NULL DEFAULT 1,
  `notice_ru` VARCHAR(255) NOT NULL DEFAULT '',
  `sort_order` INT NOT NULL DEFAULT 0,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uq_slug` (`slug`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS `component_attributes` (
  `id` INT UNSIGNED NOT NULL AUTO_INCREMENT,
  `type_id` INT UNSIGNED NOT NULL,
  `attr_key` VARCHAR(64) NOT NULL,
  `label_ru` VARCHAR(128) NOT NULL,
  `unit` VARCHAR(32) NOT NULL DEFAULT '',
  `unit_multipliers_json` TEXT NULL,
  `input_type` ENUM('text', 'select', 'gte', 'lte', 'overlap', 'within') NOT NULL,
  `match_mode` ENUM('gte', 'lte', 'within', 'overlap', 'exact') NOT NULL,
  `options_json` TEXT NULL,
  `placeholder` VARCHAR(128) NOT NULL DEFAULT '',
  `sort_order` INT NOT NULL DEFAULT 0,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uq_type_attr` (`type_id`, `attr_key`),
  CONSTRAINT `fk_attr_type` FOREIGN KEY (`type_id`) REFERENCES `component_types` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS `components` (
  `id` INT UNSIGNED NOT NULL AUTO_INCREMENT,
  `type_id` INT UNSIGNED NOT NULL,
  `name` VARCHAR(191) NOT NULL,
  `name_norm` VARCHAR(191) NOT NULL,
  `name_translit` VARCHAR(191) NOT NULL,
  `subtype` VARCHAR(64) NOT NULL DEFAULT '',
  `origin` VARCHAR(32) NOT NULL DEFAULT '',
  `page_url` VARCHAR(255) NOT NULL,
  `anchor` VARCHAR(64) NOT NULL DEFAULT '',
  `summary` VARCHAR(512) NOT NULL DEFAULT '',
  PRIMARY KEY (`id`),
  UNIQUE KEY `uq_page_name` (`page_url`, `name`),
  KEY `idx_type_name` (`type_id`, `name_norm`),
  KEY `idx_type_translit` (`type_id`, `name_translit`),
  KEY `idx_type_sub` (`type_id`, `subtype`),
  CONSTRAINT `fk_comp_type` FOREIGN KEY (`type_id`) REFERENCES `component_types` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS `component_values` (
  `id` INT UNSIGNED NOT NULL AUTO_INCREMENT,
  `component_id` INT UNSIGNED NOT NULL,
  `attr_key` VARCHAR(64) NOT NULL,
  `val_num_min` DOUBLE NULL DEFAULT NULL,
  `val_num_max` DOUBLE NULL DEFAULT NULL,
  `val_text` VARCHAR(128) NOT NULL DEFAULT '',
  PRIMARY KEY (`id`),
  UNIQUE KEY `uq_comp_attr_val` (`component_id`, `attr_key`, `val_text`(64)),
  KEY `idx_num` (`attr_key`, `val_num_min`, `val_num_max`, `component_id`),
  KEY `idx_txt` (`attr_key`, `val_text`(32), `component_id`),
  CONSTRAINT `fk_val_comp` FOREIGN KEY (`component_id`) REFERENCES `components` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
