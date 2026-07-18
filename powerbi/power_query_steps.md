# Power Query (Get Data -> MySQL)
1) Get Data -> MySQL database
2) Server: localhost
3) Database: student_finance
4) Select view: student_finance v_student_monthly_finance
5) Ensure month_start is Date type

Optional:
- Create a 'Month' column: Date.ToText([month_start], "yyyy-MM") in Power Query
