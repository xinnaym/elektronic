# Электроника — справочник и поиск компонентов по характеристикам

Статический учебно-справочный сайт «Электроника» с модулем поиска электронных компонентов по их основным характеристикам на **PHP 7.4+** и **MySQL**.

## Особенности
- **Совместимость кодировок:** существующие `.html`-страницы сайта сохранены в `windows-1251`; база данных (`utf8mb4`), парсер и страница поиска [`search.php`](search.php) работают в `UTF-8`.
- **Семантика фильтрации (`match_mode`):**
  - `gte` — параметр компонента не менее указанного (`val_max >= x`);
  - `lte` — параметр компонента не более указанного (`val_min <= x`);
  - `overlap` — пересечение диапазонов (`val_min <= to AND val_max >= from`);
  - `within` — попадание в интервал (`val_min >= from AND val_max <= to`);
  - `exact` — точное совпадение (подтип, происхождение и т.п.).
- **Единицы измерения и поиск по маркировке:** числовые значения хранятся в базовых единицах СИ, форма поддерживает множители (`мА/А`, `Ом/кОм/МОм`, `пФ/нФ/мкФ` и др.), а поиск по названию учитывает двойники и транслитерацию (`КТ315` ↔ `kt315`, `1Н4007` ↔ `1N4007`, `Д814` ↔ `d814`).
- **SSR + AJAX:** [`search.php`](search.php) рендерит страницу на сервере и поддерживает обновление результатов без перезагрузки через `?fragment=1`.

## Структура проекта
- `index.html`, `teorie.html`, `praktik.html`, `help.html`, `sheme.html`, `arduino.html`, `tests.html`, `link.html` — основные разделы сайта (`windows-1251`).
- `search.php` — страница поиска компонентов (`UTF-8`).
- `config/db.example.php` — шаблон конфигурации подключения PDO (рабочий `config/db.php` исключён в `.gitignore`).
- `db/schema.sql` — схема таблиц (`component_types`, `component_attributes`, `components`, `component_values`).
- `db/seed_attributes.sql` — категории компонентов и анкеты их характеристик.
- `db/data.sql` — готовый дамп компонентов для импорта.
- `tools/import_help.php` — CLI-парсер и загрузчик (`--parse`, `--load`, `--dump`).
- `tools/test_all.php` — автотесты парсера, нормализации и целостности данных.
- `.htaccess` — запрет листинга и HTTP-доступа к `tools/`, `db/`, `config/`, а также к `*.sql`, `*.log`, `*.md`.

## Требования
- **PHP 7.4+** с расширением `pdo_mysql` (для парсера в CLI — `iconv`).
- **MySQL 5.7+ / 8.0+** или **MariaDB 10+** (`utf8mb4`).
- **Apache** с включённым `mod_rewrite` (для правил защиты в `.htaccess`).

## Установка и запуск
1. Скопируйте `config/db.example.php` в `config/db.php` и укажите параметры подключения к MySQL:
   ```php
   return [
       'host' => '127.0.0.1',
       'port' => 3306,
       'dbname' => 'elektronic',
       'user' => 'root',
       'pass' => '',
       'charset' => 'utf8mb4',
   ];
   ```
2. Создайте базу данных в MySQL:
   ```sql
   CREATE DATABASE IF NOT EXISTS elektronic CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
   ```
3. Импортируйте схему, справочник атрибутов и данные:
   ```bash
   mysql -u root --default-character-set=utf8mb4 elektronic < db/schema.sql
   mysql -u root --default-character-set=utf8mb4 elektronic < db/seed_attributes.sql
   mysql -u root --default-character-set=utf8mb4 elektronic < db/data.sql
   ```
4. Откройте сайт (например, `http://localhost/elektronic/search.php`).

## Парсер и тестирование (CLI)
Повторный парсинг HTML-таблиц из `help/` и генерация дампа:
```bash
php tools/import_help.php --parse
php tools/import_help.php --dump
```
Загрузка напрямую в БД (при наличии `pdo_mysql` в CLI):
```bash
php tools/import_help.php --load
```
Запуск автотестов:
```bash
php tools/test_all.php
```
