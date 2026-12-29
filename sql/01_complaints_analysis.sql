
USE FCA_Complaints;
SELECT COUNT(*) AS total_rows,
	   SUM(Complaints) AS total_complaints
FROM dbo.opened_complaints;

-- Question 1: Which 10 firms received the most complaints?
SELECT TOP 10
       Firm_Name,
       SUM(Complaints) AS total_complaints
FROM dbo.opened_complaints
GROUP BY Firm_Name
ORDER BY total_complaints DESC;

-- Question 2: Which products get the most complaints?
SELECT Product,
       SUM(Complaints) AS total_complaints,
       CAST(100.0 * SUM(Complaints) / SUM(SUM(Complaints)) OVER ()
            AS DECIMAL(5,1)) AS percent_of_total
FROM dbo.opened_complaints
GROUP BY Product
ORDER BY total_complaints DESC;

-- Check the rates table loaded correctly
SELECT COUNT(*) AS total_rows
FROM dbo.complaint_rates;

-- Question 3: Which banking firms get the most complaints for their size?
SELECT TOP 10
       r.Firm_Name,
       o.Complaints,
       r.Complaint_Rate
FROM dbo.complaint_rates AS r
INNER JOIN dbo.opened_complaints AS o
        ON r.Firm_Name = o.Firm_Name
       AND r.Product = o.Product
WHERE r.Product = 'Banking and credit cards'
ORDER BY r.Complaint_Rate DESC;


---Question 4: What are the complaint rates of the banks with the most complaints?
SELECT TOP 10
       r.Firm_Name,
       o.Complaints,
       r.Complaint_Rate
FROM dbo.complaint_rates AS r
INNER JOIN dbo.opened_complaints AS o
        ON r.Firm_Name = o.Firm_Name
       AND r.Product = o.Product
WHERE r.Product = 'Banking and credit cards'
ORDER BY o.Complaints DESC;

-- Check the upheld table loaded correctly
SELECT COUNT(*) AS total_rows
FROM dbo.upheld_rates;

-- Question 5: Which firms uphold the most complaints? (1,000+ complaints only)
SELECT TOP 10
       u.Firm_Name,
       u.Product,
       o.Complaints,
       CAST(100.0 * u.Upheld_Rate AS DECIMAL(5,1)) AS upheld_percent
FROM dbo.upheld_rates AS u
INNER JOIN dbo.opened_complaints AS o
        ON u.Firm_Name = o.Firm_Name
       AND u.Product = o.Product
WHERE o.Complaints >= 1000
ORDER BY u.Upheld_Rate DESC;

GO
-- View for Power BI: upheld rates for firms with 1,000+ complaints
CREATE VIEW dbo.vw_upheld_large_firms AS
SELECT CONCAT(u.Firm_Name, ' - ', u.Product) AS Firm_Product,
       o.Complaints,
       u.Upheld_Rate
FROM dbo.upheld_rates AS u
INNER JOIN dbo.opened_complaints AS o
        ON u.Firm_Name = o.Firm_Name
       AND u.Product = o.Product
WHERE o.Complaints >= 1000;
GO
