
-- 1. Calculate clean baseline for each SKU
WITH baseline AS (
    SELECT
        sku_id,
        AVG(units_sold) AS baseline_units
    FROM weekly_sales
    WHERE week_no BETWEEN 73 AND 84
      AND stockout_days = 0
    GROUP BY sku_id
),

-- 2. Calculate recent average sales for each SKU
recent_sales AS (
    SELECT
        sku_id,
        AVG(units_sold) AS actual_units
    FROM weekly_sales
    WHERE week_no BETWEEN 85 AND 88
    GROUP BY sku_id
),

-- 3. Compare recent sales with baseline
sku_comparison AS (
    SELECT
        s.category,
        s.sku_id,
        b.baseline_units,
        r.actual_units,
        (r.actual_units - b.baseline_units)
            * 100.0 / b.baseline_units AS percentage_gap
    FROM skus s
    JOIN baseline b
        ON s.sku_id = b.sku_id
    JOIN recent_sales r
        ON s.sku_id = r.sku_id
)

-- 4. Summarise results by category
SELECT
    category,
    COUNT(*) AS sku_count,
    ROUND(AVG(percentage_gap), 2) AS average_gap_pct
FROM sku_comparison
GROUP BY category
ORDER BY category;
