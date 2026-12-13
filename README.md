# cohort-retention-analysis
Cohort analysis of user retention: promo vs organic users (SQL, DBeaver, Google Sheets)
🎥 [Відеопрезентація проєкту (Loom)]([https://www.loom.com/share/e75c73aeaf9c46bd8aebee41b6f50651](https://www.loom.com/share/e75c73aeaf9c46bd8aebee41b6f50651))
📊 [Google Sheet з когортними таблицями]([https://docs.google.com/spreadsheets/d/1kFQJOKqikA72rh2_Dd1kq8hWY54MSUfu08NljVWTAbA/edit?gid=1683277719#gid=1683277719](https://docs.google.com/spreadsheets/d/1kFQJOKqikA72rh2_Dd1kq8hWY54MSUfu08NljVWTAbA/edit)
Аналіз утримання користувачів за когортами: порівняння промо та органічних користувачів.

## Business Problem
How does user retention change during the first months after sign-up, and how do users acquired through promotions differ from organic users?

## Data
- `cohort_users_raw`: users (sign-up date, channel, promo flag)
- `cohort_events_raw`: user events (type, date, revenue)
- Observation period: January-June 2025
- Specifics: dates stored as text with different delimiters and year formats, plus test events and NULL values

## Tools
PostgreSQL, DBeaver, Google Sheets (pivot tables, conditional formatting, slicer)

## What I Did
1. **SQL: date cleaning.** Converted dates from multiple formats into a single one using CASE, regexp, replace, split_part, and to_date.
2. **SQL: cohorts.** Joined users and events with JOIN, calculated `cohort_month` and `month_offset`, and filtered out NULLs and `test_event` records.
3. **SQL: aggregation.** Used COUNT(DISTINCT user_id) grouped by promo flag, cohort, and month offset.
4. **Google Sheets.** Built cohort tables (user counts and Retention Rate), applied gradient formatting, and added a slicer on `promo_signup_flag`.

## Repository Structure
- `sql/`: SQL query
- `data/`: query output
- `screenshots/`: screenshots of the tables
