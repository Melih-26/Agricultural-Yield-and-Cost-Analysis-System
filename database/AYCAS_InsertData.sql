USE AYCAS_DB;
GO

-- AYCAS sample data insertion script
-- All records are simulated for academic purposes.

SELECT DB_NAME() AS CurrentDatabase;
GO

INSERT INTO Farms
    (FarmName, OwnerName, Location, TotalArea)
VALUES
    ('Kayseri Tarim Isletmesi 1', 'Ahmet Yilmaz', 'Kocasinan', 250.50),
    ('Kayseri Tarim Isletmesi 2', 'Mehmet Demir', 'Melikgazi', 180.00),
    ('Kayseri Tarim Isletmesi 3', 'Ali Kaya', 'Talas', 320.75),
    ('Kayseri Tarim Isletmesi 4', 'Hasan Celik', 'Develi', 410.00),
    ('Kayseri Tarim Isletmesi 5', 'Mustafa Sahin', 'Yahyali', 150.25),
    ('Kayseri Tarim Isletmesi 6', 'Osman Aydin', 'Bunyan', 275.00),
    ('Kayseri Tarim Isletmesi 7', 'Ibrahim Arslan', 'Incesu', 190.50),
    ('Kayseri Tarim Isletmesi 8', 'Murat Koc', 'Tomarza', 350.00),
    ('Kayseri Tarim Isletmesi 9', 'Yusuf Kurt', 'Pinarbasi', 500.00),
    ('Kayseri Tarim Isletmesi 10', 'Emre Ozdemir', 'Hacilar', 120.00);

INSERT INTO Fields (FarmID, FieldName, Area)
VALUES
(1, 'Kocasinan Kuzey Tarlasi', 100.50),
(1, 'Kocasinan Guney Tarlasi', 150.00),
(2, 'Melikgazi Merkez Tarlasi', 80.00),
(2, 'Melikgazi Dogu Tarlasi', 100.00),
(3, 'Talas Yukari Tarlasi', 120.75),
(3, 'Talas Asagi Tarlasi', 200.00),
(4, 'Develi Buyuk Tarla', 210.00),
(4, 'Develi Kucuk Tarla', 200.00),
(5, 'Yahyali Elma Tarlasi', 70.25),
(5, 'Yahyali Tahil Tarlasi', 80.00),
(6, 'Bunyan Kuzey Tarlasi', 125.00),
(6, 'Bunyan Guney Tarlasi', 150.00),
(7, 'Incesu Merkez Tarlasi', 90.00),
(7, 'Incesu Dogu Tarlasi', 100.50),
(8, 'Tomarza Buyuk Tarla', 175.00),
(8, 'Tomarza Kucuk Tarla', 170.00),
(9, 'Pinarbasi Yukari Tarlasi', 250.00),
(9, 'Pinarbasi Asagi Tarlasi', 240.00),
(10, 'Hacilar Merkez Tarlasi', 55.00),
(10, 'Hacilar Bag Tarlasi', 60.00);

INSERT INTO Parcels (FieldID, ParcelCode, Area, SoilType)
VALUES
(1, 'KOC-01', 30.00, 'Clay'),
(1, 'KOC-02', 35.00, 'Loamy'),
(1, 'KOC-03', 35.50, 'Sandy'),
(2, 'KOC-04', 50.00, 'Loamy'),
(2, 'KOC-05', 50.00, 'Clay'),
(2, 'KOC-06', 50.00, 'Sandy'),
(3, 'MEL-01', 25.00, 'Loamy'),
(3, 'MEL-02', 25.00, 'Clay'),
(3, 'MEL-03', 30.00, 'Loamy'),
(4, 'MEL-04', 30.00, 'Sandy'),
(4, 'MEL-05', 35.00, 'Loamy'),
(4, 'MEL-06', 35.00, 'Clay'),
(5, 'TAL-01', 40.00, 'Loamy'),
(5, 'TAL-02', 40.00, 'Clay'),
(5, 'TAL-03', 40.75, 'Sandy'),
(6, 'TAL-04', 65.00, 'Loamy'),
(6, 'TAL-05', 65.00, 'Clay'),
(6, 'TAL-06', 70.00, 'Sandy'),
(7, 'DEV-01', 70.00, 'Clay'),
(7, 'DEV-02', 70.00, 'Loamy'),
(7, 'DEV-03', 70.00, 'Sandy'),
(8, 'DEV-04', 65.00, 'Loamy'),
(8, 'DEV-05', 65.00, 'Clay'),
(8, 'DEV-06', 70.00, 'Sandy'),
(9, 'YAH-01', 20.00, 'Loamy'),
(9, 'YAH-02', 25.00, 'Clay'),
(9, 'YAH-03', 25.25, 'Sandy'),
(10, 'YAH-04', 25.00, 'Loamy'),
(10, 'YAH-05', 25.00, 'Clay'),
(10, 'YAH-06', 30.00, 'Sandy'),
(11, 'BUN-01', 40.00, 'Clay'),
(11, 'BUN-02', 42.00, 'Loamy'),
(11, 'BUN-03', 43.00, 'Sandy'),
(12, 'BUN-04', 50.00, 'Loamy'),
(12, 'BUN-05', 50.00, 'Clay'),
(12, 'BUN-06', 50.00, 'Sandy'),
(13, 'INC-01', 30.00, 'Loamy'),
(13, 'INC-02', 30.00, 'Clay'),
(13, 'INC-03', 30.00, 'Sandy'),
(14, 'INC-04', 35.00, 'Loamy'),
(14, 'INC-05', 32.00, 'Clay'),
(14, 'INC-06', 33.50, 'Sandy'),
(15, 'TOM-01', 55.00, 'Clay'),
(15, 'TOM-02', 60.00, 'Loamy'),
(15, 'TOM-03', 60.00, 'Sandy'),
(16, 'TOM-04', 55.00, 'Loamy'),
(16, 'TOM-05', 55.00, 'Clay'),
(16, 'TOM-06', 60.00, 'Sandy'),
(17, 'PIN-01', 80.00, 'Clay'),
(17, 'PIN-02', 80.00, 'Loamy'),
(17, 'PIN-03', 90.00, 'Sandy'),
(18, 'PIN-04', 80.00, 'Loamy'),
(18, 'PIN-05', 80.00, 'Clay'),
(18, 'PIN-06', 80.00, 'Sandy'),
(19, 'HAC-01', 18.00, 'Loamy'),
(19, 'HAC-02', 18.00, 'Clay'),
(19, 'HAC-03', 19.00, 'Sandy'),
(20, 'HAC-04', 20.00, 'Loamy'),
(20, 'HAC-05', 20.00, 'Clay'),
(20, 'HAC-06', 20.00, 'Sandy');


INSERT INTO Crops (CropName, CropCategory, Unit)
VALUES
('Wheat', 'Cereal', 'Ton'),
('Barley', 'Cereal', 'Ton'),
('Sugar Beet', 'Industrial Crop', 'Ton'),
('Potato', 'Vegetable', 'Ton'),
('Corn', 'Cereal', 'Ton'),
('Sunflower', 'Oilseed', 'Ton'),
('Apple', 'Fruit', 'Ton'),
('Grape', 'Fruit', 'Ton'),
('Chickpea', 'Legume', 'Ton'),
('Dry Bean', 'Legume', 'Ton');

INSERT INTO Seasons (SeasonName, StartDate, EndDate)
VALUES
('2024-2025', '2024-09-01', '2025-08-31'),
('2025-2026', '2025-09-01', '2026-08-31'),
('2026-2027', '2026-09-01', '2027-08-31');

INSERT INTO Plantings
    (ParcelID, CropID, SeasonID, PlantingDate, PlantedArea)
VALUES
(1, 1, 1, '2024-10-10', 30.00),
(2, 2, 1, '2024-10-15', 35.00),
(3, 1, 1, '2024-10-20', 35.50),
(4, 3, 1, '2025-04-01', 30.00),
(5, 4, 1, '2025-04-05', 35.00),
(6, 5, 1, '2025-04-10', 35.00),
(7, 6, 1, '2025-04-15', 25.00),
(8, 7, 1, '2025-04-20', 25.00),
(9, 8, 1, '2025-04-25', 30.00),
(10, 9, 1, '2025-04-28', 30.00),
(11, 10, 1, '2025-05-01', 35.00),
(12, 1, 1, '2025-05-05', 35.00),
(13, 2, 2, '2025-10-10', 40.00),
(14, 3, 2, '2025-10-15', 40.00),
(15, 4, 2, '2025-10-20', 40.00),
(16, 5, 2, '2026-04-01', 65.00),
(17, 6, 2, '2026-04-05', 65.00),
(18, 7, 2, '2026-04-10', 70.00),
(19, 8, 2, '2026-04-15', 65.00),
(20, 9, 2, '2026-04-20', 65.00),
(21, 10, 2, '2026-04-25', 70.00),
(22, 1, 2, '2026-04-28', 20.00),
(23, 2, 2, '2026-05-01', 25.00),
(24, 3, 2, '2026-05-05', 25.25),
(25, 4, 3, '2026-10-10', 20.00),
(26, 5, 3, '2026-10-15', 25.00),
(27, 6, 3, '2026-10-20', 25.25),
(28, 7, 3, '2026-10-25', 25.00),
(29, 8, 3, '2026-10-28', 25.00),
(30, 9, 3, '2026-11-01', 30.00),
(31, 1, 1, '2025-04-10', 40.00),
(32, 2, 1, '2025-04-15', 42.00),
(33, 3, 1, '2025-04-20', 43.00),
(34, 4, 1, '2025-04-25', 50.00),
(35, 5, 1, '2025-05-01', 50.00),
(36, 6, 1, '2025-05-05', 50.00),
(37, 7, 1, '2025-05-10', 30.00),
(38, 8, 1, '2025-05-15', 30.00),
(39, 9, 1, '2025-05-20', 30.00),
(40, 10, 1,'2025-05-25', 35.00),
(41, 1, 1, '2025-05-30', 32.00),
(42, 2, 1, '2025-06-01', 33.50),
(43, 3, 2, '2025-10-10', 55.00),
(44, 4, 2, '2025-10-15', 60.00),
(45, 5, 2, '2025-10-20', 60.00),
(46, 6, 2, '2025-10-25', 55.00),
(47, 7, 2, '2025-10-30', 55.00),
(48, 8, 2, '2025-11-05', 60.00),
(49, 9, 2, '2025-11-10', 80.00),
(50, 10, 2,'2025-11-15', 80.00),
(51, 1, 2, '2025-11-20', 90.00),
(52, 2, 2, '2025-11-25', 80.00),
(53, 3, 2, '2025-11-30', 80.00),
(54, 4, 2, '2025-12-05', 80.00),
(55, 5, 3, '2026-04-10', 18.00),
(56, 6, 3, '2026-04-15', 18.00),
(57, 7, 3, '2026-04-20', 19.00),
(58, 8, 3, '2026-04-25', 20.00),
(59, 9, 3, '2026-04-30', 20.00),
(60, 10, 3, '2026-05-05', 20.00);

INSERT INTO InputTypes (InputName, InputCategory, Unit)
VALUES
('Urea Fertilizer', 'Fertilizer', 'Kg'),
('DAP Fertilizer', 'Fertilizer', 'Kg'),
('NPK Fertilizer', 'Fertilizer', 'Kg'),
('Organic Fertilizer', 'Fertilizer', 'Kg'),
('Herbicide', 'Pesticide', 'Liter'),
('Fungicide', 'Pesticide', 'Liter'),
('Insecticide', 'Pesticide', 'Liter'),
('Diesel', 'Fuel', 'Liter'),
('Wheat Seed', 'Seed', 'Kg'),
('Barley Seed', 'Seed', 'Kg');

INSERT INTO InputUsages
    (PlantingID, InputTypeID, Quantity, UnitPrice)
SELECT
    p.PlantingID,
    i.InputTypeID,
    CASE
        WHEN i.InputTypeID = 1 THEN 50.000
        WHEN i.InputTypeID = 8 THEN 20.000
        WHEN i.InputTypeID = 9 THEN 30.000
    END,
    CASE
        WHEN i.InputTypeID = 1 THEN 18.00
        WHEN i.InputTypeID = 8 THEN 45.00
        WHEN i.InputTypeID = 9 THEN 35.00
    END
FROM Plantings p
CROSS JOIN InputTypes i
WHERE i.InputTypeID IN (1, 8, 9);

INSERT INTO Expenses
    (PlantingID, ExpenseType, Amount, ExpenseDate)
SELECT
    p.PlantingID,
    e.ExpenseType,
    e.Amount,
    DATEADD(DAY, 10, p.PlantingDate)
FROM Plantings p
CROSS JOIN
(
    SELECT 'Labor' AS ExpenseType, CAST(1500.00 AS DECIMAL(12,2)) AS Amount
    UNION ALL
    SELECT 'Fuel', 900.00
    UNION ALL
    SELECT 'Machinery', 1200.00
) e;

INSERT INTO WeatherRecords
    (ParcelID, RecordDate, Temperature, Rainfall, Humidity)
SELECT
    p.ParcelID,
    DATEADD(DAY, d.DayNumber, '2025-04-01'),
    CAST(8 + (p.ParcelID % 12) + (d.DayNumber % 5) AS DECIMAL(5,2)),
    CAST((p.ParcelID * d.DayNumber) % 18 AS DECIMAL(8,2)),
    CAST(40 + ((p.ParcelID + d.DayNumber) % 45) AS DECIMAL(5,2))
FROM Parcels p
CROSS JOIN
(
    SELECT 0 AS DayNumber UNION ALL
    SELECT 1 UNION ALL
    SELECT 2 UNION ALL
    SELECT 3 UNION ALL
    SELECT 4 UNION ALL
    SELECT 5 UNION ALL
    SELECT 6 UNION ALL
    SELECT 7 UNION ALL
    SELECT 8 UNION ALL
    SELECT 9
) d;

INSERT INTO Harvests
    (PlantingID, HarvestDate, Quantity, Quality)
SELECT
    PlantingID,
    DATEADD(MONTH, 7, PlantingDate),
    CAST(PlantedArea * 2.5 AS DECIMAL(12,3)),
    CASE
        WHEN PlantingID % 3 = 0 THEN 'High'
        WHEN PlantingID % 3 = 1 THEN 'Medium'
        ELSE 'Standard'
    END
FROM Plantings;

INSERT INTO Vehicles (PlateNumber, VehicleType, Capacity)
VALUES
('38 ABC 101', 'Truck', 20.00),
('38 ABC 102', 'Truck', 15.00),
('38 ABC 103', 'Tractor', 5.00),
('38 ABC 104', 'Trailer', 25.00),
('38 ABC 105', 'Truck', 18.00),
('38 ABC 106', 'Tractor', 4.00),
('38 ABC 107', 'Trailer', 30.00),
('38 ABC 108', 'Truck', 12.00),
('38 ABC 109', 'Pickup', 2.00),
('38 ABC 110', 'Truck', 22.00);

INSERT INTO Transports
    (HarvestID, VehicleID, Distance, TransportCost, TransportDate)
SELECT
    h.HarvestID,
    ((h.HarvestID - 1) % 10) + 1,
    CAST(20 + (h.HarvestID % 8) * 5 AS DECIMAL(10,2)),
    CAST(500 + (h.HarvestID % 8) * 150 AS DECIMAL(12,2)),
    h.HarvestDate
FROM Harvests h;    

INSERT INTO Sales
    (HarvestID, SaleDate, Quantity, UnitPrice)
SELECT
    h.HarvestID,
    DATEADD(DAY, 3, h.HarvestDate),
    h.Quantity,
    CASE
        WHEN h.HarvestID % 3 = 0 THEN 12000.00
        WHEN h.HarvestID % 3 = 1 THEN 15000.00
        ELSE 18000.00
    END
FROM Harvests h;