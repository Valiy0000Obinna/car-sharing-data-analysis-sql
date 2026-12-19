/*
=========================================================
PROJECT: CAR-SHARING DATA ANALYSIS
PROGRAMME: B.Sc. Data Science
ORGANISATION: Datafied Technologies
DATABASE: carsharing
DBMS: Microsoft SQL Server 2022

PURPOSE:
To analyse car-sharing demand patterns in 2017
and investigate the relationship between demand,
weather conditions, temperature and time.

SECTIONS:
A - Overall Demand Analysis
B - Hourly Demand Analysis
C - Weather and Temperature Analysis
D - July Analysis
=========================================================
*/

USE carsharing;


/* =====================================================
   SECTION A: OVERALL DEMAND ANALYSIS
   ===================================================== */
-- Identify the date and time with the highest demand in 2017

SELECT TOP 1 WITH TIES
    t.timestamp,
    cs.demand
FROM CarSharing_df AS cs
INNER JOIN time AS t
    ON cs.id = t.id
WHERE
    t.timestamp >= '2017-01-01'
    AND t.timestamp < '2018-01-01'
ORDER BY
    cs.demand DESC;



-- Calculate average demand for each weekday in 2017

SELECT
    t.weekday_name,
    AVG(cs.demand) AS average_demand
FROM CarSharing_df AS cs
INNER JOIN time AS t
    ON cs.id = t.id
WHERE
    t.timestamp >= '2017-01-01'
    AND t.timestamp < '2018-01-01'
GROUP BY
    t.weekday_name
ORDER BY
    average_demand DESC;



-- Calculate average demand for each month in 2017

SELECT
    MONTH(t.timestamp) AS month_number,
    t.month_name,
    AVG(cs.demand) AS average_demand
FROM CarSharing_df AS cs
INNER JOIN time AS t
    ON cs.id = t.id
WHERE
    t.timestamp >= '2017-01-01'
    AND t.timestamp < '2018-01-01'
GROUP BY
    MONTH(t.timestamp),
    t.month_name
ORDER BY
    month_number;



-- Calculate average demand for each season in 2017

SELECT
    t.season,
    AVG(cs.demand) AS average_demand
FROM CarSharing_df AS cs
INNER JOIN time AS t
    ON cs.id = t.id
WHERE
    t.timestamp >= '2017-01-01'
    AND t.timestamp < '2018-01-01'
GROUP BY
    t.season
ORDER BY
    average_demand DESC;




/* =====================================================
   SECTION B: HOURLY DEMAND ANALYSIS
   ===================================================== */
-- Calculate average hourly demand for Saturday in 2017

SELECT
    t.hour,
    AVG(cs.demand) AS average_demand
FROM CarSharing_df AS cs
INNER JOIN time AS t
    ON cs.id = t.id
WHERE
    t.timestamp >= '2017-01-01'
    AND t.timestamp < '2018-01-01'
    AND t.weekday_name = 'Saturday'
GROUP BY
    t.hour
ORDER BY
    average_demand DESC;



-- Calculate average hourly demand for Thursday in 2017

SELECT
    t.hour,
    AVG(cs.demand) AS average_demand
FROM CarSharing_df AS cs
INNER JOIN time AS t
    ON cs.id = t.id
WHERE
    t.timestamp >= '2017-01-01'
    AND t.timestamp < '2018-01-01'
    AND t.weekday_name = 'Thursday'
GROUP BY
    t.hour
ORDER BY
    average_demand DESC;






/* =====================================================
   SECTION C: WEATHER AND TEMPERATURE ANALYSIS
   ===================================================== */
-- Identify the predominant temperature category in 2017

SELECT
    temp.temp_category,
    COUNT(*) AS observation_count
FROM CarSharing_df AS cs
INNER JOIN time AS t
    ON cs.id = t.id
INNER JOIN temperature AS temp
    ON cs.temp_code = temp.temp_code
WHERE
    t.timestamp >= '2017-01-01'
    AND t.timestamp < '2018-01-01'
GROUP BY
    temp.temp_category
ORDER BY
    observation_count DESC;



-- Identify the most prevalent weather condition in 2017

SELECT
    w.weather,
    COUNT(*) AS observation_count
FROM CarSharing_df AS cs
INNER JOIN time AS t
    ON cs.id = t.id
INNER JOIN weather AS w
    ON cs.weather_code = w.weather_code
WHERE
    t.timestamp >= '2017-01-01'
    AND t.timestamp < '2018-01-01'
GROUP BY
    w.weather
ORDER BY
    observation_count DESC;



-- Calculate monthly average, highest and lowest windspeed in 2017

SELECT
    MONTH(t.timestamp) AS month_number,
    t.month_name,
    AVG(cs.windspeed) AS average_windspeed,
    MAX(cs.windspeed) AS highest_windspeed,
    MIN(cs.windspeed) AS lowest_windspeed
FROM CarSharing_df AS cs
INNER JOIN time AS t
    ON cs.id = t.id
WHERE
    t.timestamp >= '2017-01-01'
    AND t.timestamp < '2018-01-01'
GROUP BY
    MONTH(t.timestamp),
    t.month_name
ORDER BY
    month_number;




-- Calculate monthly average, highest and lowest humidity in 2017

SELECT
    MONTH(t.timestamp) AS month_number,
    t.month_name,
    AVG(cs.humidity) AS average_humidity,
    MAX(cs.humidity) AS highest_humidity,
    MIN(cs.humidity) AS lowest_humidity
FROM CarSharing_df AS cs
INNER JOIN time AS t
    ON cs.id = t.id
WHERE
    t.timestamp >= '2017-01-01'
    AND t.timestamp < '2018-01-01'
GROUP BY
    MONTH(t.timestamp),
    t.month_name
ORDER BY
    month_number;



-- Calculate average demand by temperature category in 2017

SELECT
    temp.temp_category,
    AVG(cs.demand) AS average_demand,
    COUNT(*) AS observation_count
FROM CarSharing_df AS cs
INNER JOIN time AS t
    ON cs.id = t.id
INNER JOIN temperature AS temp
    ON cs.temp_code = temp.temp_code
WHERE
    t.timestamp >= '2017-01-01'
    AND t.timestamp < '2018-01-01'
GROUP BY
    temp.temp_category
ORDER BY
    average_demand DESC;






/* =====================================================
   SECTION D: JULY ANALYSIS
   ===================================================== */
-- Calculate temperature category frequency in July 2017

SELECT
    temp.temp_category,
    COUNT(*) AS observation_count
FROM CarSharing_df AS cs
INNER JOIN time AS t
    ON cs.id = t.id
INNER JOIN temperature AS temp
    ON cs.temp_code = temp.temp_code
WHERE
    t.timestamp >= '2017-07-01'
    AND t.timestamp < '2017-08-01'
GROUP BY
    temp.temp_category
ORDER BY
    observation_count DESC;





-- Identify the most prevalent weather condition in July 2017

SELECT
    w.weather,
    COUNT(*) AS observation_count
FROM CarSharing_df AS cs
INNER JOIN time AS t
    ON cs.id = t.id
INNER JOIN weather AS w
    ON cs.weather_code = w.weather_code
WHERE
    t.timestamp >= '2017-07-01'
    AND t.timestamp < '2017-08-01'
GROUP BY
    w.weather
ORDER BY
    observation_count DESC;



-- Calculate average, highest and lowest windspeed in July 2017

SELECT
    AVG(cs.windspeed) AS average_windspeed,
    MAX(cs.windspeed) AS highest_windspeed,
    MIN(cs.windspeed) AS lowest_windspeed
FROM CarSharing_df AS cs
INNER JOIN time AS t
    ON cs.id = t.id
WHERE
    t.timestamp >= '2017-07-01'
    AND t.timestamp < '2017-08-01';




-- Calculate average, highest and lowest humidity in July 2017

SELECT
    AVG(cs.humidity) AS average_humidity,
    MAX(cs.humidity) AS highest_humidity,
    MIN(cs.humidity) AS lowest_humidity
FROM CarSharing_df AS cs
INNER JOIN time AS t
    ON cs.id = t.id
WHERE
    t.timestamp >= '2017-07-01'
    AND t.timestamp < '2017-08-01';




-- Calculate average demand by temperature category in July 2017

SELECT
    temp.temp_category,
    AVG(cs.demand) AS average_demand,
    COUNT(*) AS observation_count
FROM CarSharing_df AS cs
INNER JOIN time AS t
    ON cs.id = t.id
INNER JOIN temperature AS temp
    ON cs.temp_code = temp.temp_code
WHERE
    t.timestamp >= '2017-07-01'
    AND t.timestamp < '2017-08-01'
GROUP BY
    temp.temp_category
ORDER BY
    average_demand DESC;
