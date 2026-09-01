create database New_DB;

-- Create Student Marks Table
CREATE TABLE StudentMarks (
    RollNo INT PRIMARY KEY,
    Name VARCHAR(100) NOT NULL,
    Mark INT NOT NULL,
    Div VARCHAR(10) NOT NULL,
    avg INT )
;

-- Create Position/Post Table
CREATE TABLE Positions (
    PostID INT PRIMARY KEY,
    PostName VARCHAR(100) NOT NULL,
    BaseSalary DECIMAL(10, 2) NOT NULL
);

-- Create Employees Table
CREATE TABLE Employees (
    EmployeeID INT PRIMARY KEY,
    Name VARCHAR(100) NOT NULL,
    AccountNumber VARCHAR(20) NOT NULL UNIQUE,
    PostID INT NOT NULL,
    Salary DECIMAL(10, 2) NOT NULL,
    JoiningDate DATE NOT NULL,
    FOREIGN KEY (PostID) REFERENCES Positions(PostID)
);

-- Insert Position Data
INSERT INTO Positions (PostID, PostName, BaseSalary) VALUES
(1, 'Finance', 75000.00),
(2, 'Cyber Security', 95000.00),
(3, 'Graphic Designer', 65000.00);

-- Insert Employee Data
INSERT INTO Employees (EmployeeID, Name, AccountNumber, PostID, Salary, JoiningDate) VALUES
(1001, 'Ahmed Khan', 'ACC001001', 1, 75000.00, '2022-01-15'),
(1002, 'Fatima Ali', 'ACC001002', 2, 95000.00, '2021-03-20'),
(1003, 'Hassan Malik', 'ACC001003', 3, 65000.00, '2023-06-10'),
(1004, 'Zara Hussain', 'ACC001004', 1, 78000.00, '2022-09-05'),
(1005, 'Ibrahim Hassan', 'ACC001005', 2, 98000.00, '2020-11-12'),
(1006, 'Ayesha Raza', 'ACC001006', 3, 68000.00, '2023-02-28');

-- Query to retrieve Finance Employees
SELECT 
    E.EmployeeID,
    E.Name,
    E.AccountNumber,
    P.PostName,
    E.Salary,
    E.JoiningDate
FROM Employees E
JOIN Positions P ON E.PostID = P.PostID
WHERE P.PostName = 'Finance'
ORDER BY E.EmployeeID;
