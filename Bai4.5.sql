set search_path to luongnhanvien;
CREATE TABLE employees (
                           id INT PRIMARY KEY,
                           full_name VARCHAR(100),
                           department VARCHAR(50),
                           position VARCHAR(50),
                           salary INT,
                           bonus INT NULL,
                           join_year INT
);

INSERT INTO employees (id, full_name, department, position, salary, bonus, join_year) VALUES
(1, 'Nguyễn Văn Huy', 'IT', 'Developer', 18000000, 1000000, 2021),
(2, 'Trần Thị Mai', 'HR', 'Recruiter', 12000000, NULL, 2020),
(3, 'Lê Quốc Trung', 'IT', 'Tester', 15000000, 800000, 2023),
(4, 'Nguyễn Văn Huy', 'IT', 'Developer', 18000000, 1000000, 2021),
(5, 'Phạm Ngọc Hân', 'Finance', 'Accountant', 14000000, NULL, 2019),
(6, 'Bùi Thị Lan', 'HR', 'HR Manager', 20000000, 3000000, 2018),
(7, 'Đặng Hữu Tài', 'IT', 'Developer', 17000000, NULL, 2022);

--Xóa các bản ghi trùng nhau hoàn toàn về tên, phòng ban và vị trí
DELETE FROM employees
WHERE id NOT IN (
    SELECT MIN(id)
    FROM employees
    GROUP BY full_name, department, position
);

--Tăng 10% lương cho những nhân viên làm trong phòng IT có mức lương dưới 18,000,000
UPDATE employees
SET salary = salary * 1.10
WHERE department = 'IT' AND salary < 18000000;
--Đặt bonus = 500000 nếu bonus IS NULL
UPDATE employees
SET bonus = 500000
WHERE bonus IS NULL;
--Hiển thị danh sách nhân viên thuộc phòng IT hoặc HR, gia nhập sau năm 2020, tổng thu nhập > 15,000,000, lấy 3 nhân viên đầu tiên sắp xếp giảm dần tổng thu nhập
SELECT * FROM employees
WHERE department IN ('IT', 'HR')
  AND join_year > 2020
  AND (salary + bonus) > 15000000
ORDER BY (salary + bonus) DESC
LIMIT 3;
--Tìm nhân viên có tên bắt đầu bằng “Nguyễn” hoặc kết thúc bằng “Hân”
SELECT * FROM employees
WHERE full_name LIKE 'Nguyễn%' OR full_name LIKE '%Hân';
--Liệt kê các phòng ban duy nhất có ít nhất một nhân viên có bonus IS NOT NULL
SELECT DISTINCT department
FROM employees
WHERE bonus IS NOT NULL;
--Hiển thị nhân viên gia nhập từ 2019 đến 2022
SELECT * FROM employees
WHERE join_year BETWEEN 2019 AND 2022;