/* 1. KPI: total meal servings */
SELECT COUNT(*) AS total_servings
FROM attendance;

/* 2. KPI: unique students who took a meal */
SELECT COUNT(DISTINCT student_id) AS unique_students
FROM attendance;

/* 3. Meal-wise servings */
SELECT meal_type, COUNT(*) AS servings
FROM attendance
GROUP BY meal_type
ORDER BY servings DESC;

/* 4. Course-wise attendance */
SELECT course, COUNT(*) AS attendance_scans
FROM attendance
GROUP BY course
ORDER BY attendance_scans DESC;

/* 5. Daily trend */
SELECT service_date, COUNT(*) AS servings,
       COUNT(DISTINCT student_id) AS unique_students
FROM attendance
GROUP BY service_date
ORDER BY service_date;

/* 6. Student usage table */
SELECT s.student_code, s.course, s.active,
       COUNT(a.attendance_id) AS total_meals,
       COUNT(DISTINCT a.service_date) AS days_with_attendance
FROM students s
LEFT JOIN attendance a ON a.student_id = s.student_id
GROUP BY s.student_code, s.course, s.active
ORDER BY total_meals DESC;

/* 7. Filter example: one date and one meal */
SELECT COUNT(*) AS servings
FROM attendance
WHERE service_date = '2026-11-28'
  AND meal_type = 'Breakfast';
