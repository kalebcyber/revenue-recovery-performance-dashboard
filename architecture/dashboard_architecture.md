# Dashboard Architecture

## 1. Architecture Overview

The dashboard uses a layered business intelligence architecture that separates operational data, data transformation, analytical modeling, and reporting.

## 2. System Architecture

```mermaid
flowchart TD
    A[PostgreSQL - LTL Freight Database] --> B[SQL Data Extraction]
    B --> C[Power Query Transformation]
    C --> D[Power BI Semantic Model]
    D --> E[DAX Measures and KPIs]
    E --> F[Interactive Dashboard Pages]
    A --> G[SQL Validation]
    E --> H[Excel Reconciliation]
    G --> H
```

## 3. Data Source Layer

PostgreSQL database: ltl_freight_db

The source database contains 12 relational tables supporting freight shipments, inspections, customers, terminals, employees, billing adjustments, and audit operations.

## 4. Data Transformation Layer

Power Query will support:

- Data type standardization
- Column selection and renaming
- Null value handling
- Data quality validation
- Analytical table preparation

## 5. Semantic Model Layer

The analytical model will use fact and dimension tables.

Proposed fact tables:

- Shipments
- Inspections
- Revenue Adjustments
- Linear Measurements

Proposed dimension tables:

- Date
- Customers
- Terminals
- Employees
- Freight Classes

Shipment items will support item-level analysis and relationship mapping.

Final relationships and table granularity will be validated during implementation to prevent duplicate counting and ambiguous filter paths.

## 6. Business Logic Layer

DAX measures will calculate financial, transportation, inspection, and customer performance indicators.

## 7. Presentation Layer

Five interactive dashboard pages:

1. Executive Overview
2. Revenue Recovery
3. Transportation Performance
4. Weight and Research Performance
5. Customer Analysis

## 8. Validation Layer

Dashboard calculations will be reconciled against PostgreSQL queries and Excel calculations.

## 9. Security and Connectivity

- PostgreSQL read-only reporting access
- Import connectivity mode
- No hardcoded credentials
- Synthetic data only
- Local dashboard development

## 10. Architecture Status

Proposed architecture. Final implementation and relationships will be documented after development.