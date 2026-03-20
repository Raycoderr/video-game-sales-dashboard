CREATE DATABASE vgsales_project;
USE vgsales_project;

CREATE TABLE vgsales (
id int,
Name VARCHAR(200),
Platform VARCHAR(20),
Year INT,
Genre VARCHAR(50),
Publisher VARCHAR(100),
NA_Sales FLOAT,
EU_Sales FLOAT,
JP_Sales FLOAT,
Other_Sales FLOAT,
Global_Sales FLOAT
);

select * from vgsales;

#1 Total global sales
SELECT SUM(Global_Sales) FROM vgsales;

#2 Sales by genre
SELECT Genre, SUM(Global_Sales) AS total_sales
FROM vgsales
GROUP BY Genre
ORDER BY total_sales DESC;

#3 Sales by Platform 
SELECT Platform, SUM(Global_Sales)
FROM vgsales
GROUP BY Platform
ORDER BY SUM(Global_Sales) DESC;

#4 Sales by year
SELECT Year, SUM(Global_Sales)
FROM vgsales
GROUP BY Year
ORDER BY Year;

#5 Top 10 games
SELECT Name, Global_Sales
FROM vgsales
ORDER BY Global_Sales DESC
LIMIT 10;

#6 Region comparison
SELECT
SUM(NA_Sales),
SUM(EU_Sales),
SUM(JP_Sales),
SUM(Other_Sales)
FROM vgsales;

