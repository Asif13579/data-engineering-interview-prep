with login_groups as (SELECT user_id,login_date,login_date-(row_number()over(PARTITION BY user_id order by login_date))::Integer as streak_group
from practice.user_logins),
streak_counts as (select user_id,streak_group, count(*) as streak_length
from login_groups group by 1,2)
select user_id,max(streak_length) as longest_streak from streak_counts
group by 1 order by 1;
-- INNER JOIN practice.user_logins c on a.user_id=c.user_id+2 and a.login_date=c.login_date;
-- SELECT * FROM practice.user_logins as a1 INNER JOIN practice.user_logins as b1
-- a1.login_date=b1.login_date and a1.user_id=b1.user_id;
-- CREATE TABLE practice.user_logins (
--     user_id INTEGER,
--     login_date DATE
-- );

-- INSERT INTO practice.user_logins (user_id, login_date)
-- VALUES
-- (101, '2026-12-01'),
-- (101, '2026-12-02'),
-- (101, '2026-12-03'),
-- (101, '2026-12-05'),
-- (101, '2026-12-06'),
-- (102, '2026-12-01'),
-- (102, '2026-12-03'),
-- (102, '2026-12-04'),
-- (102, '2026-12-05');

User_Logins

| user_id | login_date |
|---|---|
| 101 | 2026-12-01 |
| 101 | 2026-12-02 |
| 101 | 2026-12-03 |
| 101 | 2026-12-05 |
| 101 | 2026-12-06 |
| 102 | 2026-12-01 |
| 102 | 2026-12-03 |
| 102 | 2026-12-04 |
| 102 | 2026-12-05 |

Your task:

Write a SQL query to find the longest consecutive login streak for each user.

Expected output:

| user_id | longest_streak |
|---|---|
| 101 | 3 |
| 102 | 3 |


WITH login_groups AS (
    SELECT
        user_id,
        login_date,
        login_date - (
            ROW_NUMBER() OVER (
                PARTITION BY user_id
                ORDER BY login_date
            )
        )::INTEGER AS streak_group
    FROM user_logins
),

streak_counts AS (
    SELECT
        user_id,
        streak_group,
        COUNT(*) AS streak_length
    FROM login_groups
    GROUP BY user_id, streak_group
)

SELECT
    user_id,
    MAX(streak_length) AS longest_streak
FROM streak_counts
GROUP BY user_id
ORDER BY user_id;