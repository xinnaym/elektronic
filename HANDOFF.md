# Handoff: Поиск компонентов по характеристикам (PHP 7.4+ / MySQL)

Этот файл подготовлен для быстрого ввода новой сессии в контекст проекта.

## 0. Исходное ТЗ пользователя
- Реализовать поиск компонентов по их основным характеристикам.
- Сделать это отдельной вкладкой (страницей), где есть выпадающее меню с выбором типа компонента (резистор, транзистор, конденсатор и т.п.).
- В зависимости от выбранного типа компонента на странице появляется форма с характеристиками для выбранного типа.
- После ввода характеристик и нажатия на кнопку «Поиск» должен отобразиться список подходящих компонентов в стиле страницы `help.html` («Справочники»).
- Характеристики из HTML-таблиц в `help/` вынести в БД MySQL; всё должно работать на PHP 7+ (OpenServer) максимально оптимизированно и быстро.
- **Кодировку существующих `.html`-файлов (`windows-1251`) не менять.**

## 1. Контекст и расположение
- **Проект:** статический учебно-справочный сайт «Электроника» (568 `.html` страниц в кодировке **`windows-1251`**).
- **Текущая директория:** `C:\OSPanel\domains\localhost\elektronic` (URL в OpenServer: `http://localhost/elektronic/`).
- **Стек OpenServer:** PHP 7.4+ (`C:\OSPanel\modules\php\PHP_7.4\php.exe`), MySQL (`127.0.0.1:3306`, по умолчанию `root` / пустой пароль).
- **Критическое ограничение:** кодировку существующих `.html`-файлов (`windows-1251`) **не менять**. Новая БД, `search.php` и парсер работают в `UTF-8` / `utf8mb4`.

## 2. Что уже сделано и проверено
1. **Схема БД и конфигурация:**
   - `db/schema.sql` — таблицы `component_types`, `component_attributes` (с `match_mode`: `gte`, `lte`, `overlap`, `within`, `exact` и множителями СИ), `components` (`name_norm`, `name_translit`, `page_url`, `anchor`), `component_values` (с индексами `idx_num`, `idx_txt`).
   - `db/seed_attributes.sql` — анкеты характеристик категорий.
   - `config/db.example.php` и `config/db.php` — конфиг PDO (`utf8mb4`, `PDO::ATTR_EMULATE_PREPARES => false`).
2. **Двухэтапный парсер `help/` и дамп:**
   - `tools/lib/normalizer.php`, `tools/lib/html_parser.php`, `tools/import_help.php` (`--parse`, `--load`, `--dump`).
   - В CLI OpenServer PHP 7.4 нет `mbstring` по умолчанию, поэтому используется `iconv` и `utf8_lower()`.
   - Из `help.html` (175 ссылок, 13 обзорных/пустых пропущено) извлечено **243 компонента/модификации** в `tools/out/parsed.json` и сгенерирован готовый дамп **`db/data.sql`** (`SET NAMES utf8mb4;`).
3. **Интерфейс и навигация:**
   - `search.php` — единый серверный рендер формы и результатов + AJAX-фрагменты (`?fragment=1`), допуск `1e-9` для `DOUBLE`, группировка модификаций по `page_url`, счётчик страниц, уведомление о компонентах без данных по фильтру.
   - `style.css` — добавлены стили поиска.
   - В 8 корневых `.html`-файлов (`index.html`, `teorie.html`, `praktik.html`, `help.html`, `sheme.html`, `arduino.html`, `tests.html`, `link.html`) бинарно-безопасно добавлена вкладка `Поиск` (`search.php`).
   - `.htaccess` — запрет листинга и доступа к `tools/`, `db/`, `config/`, `*.sql`.
4. **Автопроверки (выполнены до переноса папки):**
   - `php -l` на всех 7 PHP-файлах — **0 ошибок**.
   - `php tools/test_all.php` — **30 / 30 тестов пройдено** (`Total failures: 0`).

## 3. Что осталось сделать в этой сессии
1. **Проверить, что OpenServer запущен** (порты `3306` и `80`).
2. **Развернуть БД `elektronic` в MySQL:**
   ```sql
   CREATE DATABASE IF NOT EXISTS elektronic CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
   ```
   Импортировать `db/schema.sql`, `db/seed_attributes.sql`, `db/data.sql` (или после `schema.sql` и `seed_attributes.sql` выполнить `php tools/import_help.php --load`).
3. **Проверить на живом сервере:**
   - `http://localhost/elektronic/search.php` — переключение типов компонентов, поиск по диапазонам с множителями (`мА/А`, `Ом/кОм/МОм`, `пФ/нФ/мкФ`), поиск по имени (`КТ315` и `kt315`, `1Н4007` и `1N4007`), AJAX `?fragment=1` и без JS, переходы по ссылкам в `help/`.
   - Безопасность: запрос к `http://localhost/elektronic/db/schema.sql` должен отдавать `403 Forbidden`.
   - Повторный прогон `php tools/test_all.php`.
4. **Уборка (по согласованию с пользователем):** удалить временные `search.html`, `PLAN.md`, `REVIEW.md`, `HANDOFF.md`.
