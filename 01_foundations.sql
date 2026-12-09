
-- 1. Pooja & Decor products
SELECT *
FROM skus
WHERE category = 'Pooja & Decor';

-- 2. List unique categories
SELECT DISTINCT category
FROM skus;

-- 3. Top 3 most expensive SKUs
SELECT sku_id, sku_name, unit_price_inr
FROM skus
ORDER BY unit_price_inr DESC
LIMIT 3;

-- 4. SKUs from selected categories
SELECT *
FROM skus
WHERE category IN ('Sweets & Mithai', 'Pooja & Decor');

-- 5. Products priced between 100 and 300
SELECT *
FROM skus
WHERE unit_price_inr BETWEEN 100 AND 300;

-- 6. Product names containing Box
SELECT *
FROM skus
WHERE sku_name LIKE '%Box%';

-- 7. SKUs with missing lead time
SELECT *
FROM skus
WHERE lead_time_days IS NULL;

-- 8. Calculate 18% tax
SELECT sku_id, sku_name,
       ROUND(unit_price_inr * 0.18, 2) AS tax_amount
FROM skus;
