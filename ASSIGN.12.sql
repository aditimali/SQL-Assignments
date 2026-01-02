CREATE TABLE Emp_EH (
    EmpID INT PRIMARY KEY,
    EmpName VARCHAR(100),
    EmailAddress VARCHAR(100)
);

DELIMITER $$
USE classicmodels$$
CREATE PROCEDURE Insert_Employee_EH1 ()

BEGIN
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        -- error handling block
        SELECT 'Error occurred' AS Message;
    END;

    -- Insert statement
    INSERT INTO Emp_EH (EmpID, EmpName, EmailAddress)
    VALUES (p_EmpID, p_EmpName, p_EmailAddress);

    -- Success message
    SELECT 'Employee inserted successfully' AS Message;
END;$$

DELIMITER ;

select * from Emp_EH;
