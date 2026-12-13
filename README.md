# cohort-retention-analysis
Cohort analysis of user retention: promo vs organic users (SQL, DBeaver, Google Sheets)
🎥 [Відеопрезентація проєкту (Loom)]([https://www.loom.com/share/e75c73aeaf9c46bd8aebee41b6f50651](https://www.loom.com/share/e75c73aeaf9c46bd8aebee41b6f50651))
📊 [Google Sheet з когортними таблицями]([https://docs.google.com/spreadsheets/d/1kFQJOKqikA72rh2_Dd1kq8hWY54MSUfu08NljVWTAbA/edit?gid=1683277719#gid=1683277719](https://docs.google.com/spreadsheets/d/1kFQJOKqikA72rh2_Dd1kq8hWY54MSUfu08NljVWTAbA/edit)
Аналіз утримання користувачів за когортами: порівняння промо та органічних користувачів.

## Бізнес-задача
Як змінюється утримання користувачів протягом перших місяців
після реєстрації і чим відрізняються користувачі, залучені
через промо, від органічних?

## Дані
- `cohort_users_raw`: користувачі (дата реєстрації, канал, промо-прапорець)
- `cohort_events_raw`: події користувачів (тип, дата, дохід)
- Період спостереження: січень-червень 2025
- Особливість: дати в текстовому форматі з різними розділювачами
  та форматом року, а також тестові події й NULL-значення

## Інструменти
PostgreSQL, DBeaver, Google Sheets (зведені таблиці,
умовне форматування, слайсер)

## Що зроблено
1. **SQL: очищення дат.** Привела дати з різних форматів до єдиного
   за допомогою CASE, regexp, replace, split_part, to_date.
2. **SQL: когорти.** Об'єднала користувачів і події через JOIN,
   розрахувала cohort_month і month_offset, відфільтрувала
   NULL та test_event.
3. **SQL: агрегація.** COUNT(DISTINCT user_id) за промо-прапорцем,
   когортою і місяцем зсуву.
4. **Google Sheets.** Побудувала когортні таблиці (кількість
   користувачів і Retention Rate), градієнтне форматування,
   слайсер за promo_signup_flag.

## Структура репозиторію
- `sql/`: SQL-запит
- `data/`: результат запиту
- `screenshots/`: скріншоти таблиць
