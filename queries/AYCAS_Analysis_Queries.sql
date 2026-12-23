USE AYCAS_DB;
GO

-- =============================================
-- AYCAS - SQL ANALYSIS QUERIES
-- =============================================

-- 1. Total field area and field count by farm

SELECT
    f.FarmID,
    f.FarmName,
    COUNT(fi.FieldID) AS TotalFieldCount,
    SUM(fi.Area) AS TotalFieldArea
FROM Farms f
LEFT JOIN Fields fi ON f.FarmID = fi.FarmID
GROUP BY f.FarmID, f.FarmName
ORDER BY TotalFieldArea DESC;


-- 2. Total harvest quantity by farm

SELECT
    f.FarmID,
    f.FarmName,
    SUM(h.Quantity) AS TotalHarvestQuantity
FROM Farms f
JOIN Fields fi ON f.FarmID = fi.FarmID
JOIN Parcels p ON fi.FieldID = p.FieldID
JOIN Plantings pl ON p.ParcelID = pl.ParcelID
JOIN Harvests h ON pl.PlantingID = h.PlantingID
GROUP BY f.FarmID, f.FarmName
ORDER BY TotalHarvestQuantity DESC;


-- 3. Total harvest quantity by crop

SELECT
    c.CropID,
    c.CropName,
    SUM(h.Quantity) AS TotalHarvestQuantity
FROM Crops c
JOIN Plantings p ON c.CropID = p.CropID
JOIN Harvests h ON p.PlantingID = h.PlantingID
GROUP BY c.CropID, c.CropName
ORDER BY TotalHarvestQuantity DESC;


-- 4. Total production expenses by farm

SELECT
    f.FarmID,
    f.FarmName,
    SUM(e.Amount) AS TotalExpenses
FROM Farms f
JOIN Fields fi ON f.FarmID = fi.FarmID
JOIN Parcels p ON fi.FieldID = p.FieldID
JOIN Plantings pl ON p.ParcelID = pl.ParcelID
JOIN Expenses e ON pl.PlantingID = e.PlantingID
GROUP BY f.FarmID, f.FarmName
ORDER BY TotalExpenses DESC;


-- 5. Total expenses by expense type

SELECT
    ExpenseType,
    SUM(Amount) AS TotalAmount
FROM Expenses
GROUP BY ExpenseType
ORDER BY TotalAmount DESC;


-- 6. Total sales revenue by crop

SELECT
    c.CropName,
    SUM(s.Quantity * s.UnitPrice) AS TotalRevenue
FROM Crops c
JOIN Plantings p ON c.CropID = p.CropID
JOIN Harvests h ON p.PlantingID = h.PlantingID
JOIN Sales s ON h.HarvestID = s.HarvestID
GROUP BY c.CropName
ORDER BY TotalRevenue DESC;


-- 7. Average harvest quantity by crop

SELECT
    c.CropName,
    AVG(h.Quantity) AS AverageHarvestQuantity
FROM Crops c
JOIN Plantings p ON c.CropID = p.CropID
JOIN Harvests h ON p.PlantingID = h.PlantingID
GROUP BY c.CropName
ORDER BY AverageHarvestQuantity DESC;


-- 8. Total planted area by crop

SELECT
    c.CropName,
    SUM(p.PlantedArea) AS TotalPlantedArea
FROM Crops c
JOIN Plantings p ON c.CropID = p.CropID
GROUP BY c.CropName
ORDER BY TotalPlantedArea DESC;


-- 9. Harvest quality distribution

SELECT
    Quality,
    COUNT(*) AS HarvestCount,
    SUM(Quantity) AS TotalQuantity
FROM Harvests
GROUP BY Quality
ORDER BY HarvestCount DESC;


-- 10. Total agricultural input usage by input type

SELECT
    i.InputTypeID,
    i.InputName,
    SUM(u.Quantity) AS TotalInputQuantity
FROM InputTypes i
JOIN InputUsages u ON i.InputTypeID = u.InputTypeID
GROUP BY i.InputTypeID, i.InputName
ORDER BY TotalInputQuantity DESC;


-- 11. Average parcel area by farm

SELECT
    f.FarmName,
    AVG(p.Area) AS AverageParcelArea,
    COUNT(p.ParcelID) AS ParcelCount
FROM Farms f
JOIN Fields fi ON f.FarmID = fi.FarmID
JOIN Parcels p ON fi.FieldID = p.FieldID
GROUP BY f.FarmName
ORDER BY AverageParcelArea DESC;


-- 12. Total transportation costs by vehicle

SELECT
    v.VehicleID,
    SUM(t.TransportCost) AS TotalTransportCost,
    SUM(t.Distance) AS TotalDistance,
    COUNT(t.TransportID) AS TransportCount
FROM Vehicles v
JOIN Transports t ON v.VehicleID = t.VehicleID
GROUP BY v.VehicleID
ORDER BY TotalTransportCost DESC;


-- 13. Total sales revenue by farm

SELECT
    f.FarmName,
    SUM(s.Quantity * s.UnitPrice) AS TotalRevenue
FROM Farms f
JOIN Fields fi ON f.FarmID = fi.FarmID
JOIN Parcels p ON fi.FieldID = p.FieldID
JOIN Plantings pl ON p.ParcelID = pl.ParcelID
JOIN Harvests h ON pl.PlantingID = h.PlantingID
JOIN Sales s ON h.HarvestID = s.HarvestID
GROUP BY f.FarmName
ORDER BY TotalRevenue DESC;


-- 14. Production cost, revenue and profit by farm

WITH FarmExpenses AS
(
    SELECT
        f.FarmID,
        SUM(e.Amount) AS TotalProductionCost
    FROM Farms f
    JOIN Fields fi ON f.FarmID = fi.FarmID
    JOIN Parcels p ON fi.FieldID = p.FieldID
    JOIN Plantings pl ON p.ParcelID = pl.ParcelID
    JOIN Expenses e ON pl.PlantingID = e.PlantingID
    GROUP BY f.FarmID
),
FarmRevenue AS
(
    SELECT
        f.FarmID,
        SUM(s.Quantity * s.UnitPrice) AS TotalRevenue
    FROM Farms f
    JOIN Fields fi ON f.FarmID = fi.FarmID
    JOIN Parcels p ON fi.FieldID = p.FieldID
    JOIN Plantings pl ON p.ParcelID = pl.ParcelID
    JOIN Harvests h ON pl.PlantingID = h.PlantingID
    JOIN Sales s ON h.HarvestID = s.HarvestID
    GROUP BY f.FarmID
),
FarmTransport AS
(
    SELECT
        f.FarmID,
        SUM(t.TransportCost) AS TotalTransportCost
    FROM Farms f
    JOIN Fields fi ON f.FarmID = fi.FarmID
    JOIN Parcels p ON fi.FieldID = p.FieldID
    JOIN Plantings pl ON p.ParcelID = pl.ParcelID
    JOIN Harvests h ON pl.PlantingID = h.PlantingID
    JOIN Transports t ON h.HarvestID = t.HarvestID
    GROUP BY f.FarmID
)
SELECT
    f.FarmName,
    COALESCE(e.TotalProductionCost, 0) AS TotalProductionCost,
    COALESCE(r.TotalRevenue, 0) AS TotalRevenue,
    COALESCE(t.TotalTransportCost, 0) AS TotalTransportCost,
    COALESCE(r.TotalRevenue, 0)
      - COALESCE(e.TotalProductionCost, 0)
      - COALESCE(t.TotalTransportCost, 0) AS NetProfit
FROM Farms f
LEFT JOIN FarmExpenses e ON f.FarmID = e.FarmID
LEFT JOIN FarmRevenue r ON f.FarmID = r.FarmID
LEFT JOIN FarmTransport t ON f.FarmID = t.FarmID
ORDER BY NetProfit DESC;

-- 15. Weather records summary by parcel

SELECT
    p.ParcelID,
    p.ParcelCode,
    AVG(w.Temperature) AS AverageTemperature,
    AVG(w.Rainfall) AS AverageRainfall,
    COUNT(w.WeatherID) AS WeatherRecordCount
FROM Parcels p
JOIN WeatherRecords w ON p.ParcelID = w.ParcelID
GROUP BY p.ParcelID, p.ParcelCode
ORDER BY AverageRainfall DESC;