WITH users_clean AS (
    SELECT
        user_id,
        promo_signup_flag,
        signup_datetime,
        CASE
            -- день-місяць-рік (4 цифри)
            WHEN regexp_replace(replace(replace(split_part(trim(signup_datetime), ' ', 1), '.', '-'), '/', '-'), 'T.*$', '')
                 ~ '^\d{1,2}-\d{1,2}-\d{4}$'
                THEN to_date(regexp_replace(replace(replace(split_part(trim(signup_datetime), ' ', 1), '.', '-'), '/', '-'), 'T.*$', ''), 'DD-MM-YYYY')
            -- день-місяць-рік (2 цифри)
            WHEN regexp_replace(replace(replace(split_part(trim(signup_datetime), ' ', 1), '.', '-'), '/', '-'), 'T.*$', '')
                 ~ '^\d{1,2}-\d{1,2}-\d{2}$'
                THEN to_date(regexp_replace(replace(replace(split_part(trim(signup_datetime), ' ', 1), '.', '-'), '/', '-'), 'T.*$', ''), 'DD-MM-YY')
            -- рік-місяць-день
            WHEN regexp_replace(replace(replace(split_part(trim(signup_datetime), ' ', 1), '.', '-'), '/', '-'), 'T.*$', '')
                 ~ '^\d{4}-\d{1,2}-\d{1,2}$'
                THEN to_date(regexp_replace(replace(replace(split_part(trim(signup_datetime), ' ', 1), '.', '-'), '/', '-'), 'T.*$', ''), 'YYYY-MM-DD')
            ELSE NULL
        END::timestamp AS signup_dt
    FROM cohort_users_raw
),
events_clean AS (
    SELECT
        user_id,
        event_type,
        revenue,
        event_datetime,
        CASE
            WHEN regexp_replace(replace(replace(split_part(trim(event_datetime), ' ', 1), '.', '-'), '/', '-'), 'T.*$', '')
                 ~ '^\d{1,2}-\d{1,2}-\d{4}$'
                THEN to_date(regexp_replace(replace(replace(split_part(trim(event_datetime), ' ', 1), '.', '-'), '/', '-'), 'T.*$', ''), 'DD-MM-YYYY')
            WHEN regexp_replace(replace(replace(split_part(trim(event_datetime), ' ', 1), '.', '-'), '/', '-'), 'T.*$', '')
                 ~ '^\d{1,2}-\d{1,2}-\d{2}$'
                THEN to_date(regexp_replace(replace(replace(split_part(trim(event_datetime), ' ', 1), '.', '-'), '/', '-'), 'T.*$', ''), 'DD-MM-YY')
            WHEN regexp_replace(replace(replace(split_part(trim(event_datetime), ' ', 1), '.', '-'), '/', '-'), 'T.*$', '')
                 ~ '^\d{4}-\d{1,2}-\d{1,2}$'
                THEN to_date(regexp_replace(replace(replace(split_part(trim(event_datetime), ' ', 1), '.', '-'), '/', '-'), 'T.*$', ''), 'YYYY-MM-DD')
            ELSE NULL
        END::timestamp AS event_dt
    FROM cohort_events_raw
),
joined AS (
    SELECT
        u.user_id,
        u.promo_signup_flag,
        date_trunc('month', u.signup_dt)::date AS cohort_month,
        date_trunc('month', e.event_dt)::date  AS activity_month,
        (EXTRACT(YEAR  FROM e.event_dt) - EXTRACT(YEAR  FROM u.signup_dt)) * 12
        + (EXTRACT(MONTH FROM e.event_dt) - EXTRACT(MONTH FROM u.signup_dt)) AS month_offset
    FROM users_clean u
    JOIN events_clean e
        ON u.user_id = e.user_id
    WHERE u.signup_dt IS NOT NULL
      AND e.event_dt  IS NOT NULL
      AND e.event_type IS NOT NULL
      AND e.event_type <> 'test_event'
)
SELECT
    promo_signup_flag,
    cohort_month,
    month_offset::int AS month_offset,
    COUNT(DISTINCT user_id) AS users_total
FROM joined
WHERE activity_month BETWEEN DATE '2025-01-01' AND DATE '2025-06-01'
GROUP BY promo_signup_flag, cohort_month, month_offset
ORDER BY promo_signup_flag, cohort_month, month_offset;