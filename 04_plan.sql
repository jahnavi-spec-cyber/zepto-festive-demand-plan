
-- 1. Average clean pre-festive sales for each SKU
WITH pre_festive AS (
    SELECT
        sku_id,
        AVG(units_sold) AS pre_festive_avg
    FROM weekly_sales
    WHERE week_no BETWEEN 25 AND 36
      AND stockout_days = 0
    GROUP BY sku_id
),

-- 2. Average clean festive sales for each SKU
festive AS (
    SELECT
        sku_id,
        AVG(units_sold) AS festive_avg
    FROM weekly_sales
    WHERE week_no BETWEEN 37 AND 40
      AND stockout_days = 0
    GROUP BY sku_id
),

-- 3. Calculate SKU-level uplift
sku_uplifts AS (
    SELECT
        p.sku_id,
        f.festive_avg / p.pre_festive_avg AS sku_uplift
    FROM pre_festive p
    JOIN festive f
        ON p.sku_id = f.sku_id
),

-- 4. Calculate average uplift for each category
category_uplifts AS (
    SELECT
        s.category,
        AVG(u.sku_uplift) AS category_uplift
    FROM sku_uplifts u
    JOIN skus s
        ON u.sku_id = s.sku_id
    GROUP BY s.category
),

-- 5. Calculate recent clean baseline for each SKU
baselines AS (
    SELECT
        sku_id,
        COUNT(*) AS clean_weeks,
        AVG(units_sold) AS baseline_units
    FROM weekly_sales
    WHERE week_no BETWEEN 77 AND 88
      AND stockout_days = 0
    GROUP BY sku_id
)

-- 6. Create the final demand plan
SELECT
    s.sku_id,
    s.sku_name,
    s.category,
    b.clean_weeks,
    ROUND(b.baseline_units, 2) AS baseline_units,
    ROUND(c.category_uplift, 4) AS category_uplift,
    ROUND(b.baseline_units * c.category_uplift, 0)
        AS planned_weekly_units,
    co.committed_weekly_units
FROM skus s
JOIN baselines b
    ON s.sku_id = b.sku_id
JOIN category_uplifts c
    ON s.category = c.category
JOIN committed_orders co
    ON s.sku_id = co.sku_id
ORDER BY s.sku_id;
