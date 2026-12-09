-- VERIFICATION RESULTS
-- skus: 21
-- calendar_weeks: 92
-- weekly_sales: 1760
-- committed_orders: 20
-- Festive weeks: 8
-- Regular weeks: 84
--
-- All expected database record counts were verified.

SELECT 'skus' AS table_name, COUNT(*) AS row_count FROM skus
UNION ALL
SELECT 'calendar_weeks', COUNT(*) FROM calendar_weeks
UNION ALL
SELECT 'weekly_sales', COUNT(*) FROM weekly_sales
UNION ALL
SELECT 'committed_orders', COUNT(*) FROM committed_orders;
