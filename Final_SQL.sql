
-- Virginia Historic Sites Data Warehouse Schema
-- Create Database
CREATE DATABASE IF NOT EXISTS Haunted_Virginia;

-- Use the Database
USE Haunted_Virginia;

-- Drop tables if they exist 
DROP TABLE IF EXISTS Fact_HistoricSites;
DROP TABLE IF EXISTS Dim_Legend;
DROP TABLE IF EXISTS Dim_Building;
DROP TABLE IF EXISTS Dim_Time;
DROP TABLE IF EXISTS Dim_Status;
DROP TABLE IF EXISTS Dim_Location;

-- DIMENSION TABLES

-- Location Dimension
CREATE TABLE Dim_Location (
    LocationID INT PRIMARY KEY,
    State VARCHAR(50) NOT NULL,
    County VARCHAR(100),
    City VARCHAR(100)
);

-- Status Dimension
CREATE TABLE Dim_Status (
    StatusID INT PRIMARY KEY,
    Status VARCHAR(50),
    Significance_Flag1 VARCHAR(100),
    Significance_Flag2 VARCHAR(100),
    Significance_Flag3 VARCHAR(100),
    Significance_Flag4 VARCHAR(100),
    Significance_Flag5 VARCHAR(100),
    Significance_Flag6 VARCHAR(100),
    Significance_Flag7 VARCHAR(100),
    Significance_Flag8 VARCHAR(100)
);

-- Time Dimension
CREATE TABLE Dim_Time (
    TimeID INT PRIMARY KEY,
    ListedYear VARCHAR(4),
    NHLYear VARCHAR(4)
);

-- Building Dimension
CREATE TABLE Dim_Building (
    BuildingID INT PRIMARY KEY,
    Property_Name VARCHAR(255),
    Other_Names VARCHAR(500),
    Property_Type VARCHAR(100),
    Significance_Flag1 VARCHAR(100),
    Significance_Flag2 VARCHAR(100),
    Significance_Flag3 VARCHAR(100),
    Significance_Flag4 VARCHAR(100),
    Significance_Flag5 VARCHAR(100),
    Significance_Flag6 VARCHAR(100),
    Significance_Flag7 VARCHAR(100),
    Significance_Flag8 VARCHAR(100),
    Acres_of_Property DECIMAL(10,2),
    Park_Name VARCHAR(255),
    Property_ID VARCHAR(50)
);

-- Legend Dimension (for haunted places data)
CREATE TABLE Dim_Legend (
    LegendID INT PRIMARY KEY AUTO_INCREMENT,
    LegendSource VARCHAR(255),
    Description TEXT,
    FactID INT
);

-- FACT TABLE

CREATE TABLE Fact_HistoricSites (
    FactID INT PRIMARY KEY AUTO_INCREMENT,
    Num_Legends INT DEFAULT 0,
    Years_Active INT,
    LocationID INT,
    StatusID INT,
    TimeID INT,
    BuildingID INT,
    FOREIGN KEY (LocationID) REFERENCES Dim_Location(LocationID),
    FOREIGN KEY (StatusID) REFERENCES Dim_Status(StatusID),
    FOREIGN KEY (TimeID) REFERENCES Dim_Time(TimeID),
    FOREIGN KEY (BuildingID) REFERENCES Dim_Building(BuildingID)
);

-- Add foreign key to Legend after Fact table is created
ALTER TABLE Dim_Legend
ADD FOREIGN KEY (FactID) REFERENCES Fact_HistoricSites(FactID);

-- INDEXES FOR PERFORMANCE
CREATE INDEX idx_location_state ON Dim_Location(State);
CREATE INDEX idx_location_county ON Dim_Location(County);
CREATE INDEX idx_location_city ON Dim_Location(City);

CREATE INDEX idx_building_property_name ON Dim_Building(Property_Name);
CREATE INDEX idx_building_property_type ON Dim_Building(Property_Type);

CREATE INDEX idx_time_listed_year ON Dim_Time(ListedYear);
CREATE INDEX idx_time_nhl_year ON Dim_Time(NHLYear);

CREATE INDEX idx_fact_location ON Fact_HistoricSites(LocationID);
CREATE INDEX idx_fact_building ON Fact_HistoricSites(BuildingID);
CREATE INDEX idx_fact_time ON Fact_HistoricSites(TimeID);
CREATE INDEX idx_fact_status ON Fact_HistoricSites(StatusID);

-- VERIFICATION QUERIES

-- Verify tables were created
SELECT 'Tables created successfully!' AS Message;

-- Show table structure
SHOW TABLES;

USE Haunted_Virginia;
DROP TABLE IF EXISTS Dim_Legend;
DROP TABLE IF EXISTS Dim_Building;
DROP TABLE IF EXISTS Dim_Location;


-- Drop Fact table first
DROP TABLE IF EXISTS Fact_HistoricSites;

-- drop the problem dimensions
DROP TABLE IF EXISTS Dim_Building;
DROP TABLE IF EXISTS Dim_Location;



-- Check 
SELECT 'Dim_Location' AS Table_Name, COUNT(*) AS Record_Count FROM Dim_Location
UNION ALL
SELECT 'Dim_Building', COUNT(*) FROM Dim_Building
UNION ALL
SELECT 'Dim_Status', COUNT(*) FROM Dim_Status
UNION ALL
SELECT 'Dim_Time', COUNT(*) FROM Dim_Time
UNION ALL
SELECT 'Dim_Legend', COUNT(*) FROM Dim_Legend;

-- Preview some data
SELECT * FROM Dim_Location LIMIT 5;
SELECT * FROM Dim_Building LIMIT 5;

USE Haunted_Virginia;
SHOW TABLES;


DESCRIBE Dim_Location;
DESCRIBE Dim_Building;
DESCRIBE Dim_Time;
DESCRIBE Dim_Status;

-- Check Dim_Location structure
SHOW CREATE TABLE Dim_Location;

-- Check Dim_Building structure
SHOW CREATE TABLE Dim_Building;

-- Check Dim_Time structure
SHOW CREATE TABLE Dim_Time;

-- Check Dim_Status structure
SHOW CREATE TABLE Dim_Status;

-- Fix Dim_Location - Add Primary Key
ALTER TABLE Dim_Location
MODIFY COLUMN LocationID INT NOT NULL,
ADD PRIMARY KEY (LocationID);

-- Fix Dim_Building - Add Primary Key
ALTER TABLE Dim_Building
MODIFY COLUMN BuildingID INT NOT NULL,
ADD PRIMARY KEY (BuildingID);

CREATE TABLE Fact_HistoricSites (
    FactID INT PRIMARY KEY AUTO_INCREMENT,
    Num_Legends INT DEFAULT 0,
    Years_Active INT,
    LocationID INT,
    StatusID INT,
    TimeID INT,
    BuildingID INT,
    FOREIGN KEY (LocationID) REFERENCES Dim_Location(LocationID),
    FOREIGN KEY (StatusID) REFERENCES Dim_Status(StatusID),
    FOREIGN KEY (TimeID) REFERENCES Dim_Time(TimeID),
    FOREIGN KEY (BuildingID) REFERENCES Dim_Building(BuildingID)
);


USE Haunted_Virginia;

-- Check how many records were loaded
SELECT COUNT(*) AS Total_Records FROM Fact_HistoricSites;

-- Preview the data
SELECT * FROM Fact_HistoricSites LIMIT 10;

-- Verify all foreign keys
SELECT 
    f.FactID,
    f.LocationID,
    f.BuildingID,
    f.TimeID,
    f.StatusID,
    f.Years_Active,
    f.Num_Legends,
    l.State,
    l.County,
    l.City,
    b.Property_Name,
    t.ListedYear,
    s.Status
FROM Fact_HistoricSites f
LEFT JOIN Dim_Location l ON f.LocationID = l.LocationID
LEFT JOIN Dim_Building b ON f.BuildingID = b.BuildingID
LEFT JOIN Dim_Time t ON f.TimeID = t.TimeID
LEFT JOIN Dim_Status s ON f.StatusID = s.StatusID
LIMIT 20;


SELECT 'Dim_Location' AS Table_Name, COUNT(*) AS Record_Count FROM Dim_Location
UNION ALL
SELECT 'Dim_Building', COUNT(*) FROM Dim_Building
UNION ALL
SELECT 'Dim_Status', COUNT(*) FROM Dim_Status
UNION ALL
SELECT 'Dim_Time', COUNT(*) FROM Dim_Time;

-- Preview each dimension
SELECT * FROM Dim_Location LIMIT 5;
SELECT * FROM Dim_Building LIMIT 5;
SELECT * FROM Dim_Status LIMIT 5;
SELECT * FROM Dim_Time LIMIT 5;

SELECT * FROM Fact_HistoricSites LIMIT 10;


USE Haunted_Virginia;

SELECT COUNT(*) FROM Dim_Legend;
SELECT * FROM Dim_Legend LIMIT 5;


USE Haunted_Virginia;

SELECT COUNT(*) FROM Fact_HistoricSites;
SELECT COUNT(*) FROM Dim_Legend;
SELECT COUNT(*) FROM Dim_Location;


USE Haunted_Virginia;

SELECT 
    f.FactID,
    f.Num_Legends as Current_Num_Legends,
    legend_counts.Legend_Count as New_Legend_Count,
    l.City
FROM Fact_HistoricSites f
JOIN Dim_Location l ON f.LocationID = l.LocationID
JOIN (
    SELECT 
        City,
        COUNT(*) as Legend_Count
    FROM Dim_Legend
    GROUP BY City
) legend_counts ON UPPER(l.City) = UPPER(legend_counts.City)
LIMIT 20;



USE Haunted_Virginia;

-- Increase timeout and disable safe mode
SET SESSION MAX_EXECUTION_TIME = 60000;  -- 60 seconds
SET SQL_SAFE_UPDATES = 0;

-- Batch 1: First 100,000 records
UPDATE Fact_HistoricSites f
JOIN Dim_Location l ON f.LocationID = l.LocationID
JOIN (
    SELECT 
        City,
        COUNT(*) as Legend_Count
    FROM Dim_Legend
    GROUP BY City
) legend_counts ON UPPER(l.City) = UPPER(legend_counts.City)
SET f.Num_Legends = legend_counts.Legend_Count
WHERE f.FactID BETWEEN 1 AND 100000;

-- Batch 2: Next 100,000
UPDATE Fact_HistoricSites f
JOIN Dim_Location l ON f.LocationID = l.LocationID
JOIN (
    SELECT 
        City,
        COUNT(*) as Legend_Count
    FROM Dim_Legend
    GROUP BY City
) legend_counts ON UPPER(l.City) = UPPER(legend_counts.City)
SET f.Num_Legends = legend_counts.Legend_Count
WHERE f.FactID BETWEEN 100001 AND 200000;

-- Batch 3: Next 100,000
UPDATE Fact_HistoricSites f
JOIN Dim_Location l ON f.LocationID = l.LocationID
JOIN (
    SELECT 
        City,
        COUNT(*) as Legend_Count
    FROM Dim_Legend
    GROUP BY City
) legend_counts ON UPPER(l.City) = UPPER(legend_counts.City)
SET f.Num_Legends = legend_counts.Legend_Count
WHERE f.FactID BETWEEN 200001 AND 300000;

-- Batch 4: Next 100,000
UPDATE Fact_HistoricSites f
JOIN Dim_Location l ON f.LocationID = l.LocationID
JOIN (
    SELECT 
        City,
        COUNT(*) as Legend_Count
    FROM Dim_Legend
    GROUP BY City
) legend_counts ON UPPER(l.City) = UPPER(legend_counts.City)
SET f.Num_Legends = legend_counts.Legend_Count
WHERE f.FactID BETWEEN 300001 AND 400000;

-- Batch 5: Next 100,000
UPDATE Fact_HistoricSites f
JOIN Dim_Location l ON f.LocationID = l.LocationID
JOIN (
    SELECT 
        City,
        COUNT(*) as Legend_Count
    FROM Dim_Legend
    GROUP BY City
) legend_counts ON UPPER(l.City) = UPPER(legend_counts.City)
SET f.Num_Legends = legend_counts.Legend_Count
WHERE f.FactID BETWEEN 400001 AND 500000;

-- Batch 6: Remaining records
UPDATE Fact_HistoricSites f
JOIN Dim_Location l ON f.LocationID = l.LocationID
JOIN (
    SELECT 
        City,
        COUNT(*) as Legend_Count
    FROM Dim_Legend
    GROUP BY City
) legend_counts ON UPPER(l.City) = UPPER(legend_counts.City)
SET f.Num_Legends = legend_counts.Legend_Count
WHERE f.FactID > 500000;

SET SQL_SAFE_UPDATES = 1;


SELECT 
    COUNT(*) as Records_With_Legends,
    SUM(Num_Legends) as Total_Legends
FROM Fact_HistoricSites
WHERE Num_Legends > 0;

-- Check
SELECT 
    f.FactID,
    f.Num_Legends,
    l.City,
    b.Property_Name
FROM Fact_HistoricSites f
JOIN Dim_Location l ON f.LocationID = l.LocationID
JOIN Dim_Building b ON f.BuildingID = b.BuildingID
WHERE f.Num_Legends > 0
ORDER BY f.Num_Legends DESC
LIMIT 20;


-- AI Helped with this becuase we found out Tableau Public
USE Haunted_Virginia;

CREATE OR REPLACE VIEW vw_tableau_data AS
SELECT 
    f.FactID,
    f.Num_Legends,
    f.Years_Active,
    l.LocationID,
    l.State,
    l.County,
    l.City,
    b.BuildingID,
    b.Property_Name,
    b.Property_Type,
    b.Acres_of_Property,
    b.Park_Name,
    b.Significance_Flag1,
    b.Significance_Flag2,
    b.Significance_Flag3,
    t.TimeID,
    t.ListedYear,
    t.NHLYear,
    s.StatusID,
    s.Status
FROM Fact_HistoricSites f
LEFT JOIN Dim_Location l ON f.LocationID = l.LocationID
LEFT JOIN Dim_Building b ON f.BuildingID = b.BuildingID
LEFT JOIN Dim_Time t ON f.TimeID = t.TimeID
LEFT JOIN Dim_Status s ON f.StatusID = s.StatusID;

SELECT * FROM vw_tableau_data;



SELECT State, COUNT(DISTINCT City) as Num_Cities, COUNT(DISTINCT ListedYear) as Num_Years
FROM vw_tableau_data
GROUP BY State;

USE Haunted_Virginia;
SELECT * FROM vw_tableau_data;



-- First 10000 rows
SELECT * FROM vw_tableau_data LIMIT 10000;

-- Next 10000
SELECT * FROM vw_tableau_data LIMIT 10000 OFFSET 10000;


-- Last batch
SELECT * FROM vw_tableau_data LIMIT 10000 OFFSET 20000;
