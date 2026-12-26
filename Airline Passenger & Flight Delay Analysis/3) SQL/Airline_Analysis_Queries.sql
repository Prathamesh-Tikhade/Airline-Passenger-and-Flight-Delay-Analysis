CREATE database DA_Final_Project;
use DA_Final_Project;


CREATE TABLE airline_info (
    Airline_ID INT PRIMARY KEY AUTO_INCREMENT,
    Airline_Name VARCHAR(100),
    Country VARCHAR(50),
    Airline_Type VARCHAR(50)
);
 
INSERT INTO airline_info
(Airline_ID, Airline_Name, Country, Airline_Type)
VALUES
(1, 'IndiGo', 'India', 'Domestic'),
(2, 'Air India', 'India', 'International'),
(3, 'SpiceJet', 'India', 'Domestic'),
(4, 'Vistara', 'India', 'International'),
(5, 'Akasa Air', 'India', 'Domestic');







SHOW TABLES;
select * from airline_info;
select * from airline_flights;

-- Working 

#-- Count total flights:-
SELECT COUNT(*) AS Total_Flights
FROM airline_flights;


#-- Calculate average delay time:-
SELECT
AVG(Departure_Delay_Minutes),
AVG(Arrival_Delay_Minutes)
FROM airline_flights;


#-- Delayed flights by airline:-
SELECT Airline, COUNT(*) AS Total_Delayed_Flights
FROM airline_flights
WHERE Flight_Status = 'Delayed'
GROUP BY Airline;


#-- Find airport-wise delays.
SELECT
    Origin_Airport_Code,
    AVG(Departure_Delay_Minutes)
FROM airline_flights
GROUP BY Origin_Airport_Code;

#-- Calculate cancellation rate

SELECT
    COUNT(*) * 100.0 / (SELECT COUNT(*) FROM airline_flights)
    AS Cancellation_Rate
FROM airline_flights
WHERE Flight_Status = 'Cancelled';

#-- Find busiest airports.

SELECT Origin_Airport_Code, COUNT(*) AS Total_Flights
FROM airline_flights
GROUP BY Origin_Airport_Code
ORDER BY Total_Flights DESC;

#--Analyze monthly flight trends.

SELECT 'Year_Month', COUNT(*) AS Total_Flights
FROM airline_flights
GROUP BY 'Year_Month'
ORDER BY 'Year_Month';

#--Rank airlines by on-time performance.

SELECT Airline, COUNT(*) AS On_Time_Flights
FROM airline_flights
WHERE Flight_Status = 'On Time'
GROUP BY Airline
ORDER BY On_Time_Flights DESC;


#--Calculate average departure delay.

SELECT AVG(Departure_Delay_Minutes)
FROM airline_flights;


#--Find longest delays.

SELECT *
FROM airline_flights
ORDER BY Arrival_Delay_Minutes DESC
LIMIT 10;


#-- Find the airline with the highest average delay.
SELECT Airline, AVG(Arrival_Delay_Minutes) AS Average_Delay
FROM airline_flights
GROUP BY Airline
ORDER BY Average_Delay DESC;


#-- Find the airport with the highest average delay.
SELECT Origin_Airport_Code, AVG(Arrival_Delay_Minutes) AS Average_Delay
FROM airline_flights
GROUP BY Origin_Airport_Code
ORDER BY Average_Delay DESC;

#-- Find the most common cancellation reason.
SELECT Cancellation_Reason, COUNT(*) AS Total
FROM airline_flights
WHERE Flight_Status = 'Cancelled'
GROUP BY Cancellation_Reason
ORDER BY Total DESC;

#-- Calculate total passenger traffic.
SELECT SUM(Actual_Passengers) AS Total_Passengers
FROM airline_flights;

#-- Calculate total ticket revenue.
SELECT SUM(Ticket_Revenue_INR) AS Total_Revenue
FROM airline_flights;

#-- Find flights delayed more than 30 minutes.
SELECT *
FROM airline_flights
WHERE Departure_Delay_Minutes > 30;

#-- Rank airlines by on-time percentage.

SELECT Airline, COUNT(*)
FROM airline_flights
WHERE Flight_Status = 'On Time'
GROUP BY Airline;


SELECT
    Airline,
    COUNT(CASE WHEN Flight_Status = 'On Time' THEN 1 END) * 100.0 / COUNT(*) AS On_Time_Percentage
FROM airline_flights
GROUP BY Airline
ORDER BY On_Time_Percentage DESC;

























