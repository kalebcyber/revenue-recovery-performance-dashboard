# Revenue Recovery & Carrier Performance Dashboard

![PostgreSQL](https://img.shields.io/badge/PostgreSQL-Database-336791)
![Power BI](https://img.shields.io/badge/Power%20BI-Analytics-F2C811)
![Excel](https://img.shields.io/badge/Excel-Reconciliation-217346)
![SQL](https://img.shields.io/badge/SQL-Validation-4479A1)
![DAX](https://img.shields.io/badge/DAX-Data%20Modeling-blue)

## Project Overview

An end-to-end business intelligence and financial reporting solution designed for Less-than-Truckload (LTL) freight operations.

The solution integrates PostgreSQL, Microsoft Power BI, Power Query, DAX, and Microsoft Excel to analyze freight billing adjustments, identify potential revenue recovery opportunities, and validate financial reporting accuracy.

This project builds directly upon Project 01, the LTL Freight Management & Revenue Recovery Database.

The business logic is informed by professional experience in LTL freight operations and Weight and Research.

All data and financial results are synthetic.

## Executive Dashboard

![Revenue Recovery Overview](screenshots/02_revenue_recovery_overview.png)

## Business Objectives

- Quantify potential freight revenue recovery.
- Analyze positive and negative billing adjustments.
- Identify major contributors to revenue discrepancies.
- Evaluate revenue adjustments across freight terminals.
- Validate shipment-level data integrity.
- Reconcile financial results across multiple reporting platforms.
- Support data-driven operational decision-making.

## Technology Stack

| Technology | Purpose |
|---|---|
| PostgreSQL | Relational database and reporting source |
| SQL | Data extraction, aggregation, and validation |
| Microsoft Power BI | Interactive business intelligence reporting |
| Power Query | Data transformation and preparation |
| DAX | Calculated measures and KPI development |
| Microsoft Excel | Financial reconciliation and analytical reporting |
| Git | Version control |
| GitHub | Project documentation and portfolio presentation |

## System Architecture

```mermaid
flowchart TD
    A[PostgreSQL Freight Database] --> B[Power Query]
    B --> C[Power BI Semantic Model]
    C --> D[DAX Measures]
    D --> E[Interactive Dashboard]
    A --> F[SQL Validation]
    A --> G[CSV Data Exports]
    G --> H[Excel Reconciliation]
    F --> I[Cross-Platform Validation]
    E --> I
    H --> I
```

The architecture separates operational data storage, data transformation, analytical modeling, reporting, and financial validation.

## Dataset Overview

The underlying database was developed in Project 01 and contains 12 relational tables supporting freight operations.

| Dataset | Record Count |
|---|---:|
| Shipments | 10,000 |
| Shipment Items | 15,000 |
| Inspections | 3,000 |
| Customers | 500 |
| Freight Terminals | 25 |
| Employees | 100 |
| Revenue Adjustments | 2,212 |

## Key Performance Indicators

| KPI | Validated Result |
|---|---:|
| Net Revenue Adjustment | $337,944.30 |
| Total Adjustments | 2,212 |
| Adjusted Shipments | 1,956 |
| Average Adjustment | $152.78 |
| Unresolved Shipment Mappings | 0 |
| Orphaned Adjustments | 0 |

Financial values represent simulated potential billing corrections rather than collected revenue.

## Revenue Adjustment Analysis

| Adjustment Type | Net Adjustment | Count | Average |
|---|---:|---:|---:|
| Extreme Length | $20,000.00 | 160 | $125.00 |
| Linear Footage | $64,409.28 | 375 | $171.76 |
| Reclassification | -$16,154.25 | 474 | -$34.08 |
| Reweigh | $192,400.54 | 865 | $222.43 |
| Weight and Class | $77,288.73 | 338 | $228.66 |
| **Grand Total** | **$337,944.30** | **2,212** | **$152.78** |

## Key Business Findings

- Reweigh adjustments represent the largest contributor to net potential revenue recovery, accounting for approximately 56.9% of the total.
- Weight and Class adjustments produce the highest average adjustment among the five categories.
- Linear Footage adjustments represent approximately $64,409 in potential billing corrections.
- Reclassification produces a negative net adjustment, demonstrating the importance of accounting for both positive and negative billing corrections.
- All revenue adjustment records successfully resolve to valid shipment records.

These findings demonstrate how freight auditing data can support financial accuracy and operational decision-making.

## Power BI Implementation

The interactive dashboard includes:

- Six executive KPI cards.
- Revenue adjustments by adjustment type.
- Monthly revenue adjustment trends.
- Terminal-level revenue adjustment analysis.
- Shipment date range filtering.
- Adjustment type filtering.
- Freight terminal filtering.
- Interactive cross-filtering.
- Reusable DAX measures.

The semantic model integrates relational freight data while supporting shipment-level and adjustment-level reporting.

## Excel Financial Reconciliation

The Excel workbook provides an independent analytical and financial validation layer.

Implemented Excel capabilities include:

- PivotTables.
- SUMIFS.
- COUNTIFS.
- XLOOKUP.
- Financial reconciliation formulas.
- Shipment reference validation.
- Adjustment category analysis.
- Currency and accounting formatting.
- Structured analytical worksheets.

### Financial Reconciliation

![Excel Financial Reconciliation](screenshots/05_excel_financial_reconciliation.png)

### Adjustment Analysis

![Excel Adjustment Analysis](screenshots/06_excel_adjustment_analysis.png)

### Revenue Summary

![Excel Revenue Summary](screenshots/07_excel_revenue_summary.png)

## SQL Validation

PostgreSQL queries independently validate dashboard calculations and financial reporting results.

Validation includes:

- Total revenue adjustment amounts.
- Total adjustment counts.
- Average adjustment amounts.
- Distinct adjusted shipments.
- Unresolved shipment mappings.
- Orphaned adjustment records.
- Financial aggregation by adjustment category.

### Financial KPI Validation

![Financial KPI Validation](screenshots/03_sql_financial_kpi_validation.png)

### Shipment KPI Validation

![Shipment KPI Validation](screenshots/04_sql_shipment_kpi_validation.png)

### Adjustment Type Validation

![Adjustment Type Validation](screenshots/08_sql_adjustment_type_validation.png)

## Cross-Platform Validation Results

| Financial KPI | PostgreSQL | Power BI | Excel |
|---|---:|---:|---:|
| Net Revenue Adjustment | $337,944.30 | $337,944.30 | $337,944.30 |
| Total Adjustments | 2,212 | 2,212 | 2,212 |
| Average Adjustment | $152.78 | $152.78 | $152.78 |

The three reporting platforms produced matching financial results for the validated dataset.

## Data Quality and Security

- Read-only PostgreSQL reporting access.
- Restricted database permissions.
- Synthetic operational data.
- Shipment relationship validation.
- Unresolved and orphaned record detection.
- Independent financial reconciliation.
- Local development environment.
- No production or confidential employer data.

## Repository Structure

```text
revenue-recovery-performance-dashboard/
|
|-- architecture/
|   `-- dashboard_architecture.md
|
|-- data/
|   |-- revenue_adjustments_export.csv
|   |-- revenue_recovery_reconciliation.xlsx
|   `-- shipment_reference_export.csv
|
|-- documentation/
|   |-- business_requirements.md
|   `-- business_findings.md
|
|-- powerbi/
|   `-- revenue_recovery_dashboard.pbix
|
|-- screenshots/
|   `-- Project implementation evidence
|
|-- sql/
|   `-- kpi_validation.sql
|
|-- tests/
|   `-- validation_results.md
|
|-- .gitignore
`-- README.md
```

## Project Deliverables

- [Power BI Dashboard](powerbi/revenue_recovery_dashboard.pbix)
- [Excel Reconciliation Workbook](data/revenue_recovery_reconciliation.xlsx)
- [SQL Validation Script](sql/kpi_validation.sql)
- [Dashboard Architecture](architecture/dashboard_architecture.md)
- [Business Requirements](documentation/business_requirements.md)
- [Business Findings](documentation/business_findings.md)
- [Validation Results](tests/validation_results.md)

## Reproduction Instructions

1. Set up the PostgreSQL database from Project 01.
2. Configure a restricted, read-only reporting account.
3. Open the PBIX file in Microsoft Power BI Desktop.
4. Update the PostgreSQL connection settings for the local environment.
5. Authenticate using the reporting account.
6. Refresh the imported dataset.
7. Execute the SQL validation script against the source database.
8. Open the Excel reconciliation workbook and compare the financial results.

The included Power BI file contains imported data. Refreshing the dashboard requires access to a compatible PostgreSQL database.

## Scope and Limitations

The dataset represents a single simulated LTL freight carrier.

Carrier performance is evaluated through internal terminal-level and shipment-level reporting rather than comparisons across multiple carriers.

On-time delivery and carrier profitability are excluded because the source database does not contain sufficient supporting data.

The implemented reporting scope focuses on revenue adjustments, financial reconciliation, and shipment data integrity.

## Future Enhancements

- Dedicated transportation performance reporting.
- Weight and Research inspector performance analytics.
- Customer-level revenue analysis.
- Advanced drill-through reporting.
- Automated data refresh.
- Multi-carrier performance benchmarking.
- Production deployment and monitoring.

## Skills Demonstrated

- Supply Chain Analytics
- Transportation Analytics
- Freight Auditing
- Revenue Recovery Analysis
- Business Intelligence
- Financial Reconciliation
- SQL Data Analysis
- Power BI Dashboard Development
- DAX
- Power Query
- Advanced Excel
- Relational Data Modeling
- Data Quality Validation
- Business Requirements Documentation
- Database Access Control

## Related Project

[Project 01 - LTL Freight Management & Revenue Recovery Database](https://github.com/kalebcyber/ltl-freight-management-system)

## Author

**Kaleb Dyess**

Bachelor of Science in Information Science & Technology  
University of Wisconsin-Milwaukee

Supply Chain Systems | Transportation Analytics | Business Intelligence

---

Project 02 | Supply Chain Systems Portfolio | December 2026
