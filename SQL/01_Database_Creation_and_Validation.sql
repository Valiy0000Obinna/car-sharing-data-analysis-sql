/*
=========================================================
PROJECT: CAR-SHARING DATA ANALYSIS
PROGRAMME: B.Sc. Data Science
ORGANISATION: Datafied Technologies
DATABASE: carsharing
DBMS: Microsoft SQL Server 2022

PURPOSE:
To establish the car-sharing database,
validate imported tables and data quality,
and define primary and foreign keys.

NOTE:
The four CSV files must be imported into the
database before running the validation and
constraint sections.

=========================================================
*/

-- =============================================
-- 1. DATABASE CREATION AND SELECTION
-- =============================================

-- Database creation (executed during initial setup)
-- CREATE DATABASE carsharing;

-- Select the existing database
USE carsharing;


-- =============================================
-- 2. TABLE RECORD COUNTS
-- =============================================

-- Main table
SELECT COUNT(*) AS TotalRecords
FROM CarSharing_df;

-- Weather table
SELECT COUNT(*) AS TotalRecords
FROM weather;

-- Temperature table
SELECT COUNT(*) AS TotalRecords
FROM temperature;

-- Time table
SELECT COUNT(*) AS TotalRecords
FROM [time];


-- =============================================
-- 3. TABLE STRUCTURE VALIDATION
-- =============================================

SELECT
    COLUMN_NAME,
    DATA_TYPE,
    IS_NULLABLE
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_NAME = 'time'
AND TABLE_SCHEMA = 'dbo'
ORDER BY ORDINAL_POSITION;


-- =============================================
-- 4. MISSING VALUE VALIDATION
-- =============================================

-- Main table
SELECT
    COUNT(*) AS TotalRecords,
    SUM(CASE WHEN humidity IS NULL THEN 1 ELSE 0 END) AS MissingHumidity,
    SUM(CASE WHEN windspeed IS NULL THEN 1 ELSE 0 END) AS MissingWindspeed,
    SUM(CASE WHEN temp_code IS NULL THEN 1 ELSE 0 END) AS MissingTempCode,
    SUM(CASE WHEN weather_code IS NULL THEN 1 ELSE 0 END) AS MissingWeatherCode
FROM CarSharing_df;


-- Temperature table
SELECT
    COUNT(*) AS TotalRecords,
    SUM(CASE WHEN temp IS NULL THEN 1 ELSE 0 END) AS MissingTemp,
    SUM(CASE WHEN temp_feel IS NULL THEN 1 ELSE 0 END) AS MissingTempFeel,
    SUM(CASE WHEN temp_category IS NULL THEN 1 ELSE 0 END) AS MissingTempCategory,
    SUM(CASE WHEN temp_code IS NULL THEN 1 ELSE 0 END) AS MissingTempCode
FROM temperature;

SELECT *
FROM temperature
WHERE temp IS NULL;


-- Weather table
SELECT
    COUNT(*) AS TotalRecords,
    SUM(CASE WHEN weather IS NULL THEN 1 ELSE 0 END) AS MissingWeather,
    SUM(CASE WHEN weather_code IS NULL THEN 1 ELSE 0 END) AS MissingWeatherCode
FROM weather;


-- Time table
SELECT
    COUNT(*) AS TotalRecords,
    SUM(CASE WHEN id IS NULL THEN 1 ELSE 0 END) AS MissingID,
    SUM(CASE WHEN timestamp IS NULL THEN 1 ELSE 0 END) AS MissingTimestamp,
    SUM(CASE WHEN season IS NULL THEN 1 ELSE 0 END) AS MissingSeason,
    SUM(CASE WHEN hour IS NULL THEN 1 ELSE 0 END) AS MissingHour,
    SUM(CASE WHEN weekday_name IS NULL THEN 1 ELSE 0 END) AS MissingWeekday,
    SUM(CASE WHEN month_name IS NULL THEN 1 ELSE 0 END) AS MissingMonth
FROM [time];


-- =============================================
-- 5. DUPLICATE RECORD VALIDATION
-- =============================================

-- Time table
SELECT
    id,
    COUNT(*) AS DuplicateCount
FROM [time]
GROUP BY id
HAVING COUNT(*) > 1;


-- Weather table
SELECT
    weather_code,
    COUNT(*) AS DuplicateCount
FROM weather
GROUP BY weather_code
HAVING COUNT(*) > 1;


-- Temperature table
SELECT
    temp_code,
    COUNT(*) AS DuplicateCount
FROM temperature
GROUP BY temp_code
HAVING COUNT(*) > 1;


-- Main table
SELECT
    id,
    COUNT(*) AS DuplicateCount
FROM CarSharing_df
GROUP BY id
HAVING COUNT(*) > 1;


-- =============================================
-- 6. FOREIGN KEY RELATIONSHIP VALIDATION
-- =============================================

-- Check unmatched IDs
SELECT
    COUNT(*) AS UnmatchedIDs
FROM CarSharing_df AS c
LEFT JOIN [time] AS t
    ON c.id = t.id
WHERE t.id IS NULL;


-- Check unmatched weather codes
SELECT
    COUNT(*) AS UnmatchedWeatherCodes
FROM CarSharing_df AS c
LEFT JOIN weather AS w
    ON c.weather_code = w.weather_code
WHERE w.weather_code IS NULL;


-- Check unmatched temperature codes
SELECT
    COUNT(*) AS UnmatchedTempCodes
FROM CarSharing_df AS c
LEFT JOIN temperature AS t
    ON c.temp_code = t.temp_code
WHERE t.temp_code IS NULL;


-- =============================================
-- 7. PRIMARY KEY DEFINITIONS
-- =============================================

-- Primary key for the main table
ALTER TABLE CarSharing_df
ADD CONSTRAINT PK_CarSharing_df
PRIMARY KEY (id);


-- Primary key for the time table
ALTER TABLE [time]
ADD CONSTRAINT PK_time
PRIMARY KEY (id);


-- Primary key for the temperature table
ALTER TABLE temperature
ADD CONSTRAINT PK_temperature
PRIMARY KEY (temp_code);


-- Primary key for the weather table
ALTER TABLE weather
ADD CONSTRAINT PK_weather
PRIMARY KEY (weather_code);


-- =============================================
-- 8. FOREIGN KEY DEFINITIONS
-- =============================================

-- Relationship 1: CarSharing and Time
ALTER TABLE CarSharing_df
ADD CONSTRAINT FK_CarSharing_Time
FOREIGN KEY (id)
REFERENCES [time](id);


-- Relationship 2: CarSharing and Temperature
ALTER TABLE CarSharing_df
ADD CONSTRAINT FK_CarSharing_Temperature
FOREIGN KEY (temp_code)
REFERENCES temperature(temp_code);


-- Relationship 3: CarSharing and Weather
ALTER TABLE CarSharing_df
ADD CONSTRAINT FK_CarSharing_Weather
FOREIGN KEY (weather_code)
REFERENCES weather(weather_code);
