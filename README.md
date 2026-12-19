# car-sharing-data-analysis-sql
Car-Sharing Data Analysis using Microsoft SQL Server, focusing on data validation, relational database design and exploratory analysis of hourly car-sharing demand.
# Car-Sharing Data Analysis with SQL

## Project Overview

This project focuses on analysing hourly car-sharing demand using Microsoft SQL Server. It demonstrates practical applications of data cleaning, transformation, relational database design, data validation, and exploratory data analysis.

The project was undertaken as part of my SIWES practical experience at **Datafied Technologies**.

**Programme:** B.Sc. Data Science  
**Institution:** MIVA Open University  
**Organisation:** Datafied Technologies

## Tools and Technologies

- Google Sheets – Data cleaning and transformation
- Microsoft SQL Server 2022 Developer Edition – Database management
- SQL Server Management Studio (SSMS) – SQL development and analysis
- SQL – Data validation, querying, and exploratory analysis
- GitHub – Version control and project documentation

## Dataset Description

The original dataset contains 8,708 hourly observations covering January 2017 to August 2018, with 11 original columns.

The dataset includes information about:

- Date and time
- Season and working-day status
- Weather conditions
- Temperature and feels-like temperature
- Humidity and windspeed
- Car-sharing demand

## Data Preparation and Database Design

Google Sheets was used to clean and transform the original dataset before importing it into SQL Server.

The preparation process included:

- Handling missing temperature and feels-like temperature values using their respective averages.
- Creating temperature categories (Cold, Mild, and Hot).
- Generating unique temperature codes.
- Converting weather descriptions into numerical codes.
- Extracting hour, weekday, and month features.
- Separating descriptive information into supporting lookup tables.

The final database consists of four related tables:

| Table | Records | Description |
|---|---:|---|
| CarSharing_df | 8,708 | Main observation-level dataset |
| weather | 4 | Weather descriptions and codes |
| temperature | 331 | Temperature combinations and categories |
| time | 8,708 | Date and time information |

Primary keys and foreign keys were established to maintain relationships and referential integrity across the tables.

## Data Validation

SQL queries were used to assess the database structure and data quality.

Validation activities included:

- Record count verification.
- Duplicate checks on key columns.
- Missing-value assessment.
- Referential integrity checks.
- Primary key and foreign key implementation.

The validation identified 39 missing humidity values, 200 missing windspeed values, and one missing temperature value in the temperature lookup table.

## Exploratory Data Analysis

SQL was used to explore demand patterns across different time periods and environmental conditions.

The exploratory analysis focused on the 2017 observations, covering 5,422 records.

### Key Findings

- **Highest recorded demand:** Approximately 6.4583, recorded on 15 June 2017 at 17:00.
- **Highest average weekday demand:** Saturday (4.4114).
- **Lowest average weekday demand:** Thursday (4.1193).
- **Highest average monthly demand:** July (4.7877).
- **Lowest average monthly demand:** January (3.3883).
- **Highest average seasonal demand:** Fall (4.6603).
- **Highest average demand by temperature category:** Hot (4.7982).
- **Most frequently recorded weather condition:** Clear/partly cloudy (3,583 observations).

July was selected for further analysis because it recorded the highest average monthly demand in 2017.

## Repository Structure

text
Car-Sharing-Data-Analysis/
│
├── README.md
│
├── SQL/
│   ├── Database_Creation_and_Validation.sql
│   └── CarSharing_Data_Analysis.sql
│
├── Documentation/
│   └── SIWES_Project_Progress.docx
│
├── ERD/
│   └── CarSharing_ERD.png
│
└── Data/
    └── data_dictionary.md


## Project Objective

The project demonstrates the application of SQL in preparing, structuring, validating, and analysing real-world-style operational data to identify patterns in car-sharing demand.
