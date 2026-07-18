USE student_finance;

CREATE OR REPLACE VIEW v_student_monthly_finance AS
SELECT
  s.student_id,
  s.full_name,
  s.degree,
  s.has_oncampus_job,
  sh.apartment_id,
  h.city,
  h.bedrooms,
  h.roommates_count,
  i.month_start,

  i.income_amount AS income,

  e.rent,
  e.utilities,
  e.groceries,
  e.transport,
  e.entertainment,
  e.misc,

  (e.rent + e.utilities + e.groceries + e.transport + e.entertainment + e.misc) AS total_expense,
  (i.income_amount - (e.rent + e.utilities + e.groceries + e.transport + e.entertainment + e.misc)) AS savings

FROM students s
JOIN student_housing sh ON sh.student_id = s.student_id
JOIN housing h ON h.apartment_id = sh.apartment_id
JOIN income_monthly i ON i.student_id = s.student_id
JOIN expenses_monthly e ON e.student_id = s.student_id AND e.month_start = i.month_start;
