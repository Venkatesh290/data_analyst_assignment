-- Question 1: Find the revenue we got from each sales channel in a given year
-- Replace @year with actual year (e.g., 2021)
SELECT 
    sales_channel,
    SUM(amount) AS total_revenue
FROM clinic_sales
WHERE YEAR(datetime) = @year  -- Replace @year with 2021 or desired year
GROUP BY sales_channel
ORDER BY total_revenue DESC;


-- Question 2: Find top 10 most valuable customers for a given year
SELECT 
    cs.uid,
    c.name,
    c.mobile,
    SUM(cs.amount) AS total_spent
FROM clinic_sales cs
JOIN customer c ON cs.uid = c.uid
WHERE YEAR(cs.datetime) = @year  -- Replace @year with 2021 or desired year
GROUP BY cs.uid, c.name, c.mobile
ORDER BY total_spent DESC
LIMIT 10;


-- Question 3: Find month wise revenue, expense, profit, status for a given year
WITH monthly_revenue AS (
    SELECT 
        MONTH(datetime) AS month,
        SUM(amount) AS revenue
    FROM clinic_sales
    WHERE YEAR(datetime) = @year
    GROUP BY MONTH(datetime)
),
monthly_expense AS (
    SELECT 
        MONTH(datetime) AS month,
        SUM(amount) AS expense
    FROM expenses
    WHERE YEAR(datetime) = @year
    GROUP BY MONTH(datetime)
)
SELECT 
    COALESCE(mr.month, me.month) AS month,
    COALESCE(mr.revenue, 0) AS revenue,
    COALESCE(me.expense, 0) AS expense,
    COALESCE(mr.revenue, 0) - COALESCE(me.expense, 0) AS profit,
    CASE 
        WHEN COALESCE(mr.revenue, 0) - COALESCE(me.expense, 0) > 0 THEN 'profitable'
        ELSE 'not-profitable'
    END AS status
FROM monthly_revenue mr
FULL OUTER JOIN monthly_expense me ON mr.month = me.month
ORDER BY month;


-- Question 4: For each city find the most profitable clinic for a given month
-- Replace @year and @month with actual values
WITH clinic_profit AS (
    SELECT 
        cl.cid,
        cl.clinic_name,
        cl.city,
        COALESCE(SUM(cs.amount), 0) - COALESCE(SUM(e.amount), 0) AS profit
    FROM clinics cl
    LEFT JOIN clinic_sales cs ON cl.cid = cs.cid 
        AND YEAR(cs.datetime) = @year 
        AND MONTH(cs.datetime) = @month
    LEFT JOIN expenses e ON cl.cid = e.cid 
        AND YEAR(e.datetime) = @year 
        AND MONTH(e.datetime) = @month
    GROUP BY cl.cid, cl.clinic_name, cl.city
),
ranked_clinics AS (
    SELECT 
        cid,
        clinic_name,
        city,
        profit,
        RANK() OVER (PARTITION BY city ORDER BY profit DESC) AS rank_position
    FROM clinic_profit
)
SELECT 
    city,
    cid,
    clinic_name,
    profit
FROM ranked_clinics
WHERE rank_position = 1
ORDER BY city;


-- Question 5: For each state find the second least profitable clinic for a given month
WITH clinic_profit AS (
    SELECT 
        cl.cid,
        cl.clinic_name,
        cl.state,
        COALESCE(SUM(cs.amount), 0) - COALESCE(SUM(e.amount), 0) AS profit
    FROM clinics cl
    LEFT JOIN clinic_sales cs ON cl.cid = cs.cid 
        AND YEAR(cs.datetime) = @year 
        AND MONTH(cs.datetime) = @month
    LEFT JOIN expenses e ON cl.cid = e.cid 
        AND YEAR(e.datetime) = @year 
        AND MONTH(e.datetime) = @month
    GROUP BY cl.cid, cl.clinic_name, cl.state
),
ranked_clinics AS (
    SELECT 
        cid,
        clinic_name,
        state,
        profit,
        RANK() OVER (PARTITION BY state ORDER BY profit ASC) AS rank_position
    FROM clinic_profit
)
SELECT 
    state,
    cid,
    clinic_name,
    profit
FROM ranked_clinics
WHERE rank_position = 2
ORDER BY state;