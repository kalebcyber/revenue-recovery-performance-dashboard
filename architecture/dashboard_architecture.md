# Dashboard Architecture

## 1. Architecture Overview

The Revenue Recovery and Carrier Performance Dashboard uses a layered business intelligence architecture that separates operational data, data transformation, analytical modeling, reporting, and validation.

## 2. System Architecture

```mermaid
flowchart TD
    A[PostgreSQL LTL Freight Database] --> B[Data Extraction]
    B --> C[Power Query Transformation]
    C --> D[Power BI Semantic Model]
    D --> E[DAX Measures and KPIs]
    E --> F[Interactive Revenue Dashboard]
    A --> G[SQL Validation]
    B --> H[CSV Data Exports]
    H --> I[Excel Reconciliation and Analysis]
    G --> J[Cross-Platform Validation]
    F --> J
    I --> J
```

## 3. Data Source Layer

PostgreSQL database: `ltl_freight_db`

The source database contains 12 relational tables supporting freight shipments, inspections, customers, terminals, employees, billing adjustments, and audit operations.

The dashboard builds upon the LTL Freight Management and Revenue Recovery Database developed in Project 01.

All source data is synthetic.

## 4. Data Transformation Layer

Power Query supports the preparation of operational data for analytical reporting.

Transformation activities include:

- Data type standardization
- Column and table renaming
- Analytical table preparation
- Shipment reference mapping
- Data quality profiling
- Terminal dimension preparation

## 5. Semantic Model Layer

The Power BI semantic model incorporates transactional and reference tables.

Transactional tables:

- Shipments
- Shipment Items
- Inspections
- Revenue Adjustments
- Linear Measurements

Reference tables:

- Customers
- Employees
- Freight Classes
- Terminals
- Origin Terminals
- Destination Terminals

The model supports shipment-level reporting, adjustment-level analysis, and terminal-based filtering.

Shipment mapping was validated against PostgreSQL to identify unresolved and orphaned adjustment records.

## 6. Business Logic Layer

DAX measures support the following key performance indicators:

- Net Revenue Adjustment
- Total Adjustments
- Adjusted Shipments
- Average Adjustment
- Unresolved Shipments
- Orphaned Adjustments

Revenue calculations preserve both positive and negative financial adjustments.

## 7. Presentation Layer

### Power BI

The implemented Revenue Recovery Overview provides:

- Six executive KPI cards
- Revenue adjustment analysis by type
- Monthly revenue adjustment trends
- Freight terminal revenue analysis
- Shipment date range filtering
- Adjustment type filtering
- Freight terminal filtering

### Microsoft Excel

The reconciliation workbook includes:

- Adjustment Analysis
- Revenue Summary
- Raw Data
- Reconciliation
- Shipment Reference

Excel supports PivotTable reporting, SUMIFS calculations, COUNTIF calculations, XLOOKUP-based reconciliation, and financial analysis.

## 8. Validation Layer

Reporting calculations were independently reconciled across PostgreSQL, Power BI, and Excel.

Validated results:

| Metric | Result |
| --- | ---: |
| Net Revenue Adjustment | $337,944.30 |
| Total Adjustments | 2,212 |
| Adjusted Shipments | 1,956 |
| Average Adjustment | $152.78 |
| Unresolved Shipment Mappings | 0 |
| Orphaned Adjustments | 0 |

Additional validation included adjustment-type analysis, financial reconciliation, and interactive dashboard filter testing.

Validation evidence is maintained in the SQL scripts, Excel workbook, test documentation, and screenshots.

## 9. Security and Connectivity

- Dedicated PostgreSQL read-only reporting role
- Restricted database permissions
- Power BI Import connectivity mode
- Local database connectivity
- Synthetic data only
- Separation of operational and reporting access

Production deployment would require encrypted connectivity, secure credential management, and appropriate access governance.

## 10. Architecture Status

Status: Implemented and Validated

The current implementation integrates PostgreSQL, Power Query, Power BI, DAX, and Microsoft Excel into a unified freight revenue reporting and reconciliation solution.

Potential future enhancements include:

- Transportation performance reporting
- Weight and Research employee performance
- Customer-level profitability analysis
- Multi-carrier performance benchmarking
- Automated reporting and scheduled refreshes

The current implementation focuses on revenue adjustments and terminal-level analysis within a simulated LTL carrier.

All financial results represent simulated adjustments rather than realized revenue recovery.
