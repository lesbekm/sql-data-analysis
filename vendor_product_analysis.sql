-- =========================================
-- DATABASE: AdventureWorks2022
-- PROJECT: Vendor & Product Analysis
-- =========================================

USE AdventureWorks2022;
GO

-- 1. ACTIVE VENDORS
SELECT BusinessEntityID, Name, ActiveFlag
FROM Purchasing.Vendor
WHERE ActiveFlag = 1;
GO

-- 2. PREFERRED VENDORS
SELECT Name, PreferredVendorStatus
FROM Purchasing.Vendor
WHERE PreferredVendorStatus = 1;
GO

-- 3. CREDIT RATING ANALYSIS
SELECT Name, CreditRating
FROM Purchasing.Vendor
ORDER BY CreditRating;
GO

-- 4. PRODUCT VENDOR ANALYSIS
SELECT BusinessEntityID, ProductID, AverageLeadTime
FROM Purchasing.ProductVendor
WHERE AverageLeadTime > 20;
GO

-- 5. PRODUCT + VENDOR JOIN
SELECT TOP 10
    v.Name AS SupplierName,
    p.Name AS ProductName
FROM Purchasing.ProductVendor pv
JOIN Purchasing.Vendor v
    ON pv.BusinessEntityID = v.BusinessEntityID
JOIN Production.Product p
    ON pv.ProductID = p.ProductID
ORDER BY pv.StandardPrice DESC;
GO
