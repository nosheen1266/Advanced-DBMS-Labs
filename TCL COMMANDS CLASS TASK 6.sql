use NOSHEEN

select* from EMPLOYEE

-- ROLLBACK AND INSERT--
BEGIN TRANSACTION;

INSERT INTO EMPLOYEE (empid, empname, email)
VALUES (24, 'RAZA', 'raza@email.com');


SELECT * FROM EMPLOYEE;

ROLLBACK;

SELECT * FROM EMPLOYEE;

-- COMMIT AND INSERT--
BEGIN TRANSACTION;

INSERT INTO EMPLOYEE (empid, empname, email)
VALUES (24, 'RAZA', 'raza@email.com');


SELECT * FROM EMPLOYEE;

COMMIT


-- WITH SAVE POINT AND UPDATE (BOTH COMMIT AND ROLLBACK--
BEGIN TRANSACTION;

UPDATE EMPLOYEE SET empname = 'AMINA' WHERE empid = 6;
SAVE TRANSACTION P1;

UPDATE EMPLOYEE SET empname = ' Name' WHERE empid = 7;

ROLLBACK TRANSACTION P1;

COMMIT;

-- DELETE AND COMMIT
BEGIN TRANSACTION;

DELETE FROM EMPLOYEE WHERE empid = 23;

COMMIT;


-- ROLLBACK AND DELETE--
BEGIN TRANSACTION;

DELETE FROM EMPLOYEE WHERE empid = 3;

ROLLBACK;


-- PROCEDURE WITH ALL --

CREATE PROCEDURE ALL_OP_TCL
    @Action VARCHAR(10),
    @EmpID INT,
    @EmpName VARCHAR(100),
    @Email VARCHAR(100) 
AS
BEGIN

    BEGIN TRY
        BEGIN TRANSACTION;

        IF @Action = 'INSERT'
        BEGIN
            INSERT INTO EMPLOYEE (empid, empname, email)
            VALUES (@EmpID, @EmpName, @Email);
            
            SAVE TRANSACTION SPInsert; 
            PRINT 'Insert successfuL.';
        END

        ELSE IF @Action = 'UPDATE'
        BEGIN
            UPDATE EMPLOYEE 
            SET empname = @EmpName, email = @Email 
            WHERE empid = @EmpID;
            
            SAVE TRANSACTION SPUpdate;
            PRINT 'Update successful.';
        END

        ELSE IF @Action = 'DELETE'
        BEGIN
            DELETE FROM EMPLOYEE 
            WHERE empid = @EmpID;
            
            SAVE TRANSACTION SPDelete; 
            PRINT 'Delete successful.';
        END

        COMMIT TRANSACTION;

    END TRY
    BEGIN CATCH

            ROLLBACK TRANSACTION
            
        PRINT 'Operation failed. All changes rolled back.';
    END CATCH
END;

-- COMMITED
EXEC ALL_OP_TCL 'INSERT', 23, 'Hira', 'hira@mail.com';
-- ROLLBACK
EXEC ALL_OP_TCL 'INSERT', 24, 'Hira', 'hira@mail.com';

EXEC ALL_OP_TCL'UPDATE', 20, 'Hira', 'hira@mail.com';


EXEC ALL_OP_TCL'DELETE', 23;

