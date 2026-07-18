CREATE DATABASE IF NOT EXISTS student_finance;
USE student_finance;

CREATE TABLE IF NOT EXISTS students (
  student_id INT PRIMARY KEY,
  full_name VARCHAR(100) NOT NULL,
  degree VARCHAR(60) NOT NULL,
  has_oncampus_job TINYINT(1) NOT NULL,
  monthly_income_base DECIMAL(10,2) NOT NULL
);

CREATE TABLE IF NOT EXISTS housing (
  apartment_id INT PRIMARY KEY,
  city VARCHAR(80) NOT NULL,
  bedrooms INT NOT NULL,
  roommates_count INT NOT NULL,
  total_rent DECIMAL(10,2) NOT NULL,
  rent_per_person DECIMAL(10,2) NOT NULL,
  utilities_base DECIMAL(10,2) NOT NULL
);

CREATE TABLE IF NOT EXISTS student_housing (
  student_id INT NOT NULL,
  apartment_id INT NOT NULL,
  move_in_date DATE NOT NULL,
  PRIMARY KEY (student_id),
  CONSTRAINT fk_sh_student FOREIGN KEY (student_id) REFERENCES students(student_id),
  CONSTRAINT fk_sh_housing FOREIGN KEY (apartment_id) REFERENCES housing(apartment_id)
);

CREATE TABLE IF NOT EXISTS income_monthly (
  student_id INT NOT NULL,
  month_start DATE NOT NULL,
  income_amount DECIMAL(10,2) NOT NULL,
  PRIMARY KEY (student_id, month_start),
  CONSTRAINT fk_inc_student FOREIGN KEY (student_id) REFERENCES students(student_id)
);

CREATE TABLE IF NOT EXISTS expenses_monthly (
  student_id INT NOT NULL,
  month_start DATE NOT NULL,
  rent DECIMAL(10,2) NOT NULL,
  utilities DECIMAL(10,2) NOT NULL,
  groceries DECIMAL(10,2) NOT NULL,
  transport DECIMAL(10,2) NOT NULL,
  entertainment DECIMAL(10,2) NOT NULL,
  misc DECIMAL(10,2) NOT NULL,
  PRIMARY KEY (student_id, month_start),
  CONSTRAINT fk_exp_student FOREIGN KEY (student_id) REFERENCES students(student_id)
);
