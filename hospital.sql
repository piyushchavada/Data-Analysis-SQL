CREATE TABLE Hospital_Data (
    Hospital_Name VARCHAR(100),
    Location  VARCHAR(50),
    Department VARCHAR(50),
    Doctors_Count INT,
    Patients_Count INT,
    Admission_Date DATE,
    Discharge_Date DATE,
    Medical_Expenses DECIMAL(10, 2)
);

SELECT * FROM Hospital_Data;

COPY hospital_data (hospital_name, location, department, doctors_count, patients_count, admission_date, discharge_date, medical_expenses)
FROM 'D:\Hospital_Data.csv'
DELIMITER ','
CSV HEADER;

/*1.	Total Number of Patients o 	Write an SQL query to find the total number of patients across all hospitals */

SELECT COUNT(*) AS Total_Patients 
FROM Hospital_Data;






/*2.	Average Number of Doctors per Hospital o 	Retrieve the average count of doctors available in 
each hospital. */


SELECT Hospital_Name, COUNT(DISTINCT Doctors_Count) AS Avg_Doctors
FROM Hospital_Data
GROUP BY Hospital_Name;






/* 3.Top 3 Departments with the Highest Number of Patients o 	
Find the top 3 hospital departments that have the highest number of patients.*/

SELECT Department, COUNT(Patients_Count) AS patients_list
FROM Hospital_Data
GROUP BY Department
ORDER BY  patients_list DESC
LIMIT 3;


/*4.	Hospital with the Maximum Medical Expenses o 	
Identify the hospital that recorded the highest medical expenses. */



SELECT Hospital_Name, SUM (Medical_Expenses) AS Total_expenses
FROM Hospital_Data
GROUP BY Hospital_Name
ORDER BY Total_expenses DESC;

/*5 Daily Average Medical Expenses o 	Calculate the average medical expenses per day for each hospital*/

SELECT 
    Hospital_Name,
    SUM(Medical_Expenses) / SUM(Discharge_Date - Admission_Date) AS Daily_Avg_Expenses 
FROM 
    Hospital_Data 
GROUP BY 
    Hospital_Name;


/*6.	Longest Hospital Stay  	Find the patient with the longest stay by calculating 
the difference between Discharge Date and Admission Date */


SELECT Patients_count, (Discharge_Date, Admission_Date) AS Stay_Duration_Days 
FROM Hospital_Data 
ORDER BY Stay_Duration_Days DESC 
LIMIT 3;


/*7.Total Patients Treated Per City 	Count the total number of patients treated in each city. */

SELECT Location, COUNT(*) AS Total_Patients 
FROM Hospital_Data 
GROUP BY Location;



/* 8.Average Length of Stay Per Department: Calculate the average number of days patients spend in each department.*/


SELECT 
    Department, 
    AVG(Discharge_Date - Admission_Date) AS Avg_Stay_Days 
FROM 
    Hospital_Data 
GROUP BY 
    Department;


/* 9.Identify the Department with the Lowest Number of Patients 
Find the department with the least number of patients. */


SELECT Department, COUNT(*) AS Total_Patients 
FROM Hospital_Data 
GROUP BY Department 
ORDER BY Total_Patients ASC 
LIMIT 3;


/*10.Monthly Medical Expenses Report 
	• Group the data by month and calculate the total medical expenses for each month. */


SELECT 
    EXTRACT(MONTH FROM Admission_Date) AS Month, 
    SUM(Medical_Expenses) AS Total_Monthly_Expenses 
FROM 
    Hospital_Data 
GROUP BY 
    EXTRACT(MONTH FROM Admission_Date) 
ORDER BY 
    Month;
	
	