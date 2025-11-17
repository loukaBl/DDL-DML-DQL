CREATE DATABASE EmployeeCheckpointDB
USE EmployeeCheckpointDB

-- Create Table Department
CREATE TABLE Department (
    Num_S INT PRIMARY KEY,
    Label VARCHAR(255),
    Manager_Name VARCHAR(255)
);
-- Create Table Employee
CREATE TABLE Employee (
    Num_E INT PRIMARY KEY,
    Name VARCHAR(255),
    Position VARCHAR(255),
    Salary DECIMAL(10, 2),
    Department_Num_S INT,
    FOREIGN KEY (Department_Num_S) REFERENCES Department(Num_S)
);
-- Create Table Project
CREATE TABLE Project (
    Num_P INT PRIMARY KEY,
    Title VARCHAR(255),
    Start_Date DATE,
    End_Date DATE,
    Department_Num_S INT,
    FOREIGN KEY (Department_Num_S) REFERENCES Department(Num_S)
);
-- Create Table Employee_Project
CREATE TABLE Employee_Project (
    Employee_Num_E INT,
    Project_Num_P INT,
    Role VARCHAR(255),
    PRIMARY KEY (Employee_Num_E, Project_Num_P),
    FOREIGN KEY (Employee_Num_E) REFERENCES Employee(Num_E),
    FOREIGN KEY (Project_Num_P) REFERENCES Project(Num_P)
);

--INSERT Statements
INSERT INTO Department (Num_S, Label, Manager_Name) VALUES
(1, 'IT', 'Alice Johnson'),
(2, 'HR', 'Bob Smith'),
(3, 'Marketing', 'Clara Bennett');


INSERT INTO Employee (Num_E, Name, Position, Salary, Department_Num_S) VALUES
(101, 'John Doe', 'Developer', 60000.00, 1),
(102, 'Jane Smith', 'Analyst', 55000.00, 2),
(103, 'Mike Brown', 'Designer', 50000.00, 3),
(104, 'Sarah Johnson', 'Data Scientist', 70000.00, 1),
(105, 'Emma Wilson', 'HR Specialist', 52000.00, 2);


INSERT INTO Project (Num_P, Title, Start_Date, End_Date, Department_Num_S) VALUES
(201, 'Website Redesign', '2024-01-15', '2024-06-30', 1),
(202, 'Employee Onboarding', '2024-03-01', '2024-09-01', 2),
(203, 'Market Research', '2024-02-01', '2024-07-31', 3),
(204, 'IT Infrastructure Setup', '2024-04-01', '2024-12-31', 1);


INSERT INTO Employee_Project (Employee_Num_E, Project_Num_P, Role) VALUES
(101, 201, 'Frontend Developer'),
(104, 201, 'Backend Developer'),
(102, 202, 'Trainer'),
(105, 202, 'Coordinator'),
(103, 203, 'Research Lead'),
(101, 204, 'Network Specialist');

--UPDATE Operation
UPDATE Employee_Project
SET Role = 'Full Stack Developer'
WHERE Employee_Num_E = 101;

--DELETE Operation
--Step 1
DELETE FROM Employee_Project
WHERE Employee_Num_E = 103;
--Step 2
DELETE FROM Employee
WHERE Num_E = 103;

--1. Employés affectés à plus d’un projet et nombre total de projets par employé

SELECT e.Name, COUNT(ep.Project_Num_P) AS Num_Projects
FROM Employee e
JOIN Employee_Project ep ON e.Num_E = ep.Employee_Num_E
GROUP BY e.Name
HAVING COUNT(ep.Project_Num_P) > 1;

--2. Liste des projets gérés par chaque département (avec label et nom du manager)

SELECT d.Label AS Department_Label, d.Manager_Name, p.Title AS Project_Title
FROM Department d
JOIN Project p ON d.Num_S = p.Department_Num_S
ORDER BY d.Label, p.Title;

--3. Employés travaillant sur "Website Redesign" et leur rôle

SELECT e.Name, ep.Role
FROM Employee e
JOIN Employee_Project ep ON e.Num_E = ep.Employee_Num_E
JOIN Project p ON ep.Project_Num_P = p.Num_P
WHERE p.Title = 'Website Redesign';

--4. Département avec le plus grand nombre d’employés

SELECT TOP 1
    d.Label,
    d.Manager_Name,
    COUNT(e.Num_E) AS Num_Employees
FROM Department d
JOIN Employee e ON d.Num_S = e.Department_Num_S
GROUP BY d.Label, d.Manager_Name
ORDER BY Num_Employees DESC;

--5. Employés (nom, poste) avec salaire > 60,000 incluant leur département

SELECT e.Name, e.Position, d.Label AS Department_Label
FROM Employee e
JOIN Department d ON e.Department_Num_S = d.Num_S
WHERE e.Salary > 60000;

--6. Nombre d’employés affectés à chaque projet, avec le titre du projet

SELECT p.Title AS Project_Title, COUNT(ep.Employee_Num_E) AS Num_Employees
FROM Project p
LEFT JOIN Employee_Project ep ON p.Num_P = ep.Project_Num_P
GROUP BY p.Num_P, p.Title
ORDER BY Num_Employees DESC, p.Title;

--7. Récapitulatif des rôles des employés sur les projets (nom, titre du projet, rôle)

SELECT e.Name, p.Title AS Project_Title, ep.Role
FROM Employee_Project ep
JOIN Employee e ON ep.Employee_Num_E = e.Num_E
JOIN Project p ON ep.Project_Num_P = p.Num_P
ORDER BY e.Name, p.Title;

--8. Dépense totale de salaire pour chaque département (avec label et manager)

SELECT d.Label AS Department_Label, d.Manager_Name, SUM(e.Salary) AS Total_Salary
FROM Department d
JOIN Employee e ON d.Num_S = e.Department_Num_S
GROUP BY d.Label, d.Manager_Name
ORDER BY Total_Salary DESC;