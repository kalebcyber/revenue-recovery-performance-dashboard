-- Project 02: Revenue Recovery & Carrier Performance
-- Database: ltl_freight_db
-- Purpose: Validate Power BI and Excel reporting
-- Dataset: Synthetic LTL freight data

-- 1. Financial KPI validation
SELECT
    COUNT(*) AS total_adjustments,
    ROUND(SUM(adjustment_amount), 2)
        AS net_revenue_adjustment,
    ROUND(AVG(adjustment_amount), 2)
        AS average_adjustment
FROM revenue_adjustments;


-- 2. Shipment KPI validation
WITH adjustment_mapping AS (
    SELECT
        ra.adjustment_id,
        COALESCE(si.shipment_id, slm.shipment_id)
            AS shipment_id
    FROM revenue_adjustments ra
    LEFT JOIN inspections i
        ON ra.inspection_id = i.inspection_id
    LEFT JOIN shipment_items si
        ON i.item_id = si.item_id
    LEFT JOIN shipment_linear_measurements slm
        ON ra.measurement_id = slm.measurement_id
)
SELECT
    COUNT(DISTINCT am.shipment_id)
        AS adjusted_shipments,
    COUNT(*) FILTER (
        WHERE am.shipment_id IS NULL
    ) AS unresolved_shipments,
    COUNT(*) FILTER (
        WHERE am.shipment_id IS NOT NULL
        AND s.shipment_id IS NULL
    ) AS orphaned_adjustments
FROM adjustment_mapping am
LEFT JOIN shipments s
    ON am.shipment_id = s.shipment_id;


-- 3. Revenue adjustment analysis by type
SELECT
    adjustment_type,
    ROUND(SUM(adjustment_amount), 2)
        AS net_revenue_adjustment,
    COUNT(*) AS adjustment_count,
    ROUND(AVG(adjustment_amount), 2)
        AS average_adjustment
FROM revenue_adjustments
GROUP BY adjustment_type
ORDER BY adjustment_type;