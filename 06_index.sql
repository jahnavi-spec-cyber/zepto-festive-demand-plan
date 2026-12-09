
-- 1. Query plan before creating an index
EXPLAIN QUERY PLAN
SELECT *
FROM weekly_sales
WHERE sku_id = 13;

-- 2. Create an index on sku_id
CREATE INDEX IF NOT EXISTS idx_ws_sku
ON weekly_sales(sku_id);

-- 3. Query plan after creating an index
EXPLAIN QUERY PLAN
SELECT *
FROM weekly_sales
WHERE sku_id = 13;

-- QUERY PLAN FINDINGS
-- Before index:
-- SCAN weekly_sales
--
-- After index:
-- SEARCH weekly_sales USING INDEX idx_ws_sku
--
-- Explanation:
-- Before indexing, SQLite scanned the weekly_sales table.
-- After indexing, SQLite used idx_ws_sku to find records
-- for sku_id = 13 more efficiently.
-- The sku_id column is suitable for indexing because
-- it is frequently used to filter weekly_sales records.
