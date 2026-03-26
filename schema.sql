-- =========================================
-- 1. DEPARTMENT TABLE
-- =========================================
CREATE TABLE Department (
    Num_S INT PRIMARY KEY,
    Label VARCHAR(255) NOT NULL,
    Manager_Name VARCHAR(255) NOT NULL
);

-- =========================================
-- 2. EMPLOYEE TABLE
-- =========================================
CREATE TABLE Employee (
    Num_E INT PRIMARY KEY,
    Name VARCHAR(255) NOT NULL,
    Position VARCHAR(255),
    Salary DECIMAL(10,2) CHECK (Salary >= 0),
    Department_Num_S INT,

    CONSTRAINT FK_Employee_Department
    FOREIGN KEY (Department_Num_S)
    REFERENCES Department(Num_S)
    ON DELETE SET NULL
    ON UPDATE CASCADE
);

-- =========================================
-- 3. PROJECT TABLE
-- =========================================
CREATE TABLE Project (
    Num_P INT PRIMARY KEY,
    Title VARCHAR(255) NOT NULL,
    Start_Date DATE,
    End_Date DATE,
    Department_Num_S INT,

    CONSTRAINT FK_Project_Department
    FOREIGN KEY (Department_Num_S)
    REFERENCES Department(Num_S)
    ON DELETE SET NULL
    ON UPDATE CASCADE,

    CONSTRAINT CHK_Project_Dates
    CHECK (End_Date IS NULL OR End_Date >= Start_Date)
);

-- =========================================
-- 4. EMPLOYEE_PROJECT TABLE
-- (RESOLVES MANY-TO-MANY RELATIONSHIP)
-- =========================================
CREATE TABLE Employee_Project (
    Employee_Num_E INT,
    Project_Num_P INT,
    Role VARCHAR(255) NOT NULL,

    CONSTRAINT PK_Employee_Project
    PRIMARY KEY (Employee_Num_E, Project_Num_P),

    CONSTRAINT FK_EP_Employee
    FOREIGN KEY (Employee_Num_E)
    REFERENCES Employee(Num_E)
    ON DELETE CASCADE
    ON UPDATE CASCADE,

    CONSTRAINT FK_EP_Project
    FOREIGN KEY (Project_Num_P)
    REFERENCES Project(Num_P)
    ON DELETE CASCADE
    ON UPDATE CASCADE
);