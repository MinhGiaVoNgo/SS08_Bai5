-- Tạo bảng employees
CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    department VARCHAR(50),
    salary NUMERIC(10,2),
    bonus NUMERIC(10,2) DEFAULT 0
);

-- Thêm dữ liệu mẫu
INSERT INTO employees (name, department, salary)
VALUES
    ('Nguyen Van A', 'HR', 4000),
    ('Tran Thi B', 'IT', 6000),
    ('Le Van C', 'Finance', 10500),
    ('Pham Thi D', 'IT', 8000),
    ('Do Van E', 'HR', 12000);

-- Thêm cột status để lưu trạng thái nhân viên
ALTER TABLE employees
ADD COLUMN status VARCHAR(20);

-- Tạo procedure update_employee_status
CREATE OR REPLACE PROCEDURE update_employee_status(
    IN p_emp_id INT,
    OUT p_status TEXT
)
LANGUAGE plpgsql
AS $$
DECLARE
    v_salary NUMERIC(10,2);
BEGIN
    -- Lấy lương của nhân viên
    SELECT salary
    INTO v_salary
    FROM employees
    WHERE id = p_emp_id;

    -- Kiểm tra nhân viên có tồn tại không
    IF NOT FOUND THEN
        RAISE EXCEPTION 'Employee not found';
    END IF;

    -- Xác định trạng thái dựa trên mức lương
    IF v_salary < 5000 THEN
        p_status := 'Junior';

    ELSIF v_salary BETWEEN 5000 AND 10000 THEN
        p_status := 'Mid-level';

    ELSE
        p_status := 'Senior';
    END IF;

    -- Cập nhật trạng thái vào bảng
    UPDATE employees
    SET status = p_status
    WHERE id = p_emp_id;
END;
$$;

-- Gọi procedure kiểm tra
CALL update_employee_status(1, NULL); -- Junior
CALL update_employee_status(2, NULL); -- Mid-level
CALL update_employee_status(3, NULL); -- Senior

-- Kiểm tra dữ liệu sau khi cập nhật
SELECT *
FROM employees
ORDER BY id;