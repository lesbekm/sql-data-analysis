--veritabanı oluşturma
USE AdventureWorks2022;
GO

--1.CONCAT -AD SOYAD
SELECT CONCAT(FirstName,' ',LastName,'-CALİSAN') AS Bilgi
FROM Person.Person;
GO

--
SELECT
JobTitle,
YEAR(HireDate) AS IseGirisYili
FROM HumanResources.Employee
GO

--DATEDİFT 
SELECT
HireDate,
DATEDIFF(YEAR,HireDate,GETDATE()) AS CalisanYili
FROM HumanResources.Employee 
WHERE DATEDIFF(YEAR,HireDate,GETDATE()) >15;
GO
--BOŞ VERİYİ DEĞİŞTİRME
SELECT
ISNULL(CAST(EndDate AS VARCHAR), 'Aktif Görev') as GörevDurumu
FROM HumanResources.EmployeeDepartmentHistory;
GO
--İÇ İÇE SORGU
SELECT Rate
FROM HumanResources.EmployeePayHistory
WHERE Rate <(
SELECT AVG (Rate)
FROM HumanResources.EmployeePayHistory
);
GO

SELECT
YEAR(HireDate) AS YIL, COUNT (*) AS CALİSANSAYISI
FROM HumanResources.Employee
GROUP BY YEAR (HireDate)
ORDER BY CALİSANSAYISI DESC;

SELECT
CONCAT (p.FirstName,' ',p.LastName) AS AdSoyad,
e.JobTitle
FROM Person.Person p
INNER JOIN HumanResources.Employee e
ON p.BusinessEntityID=e.BusinessEntityID
WHERE JobTitle LIKE 'Assistant%';
GO

select Rate,
case
when Rate <20 THEN 'DÜŞÜK'
ELSE 'YÜKSEK'
END AS UCRETSEVİYESİ
FROM HumanResources.EmployeePayHistory
ORDER BY UCRETSEVİYESİ  DESC;
GO
