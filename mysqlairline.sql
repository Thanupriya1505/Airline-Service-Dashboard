CREATE DATABASE Airline_db;
USE Airline_db;

--- Total Passenger ---
SELECT COUNT(*) AS Total_Passengers
FROM airline;

--- Satisfied Passengers ---
SELECT COUNT(*) AS Satisfied_Passengers
FROM airline
WHERE satisfaction = 'satisfied';

--- Dissatisfied/Neutral ---
SELECT COUNT(*) AS Dissatisfied_Neutral
FROM airline
WHERE satisfaction = 'neutral or dissatisfied';

--- Average Age ---
SELECT ROUND(AVG(Age),2) AS Avg_Age
FROM airline;

--- Average Flight Distance ---
SELECT ROUND(AVG(`Flight Distance`),2) AS Avg_Flight_Distance
FROM airline;

--- Average Arrival Delay By Class ---
SELECT Class,
       ROUND(AVG(`Arrival Delay in Minutes`),2) AS Avg_Arrival_Delay
FROM airline
GROUP BY Class;

--- Gender Distribution ---
SELECT Gender,
       COUNT(*) AS Passenger_Count
FROM airline
GROUP BY Gender;

--- Travel Type ---
SELECT `Type of Travel`,
       COUNT(*) AS Passenger_Count
FROM airline
GROUP BY `Type of Travel`;

--- Satisfaction by Class ---
SELECT Class,
       satisfaction,
       COUNT(*) AS Passenger_Count
FROM airline
GROUP BY Class, satisfaction;

--- Service Ratings Comparison ---
SELECT
ROUND(AVG(`Online boarding`),2) AS Online_Boarding,
ROUND(AVG(`Inflight service`),2) AS Inflight_Service,
ROUND(AVG(`Seat comfort`),2) AS Seat_Comfort,
ROUND(AVG(Cleanliness),2) AS Cleanliness
FROM airline;

--- Satisfaction by Travel Class ---
SELECT Class,
       COUNT(*) AS Passenger_Count
FROM airline
WHERE satisfaction='satisfied'
GROUP BY Class;