/* Hostel Mess Dashboard - SQL Server schema */
CREATE TABLE students (
    student_id INT PRIMARY KEY,
    student_code VARCHAR(20) NOT NULL UNIQUE,
    course VARCHAR(50) NOT NULL,
    active BIT NOT NULL
);

CREATE TABLE attendance (
    attendance_id INT PRIMARY KEY,
    student_id INT NOT NULL,
    student_code VARCHAR(20) NOT NULL,
    course VARCHAR(50) NOT NULL,
    meal_type VARCHAR(30) NOT NULL,
    service_date DATE NOT NULL,
    scanned_at DATETIME2 NOT NULL,
    scan_hour INT NOT NULL,
    CONSTRAINT fk_attendance_student FOREIGN KEY (student_id) REFERENCES students(student_id)
);

CREATE TABLE daily_meal_summary (
    service_date DATE NOT NULL,
    meal_type VARCHAR(30) NOT NULL,
    total_servings INT NOT NULL,
    unique_students INT NOT NULL,
    PRIMARY KEY (service_date, meal_type)
);

CREATE TABLE student_meal_summary (
    student_id INT PRIMARY KEY,
    student_code VARCHAR(20) NOT NULL,
    course VARCHAR(50) NOT NULL,
    active BIT NOT NULL,
    total_meals INT NOT NULL,
    days_with_attendance INT NOT NULL,
    CONSTRAINT fk_summary_student FOREIGN KEY (student_id) REFERENCES students(student_id)
);

CREATE INDEX ix_attendance_date_meal ON attendance(service_date, meal_type);
CREATE INDEX ix_attendance_course ON attendance(course);
