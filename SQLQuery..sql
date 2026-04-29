USE AdventureWorks2022;
GO

SELECT TOP 10
c.CustomerID,
SUM(soh.TotalDue) AS ToplamHarcama
FROM Sales.SalesOrderHeader soh
JOIN Sales.Customer c
ON c.CustomerID=soh.CustomerID
GROUP BY c.CustomerID
ORDER BY ToplamHarcama DESC;
GO

SELECT 
CustomerID,
SUM (TotalDue) AS Harcama,
ROW_NUMBER()OVER(ORDER BY SUM(TotalDue)DESC) AS Sira
FROM Sales.SalesOrderHeader
GROUP BY CustomerID;
go

SELECT
CustomerID,
SUM (TotalDue) AS Harcama,
ROW_NUMBER()OVER(ORDER BY SUM(TotalDue)DESC) AS Derece
FROM Sales.SalesOrderHeader
GROUP BY CustomerID;
go

SELECT *
from
(
select

a.City,
c.CustomerID,
Sum(soh.TotalDue) AS Toplam,
ROW_NUMBER()OVER(
PARTITION BY a.City
ORDER BY SUM(soh.TotalDue) desc
)AS rn
FROM Sales.SalesOrderHeader soh
JOIN Sales.Customer c
ON soh.CustomerID=c.CustomerID
JOIN Person.Address a
ON soh.BillToAddressID=a.AddressID
GROUP BY a.City,c.CustomerID
) X
WHERE rn=1;
