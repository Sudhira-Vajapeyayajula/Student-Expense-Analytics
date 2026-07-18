USE student_finance;

-- A) Avg savings: job vs no job
SELECT
  has_oncampus_job,
  ROUND(AVG(savings), 2) AS avg_savings
FROM v_student_monthly_finance
GROUP BY has_oncampus_job;

-- B) Top 10 overspending months (negative savings)
SELECT full_name, month_start, income, total_expense, savings
FROM v_student_monthly_finance
WHERE savings < 0
ORDER BY savings ASC
LIMIT 10;

-- C) Category totals overall
SELECT
  ROUND(SUM(rent),2) AS rent_total,
  ROUND(SUM(utilities),2) AS utilities_total,
  ROUND(SUM(groceries),2) AS groceries_total,
  ROUND(SUM(transport),2) AS transport_total,
  ROUND(SUM(entertainment),2) AS entertainment_total,
  ROUND(SUM(misc),2) AS misc_total
FROM v_student_monthly_finance;

-- D) Roommates vs cost/savings
SELECT
  roommates_count,
  ROUND(AVG(rent), 2) AS avg_rent_per_person,
  ROUND(AVG(total_expense), 2) AS avg_total_expense,
  ROUND(AVG(savings), 2) AS avg_savings
FROM v_student_monthly_finance
GROUP BY roommates_count
ORDER BY roommates_count;
