SELECT 'skus' AS table_name, COUNT(*) AS row_count FROM skus
UNION ALL
SELECT 'calendar_weeks', COUNT(*) FROM calendar_weeks
UNION ALL
SELECT 'weekly_sales', COUNT(*) FROM weekly_sales
UNION ALL
SELECT 'committed_orders', COUNT(*) FROM committed_orders;
