SELECT
BusinessEntityID,
JobTitle,
HireDate,
YEAR(HireDate) AS IseGirisYili
FROM HumanResources.Employee;
GO

SELECT
BusinessEntityID,
JobTitle,
HireDate,
MONTH(HireDate) AS IseGirisYili
FROM HumanResources.Employee;
GO

SELECT
CONCAT (p.FirstName,' ',p.LastName) AS CalisanAdi,
e.JobTitle,
e.HireDate,
DATEDIFF(YEAR,e.HireDate,GETDATE()) AS CalisanYili
FROM Person.Person p
INNER JOIN HumanResources.Employee e
ON p.BusinessEntityID=e.BusinessEntityID;
GO

SELECT
BusinessEntityID,
ISNULL(CAST(EndDate AS VARCHAR), 'Aktif Görev') as GörevDurumu
FROM HumanResources.EmployeeDepartmentHistory;
GO