import sqlite3

def fetch_rows(sql):
    conn = sqlite3.connect("zepto_festive.db")
    conn.row_factory = sqlite3.Row
    rows = [dict(r) for r in conn.execute(sql).fetchall()]
    conn.close()
    return rows

# ---- write your code below this line ----

# Load the weekly sales data with category and season information
rows = fetch_rows("""
SELECT
    w.week_no,
    w.sku_id,
    s.category,
    w.units_sold,
    w.stockout_days,
    c.season
FROM weekly_sales w
JOIN skus s ON w.sku_id = s.sku_id
JOIN calendar_weeks c ON w.week_no = c.week_no
""")

print("Total sales records loaded:", len(rows))

# Return sales values only for weeks without stockouts
def clean_values(rows, sku_id, first_week, last_week):
    return [
        row["units_sold"]
        for row in rows
        if row["sku_id"] == sku_id
        and first_week <= row["week_no"] <= last_week
        and row["stockout_days"] == 0
    ]


# Calculate the average of a list of values
def mean_of(values):
    if not values:
        return None
    return sum(values) / len(values)

# Identify all SKUs and their categories
sku_ids = sorted(set(row["sku_id"] for row in rows))

sku_categories = {
    row["sku_id"]: row["category"]
    for row in rows
}

# Calculate clean baseline using Python
python_baselines = {}

for sku_id in sku_ids:
    values = clean_values(rows, sku_id, 77, 88)
    python_baselines[sku_id] = {
        "clean_weeks": len(values),
        "baseline_units": round(mean_of(values), 2)
    }

# Retrieve SQL baseline results
sql_baselines = fetch_rows("""
SELECT
    sku_id,
    COUNT(*) AS clean_weeks,
    ROUND(AVG(units_sold), 2) AS baseline_units
FROM weekly_sales
WHERE week_no BETWEEN 77 AND 88
  AND stockout_days = 0
GROUP BY sku_id
""")

sql_baseline_dict = {
    row["sku_id"]: row for row in sql_baselines
}

# Compare Python and SQL results
failures = 0
lines = []

for sku_id in sku_ids:
    py = python_baselines[sku_id]
    sql = sql_baseline_dict[sku_id]

    match = (
        py["clean_weeks"] == sql["clean_weeks"]
        and py["baseline_units"] == sql["baseline_units"]
    )

    if not match:
        failures += 1

    lines.append(
        f"SKU {sku_id}: n={py['clean_weeks']}, "
        f"Python={py['baseline_units']}, "
        f"SQL={sql['baseline_units']} - "
        f"{'OK' if match else 'MISMATCH'}"
    )

# Calculate seasonal stockout incidence using Python
season_totals = {}
season_stockouts = {}

for row in rows:
    season = row["season"]

    season_totals[season] = season_totals.get(season, 0) + 1

    if row["stockout_days"] > 0:
        season_stockouts[season] = season_stockouts.get(season, 0) + 1

# Retrieve SQL results for comparison
sql_seasons = fetch_rows("""
SELECT
    c.season,
    COUNT(*) AS total_sku_weeks,
    SUM(CASE WHEN w.stockout_days > 0 THEN 1 ELSE 0 END)
        AS stockout_sku_weeks
FROM weekly_sales w
JOIN calendar_weeks c ON w.week_no = c.week_no
GROUP BY c.season
""")

sql_season_dict = {
    row["season"]: row for row in sql_seasons
}

for season in ["Festive", "Regular"]:
    total = season_totals[season]
    stockouts = season_stockouts.get(season, 0)

    python_pct = round(100 * stockouts / total, 2)

    sql = sql_season_dict[season]
    sql_pct = round(
        100 * sql["stockout_sku_weeks"] / sql["total_sku_weeks"], 2
    )

    match = python_pct == sql_pct

    if not match:
        failures += 1

    lines.append(
        f"{season}: Python={python_pct}%, "
        f"SQL={sql_pct}% - {'OK' if match else 'MISMATCH'}"
    )

# Calculate SKU-level festive uplift
category_uplifts = {}

for sku_id in sku_ids:
    pre_values = clean_values(rows, sku_id, 25, 36)
    festive_values = clean_values(rows, sku_id, 37, 40)

    if pre_values and festive_values:
        sku_uplift = mean_of(festive_values) / mean_of(pre_values)
        category = sku_categories[sku_id]

        category_uplifts.setdefault(category, []).append(sku_uplift)

# Calculate average uplift for each category
python_category_uplifts = {
    category: mean_of(values)
    for category, values in category_uplifts.items()
}

# Retrieve SQL category uplift results
sql_category_rows = fetch_rows("""
WITH pre_festive AS (
    SELECT sku_id, AVG(units_sold) AS pre_avg
    FROM weekly_sales
    WHERE week_no BETWEEN 25 AND 36
      AND stockout_days = 0
    GROUP BY sku_id
),
festive AS (
    SELECT sku_id, AVG(units_sold) AS festive_avg
    FROM weekly_sales
    WHERE week_no BETWEEN 37 AND 40
      AND stockout_days = 0
    GROUP BY sku_id
),
sku_uplifts AS (
    SELECT
        p.sku_id,
        f.festive_avg / p.pre_avg AS sku_uplift
    FROM pre_festive p
    JOIN festive f ON p.sku_id = f.sku_id
)
SELECT
    s.category,
    AVG(u.sku_uplift) AS category_uplift
FROM sku_uplifts u
JOIN skus s ON u.sku_id = s.sku_id
GROUP BY s.category
""")

sql_category_dict = {
    row["category"]: row["category_uplift"]
    for row in sql_category_rows
}

# Compare Python and SQL category uplifts
for category in sorted(python_category_uplifts):
    py_value = python_category_uplifts[category]
    sql_value = sql_category_dict[category]

    match = abs(py_value - sql_value) < 0.0001

    if not match:
        failures += 1

    lines.append(
        f"{category}: Python={py_value:.4f}, "
        f"SQL={sql_value:.4f} - {'OK' if match else 'MISMATCH'}"
    )

# Final validation summary
lines.append(
    "ALL CHECKS PASSED" if failures == 0
    else f"CHECKS FAILED: {failures}"
)

print("\n".join(lines))
