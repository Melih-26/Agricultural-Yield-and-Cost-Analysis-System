/*
    AYCAS - Agricultural Yield and Cost Analysis System
    Microsoft SQL Server - Initial database schema
    14 core tables

    Run this script in SQL Server Management Studio (SSMS).
    It creates the database if it does not already exist.
    Existing tables are not dropped or overwritten.
*/

IF DB_ID(N'AYCAS_DB') IS NULL
BEGIN
    CREATE DATABASE AYCAS_DB;
END
GO

USE AYCAS_DB;
GO

/* 1. Farms */
IF OBJECT_ID(N'dbo.Farms', N'U') IS NULL
BEGIN
    CREATE TABLE dbo.Farms
    (
        FarmID          INT IDENTITY(1,1) NOT NULL,
        FarmName        NVARCHAR(100) NOT NULL,
        OwnerName       NVARCHAR(100) NOT NULL,
        Location        NVARCHAR(150) NOT NULL,
        TotalArea       DECIMAL(12,2) NOT NULL,
        Phone           VARCHAR(20) NULL,
        EstablishedDate DATE NULL,

        CONSTRAINT PK_Farms PRIMARY KEY (FarmID),
        CONSTRAINT CK_Farms_TotalArea CHECK (TotalArea > 0)
    );
END
GO

/* 2. Fields */
IF OBJECT_ID(N'dbo.Fields', N'U') IS NULL
BEGIN
    CREATE TABLE dbo.Fields
    (
        FieldID     INT IDENTITY(1,1) NOT NULL,
        FarmID      INT NOT NULL,
        FieldName   NVARCHAR(100) NOT NULL,
        Area        DECIMAL(12,2) NOT NULL,

        CONSTRAINT PK_Fields PRIMARY KEY (FieldID),
        CONSTRAINT FK_Fields_Farms FOREIGN KEY (FarmID)
            REFERENCES dbo.Farms(FarmID),
        CONSTRAINT CK_Fields_Area CHECK (Area > 0)
    );
END
GO

/* 3. Parcels */
IF OBJECT_ID(N'dbo.Parcels', N'U') IS NULL
BEGIN
    CREATE TABLE dbo.Parcels
    (
        ParcelID    INT IDENTITY(1,1) NOT NULL,
        FieldID     INT NOT NULL,
        ParcelCode  NVARCHAR(30) NOT NULL,
        Area        DECIMAL(12,2) NOT NULL,
        SoilType    NVARCHAR(50) NULL,

        CONSTRAINT PK_Parcels PRIMARY KEY (ParcelID),
        CONSTRAINT FK_Parcels_Fields FOREIGN KEY (FieldID)
            REFERENCES dbo.Fields(FieldID),
        CONSTRAINT UQ_Parcels_Field_ParcelCode UNIQUE (FieldID, ParcelCode),
        CONSTRAINT CK_Parcels_Area CHECK (Area > 0)
    );
END
GO

/* 4. Crops */
IF OBJECT_ID(N'dbo.Crops', N'U') IS NULL
BEGIN
    CREATE TABLE dbo.Crops
    (
        CropID       INT IDENTITY(1,1) NOT NULL,
        CropName     NVARCHAR(100) NOT NULL,
        CropCategory NVARCHAR(50) NOT NULL,
        Unit         NVARCHAR(20) NOT NULL,

        CONSTRAINT PK_Crops PRIMARY KEY (CropID),
        CONSTRAINT UQ_Crops_CropName UNIQUE (CropName)
    );
END
GO

/* 5. Seasons */
IF OBJECT_ID(N'dbo.Seasons', N'U') IS NULL
BEGIN
    CREATE TABLE dbo.Seasons
    (
        SeasonID   INT IDENTITY(1,1) NOT NULL,
        SeasonName NVARCHAR(80) NOT NULL,
        StartDate  DATE NOT NULL,
        EndDate    DATE NOT NULL,

        CONSTRAINT PK_Seasons PRIMARY KEY (SeasonID),
        CONSTRAINT CK_Seasons_DateRange CHECK (EndDate >= StartDate),
        CONSTRAINT UQ_Seasons_Name_Start UNIQUE (SeasonName, StartDate)
    );
END
GO

/* 6. Plantings */
IF OBJECT_ID(N'dbo.Plantings', N'U') IS NULL
BEGIN
    CREATE TABLE dbo.Plantings
    (
        PlantingID   INT IDENTITY(1,1) NOT NULL,
        ParcelID     INT NOT NULL,
        CropID       INT NOT NULL,
        SeasonID     INT NOT NULL,
        PlantingDate DATE NOT NULL,
        PlantedArea  DECIMAL(12,2) NOT NULL,

        CONSTRAINT PK_Plantings PRIMARY KEY (PlantingID),
        CONSTRAINT FK_Plantings_Parcels FOREIGN KEY (ParcelID)
            REFERENCES dbo.Parcels(ParcelID),
        CONSTRAINT FK_Plantings_Crops FOREIGN KEY (CropID)
            REFERENCES dbo.Crops(CropID),
        CONSTRAINT FK_Plantings_Seasons FOREIGN KEY (SeasonID)
            REFERENCES dbo.Seasons(SeasonID),
        CONSTRAINT CK_Plantings_PlantedArea CHECK (PlantedArea > 0),
        CONSTRAINT UQ_Plantings_Parcel_Crop_Season UNIQUE (ParcelID, CropID, SeasonID)
    );
END
GO

/* 7. InputTypes */
IF OBJECT_ID(N'dbo.InputTypes', N'U') IS NULL
BEGIN
    CREATE TABLE dbo.InputTypes
    (
        InputTypeID  INT IDENTITY(1,1) NOT NULL,
        InputName    NVARCHAR(100) NOT NULL,
        InputCategory NVARCHAR(50) NOT NULL,
        Unit         NVARCHAR(20) NOT NULL,

        CONSTRAINT PK_InputTypes PRIMARY KEY (InputTypeID),
        CONSTRAINT UQ_InputTypes_Name_Category UNIQUE (InputName, InputCategory)
    );
END
GO

/* 8. InputUsages */
IF OBJECT_ID(N'dbo.InputUsages', N'U') IS NULL
BEGIN
    CREATE TABLE dbo.InputUsages
    (
        UsageID     INT IDENTITY(1,1) NOT NULL,
        PlantingID  INT NOT NULL,
        InputTypeID INT NOT NULL,
        Quantity    DECIMAL(12,3) NOT NULL,
        UnitPrice   DECIMAL(12,2) NOT NULL,

        CONSTRAINT PK_InputUsages PRIMARY KEY (UsageID),
        CONSTRAINT FK_InputUsages_Plantings FOREIGN KEY (PlantingID)
            REFERENCES dbo.Plantings(PlantingID),
        CONSTRAINT FK_InputUsages_InputTypes FOREIGN KEY (InputTypeID)
            REFERENCES dbo.InputTypes(InputTypeID),
        CONSTRAINT CK_InputUsages_Quantity CHECK (Quantity > 0),
        CONSTRAINT CK_InputUsages_UnitPrice CHECK (UnitPrice >= 0)
    );
END
GO

/* 9. Expenses */
IF OBJECT_ID(N'dbo.Expenses', N'U') IS NULL
BEGIN
    CREATE TABLE dbo.Expenses
    (
        ExpenseID   INT IDENTITY(1,1) NOT NULL,
        PlantingID  INT NOT NULL,
        ExpenseType NVARCHAR(60) NOT NULL,
        Amount      DECIMAL(12,2) NOT NULL,
        ExpenseDate DATE NOT NULL,

        CONSTRAINT PK_Expenses PRIMARY KEY (ExpenseID),
        CONSTRAINT FK_Expenses_Plantings FOREIGN KEY (PlantingID)
            REFERENCES dbo.Plantings(PlantingID),
        CONSTRAINT CK_Expenses_Amount CHECK (Amount >= 0)
    );
END
GO

/* 10. WeatherRecords */
IF OBJECT_ID(N'dbo.WeatherRecords', N'U') IS NULL
BEGIN
    CREATE TABLE dbo.WeatherRecords
    (
        WeatherID   INT IDENTITY(1,1) NOT NULL,
        ParcelID    INT NOT NULL,
        RecordDate  DATE NOT NULL,
        Temperature DECIMAL(5,2) NULL,
        Rainfall    DECIMAL(8,2) NULL,
        Humidity    DECIMAL(5,2) NULL,

        CONSTRAINT PK_WeatherRecords PRIMARY KEY (WeatherID),
        CONSTRAINT FK_WeatherRecords_Parcels FOREIGN KEY (ParcelID)
            REFERENCES dbo.Parcels(ParcelID),
        CONSTRAINT UQ_WeatherRecords_Parcel_Date UNIQUE (ParcelID, RecordDate),
        CONSTRAINT CK_WeatherRecords_Rainfall CHECK (Rainfall IS NULL OR Rainfall >= 0),
        CONSTRAINT CK_WeatherRecords_Humidity CHECK (Humidity IS NULL OR (Humidity BETWEEN 0 AND 100))
    );
END
GO

/* 11. Harvests */
IF OBJECT_ID(N'dbo.Harvests', N'U') IS NULL
BEGIN
    CREATE TABLE dbo.Harvests
    (
        HarvestID   INT IDENTITY(1,1) NOT NULL,
        PlantingID  INT NOT NULL,
        HarvestDate DATE NOT NULL,
        Quantity    DECIMAL(12,3) NOT NULL,
        Quality     NVARCHAR(50) NULL,

        CONSTRAINT PK_Harvests PRIMARY KEY (HarvestID),
        CONSTRAINT FK_Harvests_Plantings FOREIGN KEY (PlantingID)
            REFERENCES dbo.Plantings(PlantingID),
        CONSTRAINT CK_Harvests_Quantity CHECK (Quantity > 0)
    );
END
GO

/* 12. Vehicles */
IF OBJECT_ID(N'dbo.Vehicles', N'U') IS NULL
BEGIN
    CREATE TABLE dbo.Vehicles
    (
        VehicleID   INT IDENTITY(1,1) NOT NULL,
        PlateNumber NVARCHAR(20) NOT NULL,
        VehicleType NVARCHAR(50) NOT NULL,
        Capacity    DECIMAL(12,2) NOT NULL,

        CONSTRAINT PK_Vehicles PRIMARY KEY (VehicleID),
        CONSTRAINT UQ_Vehicles_PlateNumber UNIQUE (PlateNumber),
        CONSTRAINT CK_Vehicles_Capacity CHECK (Capacity > 0)
    );
END
GO

/* 13. Transports */
IF OBJECT_ID(N'dbo.Transports', N'U') IS NULL
BEGIN
    CREATE TABLE dbo.Transports
    (
        TransportID   INT IDENTITY(1,1) NOT NULL,
        HarvestID     INT NOT NULL,
        VehicleID     INT NOT NULL,
        Distance      DECIMAL(10,2) NOT NULL,
        TransportCost DECIMAL(12,2) NOT NULL,
        TransportDate DATE NOT NULL,

        CONSTRAINT PK_Transports PRIMARY KEY (TransportID),
        CONSTRAINT FK_Transports_Harvests FOREIGN KEY (HarvestID)
            REFERENCES dbo.Harvests(HarvestID),
        CONSTRAINT FK_Transports_Vehicles FOREIGN KEY (VehicleID)
            REFERENCES dbo.Vehicles(VehicleID),
        CONSTRAINT CK_Transports_Distance CHECK (Distance >= 0),
        CONSTRAINT CK_Transports_Cost CHECK (TransportCost >= 0)
    );
END
GO

/* 14. Sales */
IF OBJECT_ID(N'dbo.Sales', N'U') IS NULL
BEGIN
    CREATE TABLE dbo.Sales
    (
        SaleID      INT IDENTITY(1,1) NOT NULL,
        HarvestID   INT NOT NULL,
        SaleDate    DATE NOT NULL,
        Quantity    DECIMAL(12,3) NOT NULL,
        UnitPrice   DECIMAL(12,2) NOT NULL,
        TotalAmount AS (CONVERT(DECIMAL(14,2), Quantity * UnitPrice)) PERSISTED,

        CONSTRAINT PK_Sales PRIMARY KEY (SaleID),
        CONSTRAINT FK_Sales_Harvests FOREIGN KEY (HarvestID)
            REFERENCES dbo.Harvests(HarvestID),
        CONSTRAINT CK_Sales_Quantity CHECK (Quantity > 0),
        CONSTRAINT CK_Sales_UnitPrice CHECK (UnitPrice >= 0)
    );
END
GO

/* Foreign-key indexes for common joins */
IF NOT EXISTS (SELECT 1 FROM sys.indexes WHERE name = N'IX_Fields_FarmID' AND object_id = OBJECT_ID(N'dbo.Fields'))
    CREATE INDEX IX_Fields_FarmID ON dbo.Fields(FarmID);
GO
IF NOT EXISTS (SELECT 1 FROM sys.indexes WHERE name = N'IX_Parcels_FieldID' AND object_id = OBJECT_ID(N'dbo.Parcels'))
    CREATE INDEX IX_Parcels_FieldID ON dbo.Parcels(FieldID);
GO
IF NOT EXISTS (SELECT 1 FROM sys.indexes WHERE name = N'IX_Plantings_ParcelID' AND object_id = OBJECT_ID(N'dbo.Plantings'))
    CREATE INDEX IX_Plantings_ParcelID ON dbo.Plantings(ParcelID);
GO
IF NOT EXISTS (SELECT 1 FROM sys.indexes WHERE name = N'IX_Plantings_CropID' AND object_id = OBJECT_ID(N'dbo.Plantings'))
    CREATE INDEX IX_Plantings_CropID ON dbo.Plantings(CropID);
GO
IF NOT EXISTS (SELECT 1 FROM sys.indexes WHERE name = N'IX_Plantings_SeasonID' AND object_id = OBJECT_ID(N'dbo.Plantings'))
    CREATE INDEX IX_Plantings_SeasonID ON dbo.Plantings(SeasonID);
GO
IF NOT EXISTS (SELECT 1 FROM sys.indexes WHERE name = N'IX_InputUsages_PlantingID' AND object_id = OBJECT_ID(N'dbo.InputUsages'))
    CREATE INDEX IX_InputUsages_PlantingID ON dbo.InputUsages(PlantingID);
GO
IF NOT EXISTS (SELECT 1 FROM sys.indexes WHERE name = N'IX_Expenses_PlantingID' AND object_id = OBJECT_ID(N'dbo.Expenses'))
    CREATE INDEX IX_Expenses_PlantingID ON dbo.Expenses(PlantingID);
GO
IF NOT EXISTS (SELECT 1 FROM sys.indexes WHERE name = N'IX_Harvests_PlantingID' AND object_id = OBJECT_ID(N'dbo.Harvests'))
    CREATE INDEX IX_Harvests_PlantingID ON dbo.Harvests(PlantingID);
GO
IF NOT EXISTS (SELECT 1 FROM sys.indexes WHERE name = N'IX_Sales_HarvestID' AND object_id = OBJECT_ID(N'dbo.Sales'))
    CREATE INDEX IX_Sales_HarvestID ON dbo.Sales(HarvestID);
GO

/* Verify table creation */
SELECT
    s.name AS SchemaName,
    t.name AS TableName
FROM sys.tables AS t
INNER JOIN sys.schemas AS s ON s.schema_id = t.schema_id
WHERE s.name = N'dbo'
  AND t.name IN
  (
      N'Farms', N'Fields', N'Parcels', N'Crops', N'Seasons',
      N'Plantings', N'InputTypes', N'InputUsages', N'Expenses',
      N'WeatherRecords', N'Harvests', N'Vehicles', N'Transports', N'Sales'
  )
ORDER BY t.name;
GO
