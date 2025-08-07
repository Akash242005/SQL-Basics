-- STEP 1: Use your database
USE joinsexample;

-- STEP 2: Disable safe update mode
SET SQL_SAFE_UPDATES = 0;

-- STEP 3: Create both tables
CREATE TABLE IF NOT EXISTS basicJoin1(
    id INT,
    studentName VARCHAR(100),
    gender VARCHAR(100)
);

CREATE TABLE IF NOT EXISTS basicJoin2(
    id INT,
    jobRole VARCHAR(100),
    company VARCHAR(100)
);

-- STEP 4: Insert data into both tables
INSERT INTO basicJoin1(id, studentName, gender)
VALUES
(1, "Akash", "Male"),
(2, "Praveen", "Male"),
(3, "Nithin", "Male"),
(4, "Harish", "Male"),
(5, "Kumar", "Male"),
(9, "Ganapathi", "Male");

INSERT INTO basicJoin2(id, jobRole, company)
VALUES
(1,"WEB DEVELOPER","TCS"),
(2,"SDE","Zoho"),
(3,"DevOps Engineer","Wipro"),
(4,"ML Engineer","CTS"),
(5,"AI Developer","Google");

-- STEP 5: Update (NOW it's valid)
UPDATE basicJoin1 SET gender = "MALE" WHERE id = 2;

-- STEP 6: Join query test
SELECT b1.*, b2.jobRole, b2.company 
FROM basicJoin1 b1
INNER JOIN basicJoin2 b2 ON b1.id = b2.id;

-- STEP 7: Create getAllDataBase procedure
DELIMITER //

CREATE PROCEDURE getAllDataBase()
BEGIN
    SELECT * FROM basicJoin1;
END //

DELIMITER ;

-- STEP 8: Create getJoins procedure
DELIMITER //

CREATE PROCEDURE getJoins()
BEGIN
    SELECT b1.*, b2.jobRole, b2.company 
    FROM basicJoin1 b1
    INNER JOIN basicJoin2 b2 ON b1.id = b2.id;
END //

DELIMITER ;

-- STEP 9: Create getJoins2 procedure with input
DELIMITER //

CREATE PROCEDURE getJoins2(IN Student_id INT) 
BEGIN
    SELECT * FROM basicJoin2 
    WHERE id = Student_id;
END //

DELIMITER ;

-- STEP 10: Call procedures
CALL getJoins();
CALL getAllDataBase();
CALL getJoins2(1);
