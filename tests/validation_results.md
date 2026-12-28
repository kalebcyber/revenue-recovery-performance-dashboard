# Validation Results

## 1. Testing Overview

The Revenue Recovery & Carrier Performance Dashboard was
validated across PostgreSQL, Power BI, and Microsoft Excel
to ensure financial accuracy, reporting consistency, data
integrity, and correct interactive filtering.

All testing was conducted using synthetic LTL freight data
generated in Project 01.

## 2. Testing Environment

- PostgreSQL 18
- pgAdmin 4
- Microsoft Power BI Desktop
- Microsoft Excel
- Database: ltl_freight_db
- Connectivity: PostgreSQL Import Mode
- Reporting access: Read-only database role

## 3. Financial and Shipment KPI Validation

| Metric | PostgreSQL | Power BI | Excel | Result |
|---|---:|---:|---:|---|
| Net Revenue Adjustment | $337,944.30 | $337,944.30 | $337,944.30 | PASS |
| Total Adjustments | 2,212 | 2,212 | 2,212 | PASS |
| Adjusted Shipments | 1,956 | 1,956 | 1,956 | PASS |
| Average Adjustment | $152.78 | $152.78 | $152.78 | PASS |
| Unresolved Shipments | 0 | 0 | 0 | PASS |
| Orphaned Adjustments | 0 | 0 | 0 | PASS |

All six KPIs matched across the three reporting platforms.

Unresolved Shipments represents adjustment records without
a resolved shipment identifier, not undelivered shipments.

## 4. Adjustment Type Validation

| Adjustment Type | Net Adjustment | Count | Average | Result |
|---|---:|---:|---:|---|
| Extreme Length | $20,000.00 | 160 | $125.00 | PASS |
| Linear Footage | $64,409.28 | 375 | $171.76 | PASS |
| Reclassification | -$16,154.25 | 474 | -$34.08 | PASS |
| Reweigh | $192,400.54 | 865 | $222.43 | PASS |
| Weight and Class | $77,288.73 | 338 | $228.66 | PASS |
| Grand Total | $337,944.30 | 2,212 | $152.78 | PASS |

All 15 category-level values matched between PostgreSQL
and the Excel Revenue Summary.

Negative adjustments were preserved to accurately
represent downward billing corrections.

## 5. Power BI Interactive Filter Testing

| Test | Net Adjustment | Adjustments | Shipments | Average |
|---|---:|---:|---:|---:|
| Unfiltered | $337,944.30 | 2,212 | 1,956 | $152.78 |
| Reweigh | $192,400.54 | 865 | 848 | $222.43 |
| Chicago Terminal | $3,142.87 | 90 | 80 | $34.92 |
| June 1 - December 15, 2026 | $177,500.61 | 1,149 | 1,018 | $154.48 |
| Combined Filters | $2,218.35 | 11 | 11 | $201.67 |

Combined filters included:

- Chicago Terminal
- Reweigh adjustment type
- June 1 through December 15, 2026

Individual and combined slicer interactions were tested.
The dashboard was reset to its unfiltered state after
testing.

Filtered results were observed in Power BI and were not
independently reconciled against SQL in this test.

## 6. Excel Validation

| Test | Result |
|---|---|
| Financial reconciliation | PASS |
| Shipment reference validation using XLOOKUP | PASS |
| Unresolved shipment detection | PASS |
| Orphaned adjustment detection | PASS |
| PivotTable revenue aggregation | PASS |
| PivotTable adjustment counts | PASS |
| SUMIFS revenue aggregation | PASS |
| COUNTIF adjustment counts | PASS |
| Average adjustment calculations | PASS |
| Financial variance calculations | PASS |

The Excel reconciliation workbook returned zero variance
across all six primary KPIs.

Exception detection formulas were evaluated against the
existing dataset. Artificial exception records were not
introduced during this validation.

## 7. Security and Access Validation

The Power BI reporting connection used a dedicated
PostgreSQL read-only role.

Validation included:

- Authorized reporting table access
- Authorized reporting view access
- Restricted INSERT permissions
- Restricted UPDATE permissions
- Restricted DELETE permissions
- Restricted access to non-reporting tables

The local development environment used synthetic data.
Production deployment would require encrypted connectivity
and additional security controls.

## 8. Validation Evidence

| Screenshot | Description |
|---|---|
| 01_shipment_data_quality_profiling.png | Shipment data profiling |
| 02_revenue_recovery_overview.png | Power BI executive dashboard |
| 03_sql_financial_kpi_validation.png | SQL financial KPI validation |
| 04_sql_shipment_kpi_validation.png | SQL shipment KPI validation |
| 05_excel_financial_reconciliation.png | Excel financial reconciliation |
| 06_excel_adjustment_analysis.png | Excel PivotTable analysis |
| 07_excel_revenue_summary.png | Excel formula-based revenue summary |
| 08_sql_adjustment_type_validation.png | SQL adjustment category validation |

Evidence files are available in the screenshots directory.

## 9. Reproducibility

The SQL validation queries are available in:

    sql/kpi_validation.sql

The Excel reconciliation workbook is available in:

    data/revenue_recovery_reconciliation.xlsx

The Power BI dashboard is available in:

    powerbi/revenue_recovery_dashboard.pbix

## 10. Limitations

- All shipment and financial records are synthetic.
- Revenue adjustments represent simulated billing corrections,
  not realized or collected revenue.
- Adjustment records are pending review.
- Reporting focuses on a single LTL carrier environment.
- Production scalability and deployment were not tested.
- Exception detection was not tested using injected errors.

## 11. Final Validation Conclusion

The implemented reporting solution demonstrated consistent
financial aggregation, shipment-level reconciliation,
interactive filtering, and cross-platform reporting.

All six primary KPIs and all 15 adjustment category values
were successfully reconciled against PostgreSQL.

Validation Status: PASS for the tested dataset and scope.
