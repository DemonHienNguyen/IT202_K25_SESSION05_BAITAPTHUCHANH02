-- Tạo dữ liệu
CREATE DATABASE `BTTH02`;
USE `BTTH02`;

CREATE TABLE `Employees` (
	`EmpId` INT PRIMARY KEY AUTO_INCREMENT,
    `EmpName` VARCHAR(150) NOT NULL,
    `Salary` BIGINT NOT NULL,
    `DeptId` INT,
    `Phone` VARCHAR(11) UNIQUE NOT NULL
);

INSERT INTO `Employees`
VALUES
	(101, 'Nguyễn Thị Mai', 800, 1, '0901112233'),
    (102, 'Trần Văn Hùng', 400, 2, '0912223344'),
    (103, 'Lê Hoàng Phúc', 1500, 1, '0923334455'),
    (104, 'Nguyễn Tuấn Anh', 2500, 3, '0934445566'),
    (105, 'Phạm Trà My', 600, 2, '0945556677');

SELECT * FROM `employees`
WHERE `Salary` > 800;

SELECT * FROM `employees`
WHERE `Salary` BETWEEN 500 AND 1500;

SELECT * FROM `employees`
WHERE `DeptId` IN (1, 3);

SELECT * FROM `employees`
WHERE `EmpName` LIKE 'Nguyễn %';

SELECT `EmpId`, `EmpName`, `Salary`,
CASE
	WHEN `Salary` < 500 THEN 'Thực tập'
    WHEN `Salary` < 1000 THEN 'Nhân viên'
    WHEN `Salary` < 2000 THEN 'Trưởng nhóm'
    ELSE 'Quản lý'
END AS 'SalaryLevel'
FROM `employees`;

