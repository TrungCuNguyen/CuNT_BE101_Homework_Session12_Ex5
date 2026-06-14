CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    name VARCHAR(50),
    position VARCHAR(50)
);

CREATE TABLE employee_log (
    log_id SERIAL PRIMARY KEY,
    emp_name VARCHAR(50),
    action_time TIMESTAMP
);

CREATE OR REPLACE FUNCTION fn_write_log()
RETURNS TRIGGER AS
$$
BEGIN
    INSERT INTO employee_log(emp_name, action_time)
    VALUES (NEW.name, CURRENT_TIMESTAMP);
    RETURN NEW;
END;
$$ LANGUAGE plpgsql;


CREATE TRIGGER trg_write_log
AFTER UPDATE ON employees
FOR EACH ROW
EXECUTE FUNCTION fn_write_log();

INSERT INTO employees (name, position) VALUES
('Nguyen Van A', 'developer'),
('Tran Thi B', 'tester'),
('Le Van C', 'tester'),
('Pham Thi D', 'tester'),
('Hoang Van E','project manager');
 
 UPDATE employees
 SET position = 'tech lead'
 WHERE emp_id = 1;


