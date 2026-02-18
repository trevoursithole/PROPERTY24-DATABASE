
---Answering property24 questions

CREATE DATABASE PROPERTY24_DB;
GO

USE PROPERTY24_DB;

---so I did create view since i dont want to use the long table name hence i made my table to be p24

CREATE VIEW P24 AS
SELECT * FROM [dbo].[property24];


---LETS SEE OUR DATA
SELECT * FROM P24





                  ---SECTION1 COUNT AGGREGATION
---1.How many properties are in the database?
SELECT COUNT(PROPERTY_ID) AS Total_Properties
FROM P24

---2.How many properties are listed in each province?
SELECT PROVINCE ,COUNT(PROPERTY_ID) AS Total_Properties
FROM P24
GROUP BY PROVINCE

---3.How many properties are listed in each city?
SELECT CITY,COUNT(PROPERTY_ID) AS Total_Properties
FROM P24
GROUP BY CITY

---4.How many properties have more than 2 bedrooms
SELECT COUNT(PROPERTY_ID) AS totalproperty_with2bedrooms
FROM P24
WHERE BEDROOMS=2

--5. How many properties have 2 or more bathrooms?
SELECT COUNT(PROPERTY_ID) AS totalproperty_with2bathrooms
FROM P24
WHERE BATHROOMS =2 OR BATHROOMS >2

---6. How many properties have parking for at least 2 cars?
SELECT COUNT(PROPERTY_ID) AS totalproperty_PARKING2CARS
FROM P24
WHERE PARKING = 2

--7. How many properties are priced above R3,000,000?
SELECT COUNT(PROPERTY_ID) AS totalproperty_ABOVE3M
FROM P24
WHERE  Total_Once_off_Costs= 3000000

--8. How many properties are in Gauteng?
SELECT COUNT(PROPERTY_ID) AS totalproperty_inGauteng
FROM P24
WHERE PROVINCE = 'Gauteng'

---9. How many properties per province have floor size greater than 200?
SELECT  PROVINCE ,COUNT(PROPERTY_ID) AS totalproperty_WITH200Kgreaterfloorsize 
FROM P24
WHERE FLOOR_SIZE >200
GROUP BY PROVINCE

---10. How many distinct provinces are in the table?
SELECT  COUNT( DISTINCT PROVINCE) AS total_provinces
FROM P24
 