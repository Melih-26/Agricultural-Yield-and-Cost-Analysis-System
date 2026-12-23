# Agricultural Yield and Cost Analysis System (AYCAS)

## 1. Overview

The **Agricultural Yield and Cost Analysis System (AYCAS)** is a relational database project designed to manage agricultural operations and support data-driven decision-making.

The system centralizes information about farms, fields, parcels, crops, planting activities, agricultural inputs, expenses, weather conditions, harvests, transportation, and sales.

By connecting operational and financial data, AYCAS provides a structured foundation for analyzing agricultural production, monitoring costs, and evaluating crop yields.

## 2. Project Objectives

The main objectives of AYCAS are:

- Manage farm, field, and parcel information.
- Track crop planting activities across different agricultural seasons.
- Record agricultural input usage, including seeds and fertilizers.
- Monitor production expenses and operational costs.
- Store weather records for agricultural parcels.
- Track harvest quantities and product quality.
- Manage transportation operations and vehicle information.
- Record agricultural sales and revenue.
- Maintain data integrity through primary key and foreign key constraints.
- Provide a database structure suitable for agricultural data analysis.

## 3. Database Structure

The database consists of **14 relational tables**:

| Table | Description |
|---|---|
| Farms | Stores farm information. |
| Fields | Stores agricultural field information. |
| Parcels | Stores individual land parcel details. |
| Crops | Stores crop types. |
| Seasons | Stores agricultural season information. |
| Plantings | Records planting activities. |
| InputTypes | Stores agricultural input categories. |
| InputUsages | Records inputs used during planting activities. |
| Expenses | Stores agricultural production expenses. |
| WeatherRecords | Stores weather information for parcels. |
| Harvests | Records harvested products and quantities. |
| Vehicles | Stores transportation vehicle information. |
| Transports | Records harvest transportation operations. |
| Sales | Stores agricultural sales information. |

## 4. Entity Relationship Diagram (ERD)

The following Entity Relationship Diagram illustrates the database structure, including its 14 tables, primary keys, foreign keys, and relationships.

![AYCAS Entity Relationship Diagram](docs/AYCAS_ER_Diagram.png)

**ER Diagram (PDF):** [View or Download](docs/AYCAS_ER_Diagram.pdf)

## 5. Entity Relationships

The database uses primary keys (PK) and foreign keys (FK) to establish relationships and maintain referential integrity.

The main relationships are:

- Farms → Fields (One-to-Many)
- Fields → Parcels (One-to-Many)
- Parcels → Plantings (One-to-Many)
- Crops → Plantings (One-to-Many)
- Seasons → Plantings (One-to-Many)
- Plantings → InputUsages (One-to-Many)
- InputTypes → InputUsages (One-to-Many)
- Plantings → Expenses (One-to-Many)
- Parcels → WeatherRecords (One-to-Many)
- Plantings → Harvests (One-to-Many)
- Harvests → Transports (One-to-Many)
- Vehicles → Transports (One-to-Many)
- Harvests → Sales (One-to-Many)

## 6. Sample Data

The database contains **1,323 sample records** distributed across the 14 tables.

| Table | Number of Records |
|---|---:|
| Farms | 10 |
| Fields | 20 |
| Parcels | 60 |
| Crops | 10 |
| Seasons | 3 |
| Plantings | 60 |
| InputTypes | 10 |
| InputUsages | 180 |
| Expenses | 180 |
| WeatherRecords | 600 |
| Harvests | 60 |
| Vehicles | 10 |
| Transports | 60 |
| Sales | 60 |
| **Total** | **1,323** |

The sample data represents an agricultural scenario based on the Kayseri region of Türkiye. All records are simulated and prepared for academic and database development purposes.

## 7. Technologies Used

- **Microsoft SQL Server 2025** – Relational database management system.
- **SQL** – Database creation, data insertion, and data management.
- **SQL Server Management Studio (SSMS)** – Database development and administration.
- **Visual Studio Code** – SQL script editing.
- **Git** – Version control.
- **GitHub** – Source code hosting and project collaboration.

## 8. Project Folder Structure

```text
AYCAS/
│
├── database/
│   ├── AYCAS_CreateDatabase.sql
│   └── AYCAS_InsertData.sql
│
├── docs/
│   ├── AYCAS_ER_Diagram.pdf
│   └── AYCAS_ER_Diagram.png
│
├── queries/
│
├── screenshots/
│
└── README.md
```

## 9. Installation and Usage

### Prerequisites

- Microsoft SQL Server 2025
- SQL Server Management Studio (SSMS)

### Database Setup

1. Clone or download this repository.
2. Open SQL Server Management Studio.
3. Open `database/AYCAS_CreateDatabase.sql`.
4. Execute the script to create the database and its tables.
5. Open `database/AYCAS_InsertData.sql`.
6. Execute the insert script to populate the newly created database with sample data.
7. Explore the database tables and relationships using SSMS.

**Important:** The insert script is intended to be executed against a newly created, empty AYCAS database. Running it again on a database that already contains the sample records may result in duplicate records or constraint violations.

## 10. Project Status

AYCAS is an academic database project developed to demonstrate relational database design, SQL programming, data management, and agricultural data modeling.

The project includes database creation scripts, sample data, a relational schema with 14 tables, and an Entity Relationship Diagram.

---

**Project Name:** Agricultural Yield and Cost Analysis System (AYCAS)  
**Database:** AYCAS_DB  
**Region:** Kayseri, Türkiye  
**Purpose:** Academic Database Project