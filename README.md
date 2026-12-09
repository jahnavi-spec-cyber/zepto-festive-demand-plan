# Zepto Festive Demand Plan — SQL, Python & Spreadsheet Analysis

## About the Project

This is an independent data analysis project based on a simulated festive-season demand planning scenario for Zepto.

The idea behind the project was to understand how sales patterns change during festive periods and how a business can use historical sales data to plan its inventory better.

I worked with 20 SKUs across four product categories and analysed historical sales data to prepare a stocking plan for Weeks 89–92. I used SQL, Python and spreadsheets to explore the data, check calculations and identify products that might need additional stock.

## What I Wanted to Explore

Some of the questions I tried to answer through this project were:

- How different is festive demand from regular demand?
- Which products have higher sales during the festive period?
- Are supplier commitments sufficient to meet the planned quantities?
- Which products might face a shortage of stock?
- How can historical sales data help with stocking decisions?

## Tools I Used

- **SQL (SQLite):** To filter, organise and analyse the data using joins, aggregations, ranking, window functions and indexing.
- **Python:** To work with the generated dataset and cross-check calculations against SQL results.
- **Google Sheets and Excel:** To create pivot tables, calculate averages and other statistics, and assess stock coverage and possible top-up requirements.
- **GitHub:** To organise and document the project files.

## About the Dataset

The dataset was generated using Python and contains:

- 20 active SKUs across four categories
- 92 calendar weeks
- 1,760 weekly sales records
- 20 committed supplier orders
- Historical sales data from Weeks 1–88
- Festive comparison period: Weeks 37–40
- Planning period: Weeks 89–92

The data is simulated and was created for this project. It is not actual Zepto sales or inventory data.

## What I Worked On

### 1. SQL Analysis

I used SQL to explore the dataset and understand sales patterns. This included:

- Filtering and sorting product data
- Finding total sales across categories
- Using INNER JOIN and LEFT JOIN
- Comparing stockout rates during festive and regular periods
- Ranking products based on festive sales
- Calculating running sales totals
- Estimating festive demand uplift
- Comparing planned quantities with supplier commitments
- Checking query performance before and after indexing

### 2. Python Analysis

I used Python to independently calculate and cross-check some of the SQL results.

This included checking clean-week average sales, seasonal stockout incidence and category-level festive demand uplift. The purpose was to make sure that the calculations from both approaches were consistent.

### 3. Spreadsheet Analysis

I used Google Sheets and Excel to organise the stocking plan and carry out further analysis.

I created category-level comparisons and a separate analysis for eight selected SKUs. I calculated mean, median, standard deviation, standard error and approximate 95% confidence intervals.

I also used coverage probabilities to identify which selected SKUs were likely to need additional stock under the assumptions used in the analysis.

## Some Findings From My Analysis

- Stockout incidence was 22.50% during the festive comparison period, compared with 6.01% during regular weeks.
- Pooja & Decor and Sweets & Mithai had planned quantities higher than their supplier commitments.
- Out of the eight selected SKUs, three were classified as Covered and five were identified as needing a top-up.
- The estimated combined top-up requirement for these five SKUs was approximately 2,117 units.

Based on these findings, I would prioritise reviewing the five SKUs identified as needing additional stock and pay particular attention to supplier commitments in Pooja & Decor and Sweets & Mithai.

## Project Files

| File | Purpose |
|---|---|
| `generate_data.py` | Generates the simulated dataset |
| `zepto_festive.db` | SQLite database |
| `verify.sql` | Checks database record counts |
| `01_foundations.sql` – `06_index.sql` | SQL analysis scripts |
| `sku_plan.csv` | SKU-level stocking plan |
| `focus_weeks.csv` | Weekly data for selected SKUs |
| `cross_check.py` | Python validation |
| `python_check_output.txt` | Python validation results |
| `Zepto_Festive_Stocking_Risk_Analysis.xlsx` | Spreadsheet analysis |
| `docs/decision_memo.md` | Summary of findings and recommendations |
| `ai_log.md` | Record of AI assistance and validation |

## What I Learned

Through this project, I got practical experience working with SQL queries, Python-based validation and spreadsheet analysis together. I also understood how stockouts can affect observed sales and why looking only at average sales may not be enough when planning inventory.

One of the important things I learned was how to connect the technical analysis with a business decision, rather than just calculating numbers.

## Limitations

- The dataset is simulated and does not represent actual Zepto operations.
- The analysis is limited to 20 SKUs across four categories.
- Stockouts may reduce observed sales and affect demand estimates.
- Coverage probabilities depend on statistical assumptions and are not guarantees of future demand.
- Supplier lead times and unexpected operational disruptions have not been included.

---

*This is an independent student portfolio project created for learning and practical application of SQL, Python and spreadsheet-based analysis. It is not affiliated with or endorsed by Zepto.*
