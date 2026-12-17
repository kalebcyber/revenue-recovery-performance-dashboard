# Business Requirements

## 1. Project Overview

Develop an interactive business intelligence dashboard for LTL freight operations using PostgreSQL, Microsoft Power BI, Power Query, DAX, and Excel.

## 2. Business Problem

Transportation and billing teams require centralized reporting to identify freight discrepancies, monitor operational performance, evaluate inspection effectiveness, and quantify potential revenue recovery.

## 3. Stakeholders

- Transportation Analysts
- Operations Managers
- Billing Analysts
- Weight and Research Inspectors
- Supply Chain Managers
- Executive Leadership

## 4. Data Source

The dashboard integrates with the LTL Freight Management and Revenue Recovery database developed in Project 01.

Baseline dataset:

- 10,000 shipments
- 15,000 freight items
- 3,000 inspections
- 12,000 linear measurements
- 500 customers
- 25 terminals
- 100 employees
- 2,212 revenue adjustments
- $337,944.30 in net potential revenue adjustments

All records and financial results are synthetic.

## 5. Functional Requirements

FR-01: Connect Power BI directly to PostgreSQL.

FR-02: Transform and validate source data using Power Query.

FR-03: Implement a relational analytical data model.

FR-04: Create reusable DAX measures for operational and financial KPIs.

FR-05: Develop five interactive dashboard pages.

FR-06: Support filtering by date, terminal, customer, and adjustment category where applicable.

FR-07: Analyze positive and negative billing adjustments.

FR-08: Evaluate shipment and inspection performance.

FR-09: Implement drill-through and interactive visualizations.

FR-10: Reconcile dashboard results against PostgreSQL and Excel.

## 6. Key Performance Indicators

### Financial KPIs

- Net potential revenue recovery
- Gross positive adjustments
- Negative billing adjustments
- Total revenue adjustments
- Average adjustment amount
- Revenue adjustment by category
- Revenue adjustment by status

### Transportation KPIs

- Total shipments
- Delivered shipments
- Shipment completion rate
- Average delivery duration
- Shipment exception rate
- Shipment volume by terminal

### Weight and Research KPIs

- Total inspections
- Unique shipments inspected
- Shipment inspection coverage
- Weight discrepancies
- Freight class discrepancies
- Inspector productivity
- Potential revenue adjustment by inspector

### Customer KPIs

- Total customers
- Shipment volume by customer
- Potential revenue adjustment by customer
- Average adjustment by customer
- Recurring shipment discrepancies

## 7. Nonfunctional Requirements

- Accurate and consistent financial calculations
- Responsive dashboard interactions
- Clear and professional visual design
- Maintainable data model and DAX measures
- Documented data transformations
- Secure database connectivity
- No exposed credentials or proprietary data

## 8. Business Rules

BR-01: Extreme length applies at 84 inches or greater.

BR-02: Linear footage qualifies at 15 linear feet or greater.

BR-03: Every 1,000 pounds represents one weight-based linear foot.

BR-04: Billable linear footage uses the greater of physical or weight-based linear footage.

BR-05: Revenue adjustment equals corrected charge minus original charge.

BR-06: Pending adjustments represent potential revenue, not realized revenue.

BR-07: Shipment counts must not be inflated by multiple freight items or inspections.

BR-08: Negative adjustments must be included in net financial calculations.

## 9. Scope and Limitations

The source database represents a simulated LTL freight carrier.

Transportation performance is evaluated at the shipment and terminal levels rather than across multiple carriers.

On-time delivery and carrier profitability are excluded because the source database does not contain sufficient supporting data.

## 10. Success Criteria

- Successful PostgreSQL connection
- Five functional dashboard pages
- Accurate and reusable DAX measures
- Validated data model relationships
- Interactive filtering and drill-through
- Financial reconciliation against source data
- Documented testing results
- Professional GitHub portfolio presentation