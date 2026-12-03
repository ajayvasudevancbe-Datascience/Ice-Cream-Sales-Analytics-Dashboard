# 🍦 Ice Cream Sales Analytics Dashboard

<p align="center">
  <strong>Exploratory sales analysis and interactive business intelligence for an ice cream retail dataset.</strong>
</p>

## Project Overview

This project analyzes an ice cream retail sales dataset to understand revenue, profit, product and flavor performance, customer segments, regional sales, and monthly trends. It combines Python-based exploratory data analysis, SQL querying, and a Power BI dashboard workflow.

## Dataset

- **File:** [Ice_Cream_Sales_Dataset.xlsx](Ice_Cream_Sales_Dataset.xlsx)
- **Size:** 1,000 transaction records
- **Columns:** 16
- **Date coverage:** January–December 2025
- **Key fields:** Order ID, order date, city, store, customer type, age group, flavor, category, promotion, payment mode, quantity, unit price, sales, cost, and profit.

## Tools & Technologies

| Tool | Purpose |
|---|---|
| Python, Pandas, NumPy | Data loading, validation, feature engineering, and analysis |
| Matplotlib, Seaborn | Exploratory data visualizations |
| Excel | Source dataset |
| MySQL | Business queries and aggregations |
| Power Query | Power BI data preparation |
| DAX | KPI calculations |
| Power BI | Interactive business dashboard |

## Repository Structure

```text
Ice-Cream-Sales-Analytics-Dashboard/
├── Ice_Cream_Sales_Dataset.xlsx
├── Python/
│   └── Ice_Cream_Sales_Data_Analysis.ipynb
├── SQL/
│   └── ICE CREAM DB.sql
├── Power BI/
│   ├── Ice Cream_sales_dashboard (1).pbix
│   └── Ice Cream sales dashboard
└── README.md
```

## Workflow

```text
Excel Dataset
     |
     v
Data Loading & Validation
     |
     v
Python EDA & Feature Engineering
     |
     +------> SQL Analysis
     |
     v
Power Query & Data Modeling
     |
     v
DAX Measures & KPIs
     |
     v
Power BI Dashboard
     |
     v
Business Findings & Recommendations
```

## Key Findings

The following figures are calculated from the current 1,000-row dataset and should be reproducible from the Python notebook:

| Metric | Result |
|---|---:|
| Total revenue (Sales) | ₹32,824.20 |
| Total cost | ₹18,904.83 |
| Total profit | ₹13,919.37 |
| Overall profit margin | 42.41% |
| Average transaction sales | ₹32.82 |
| Highest-revenue category | Cup — ₹9,384.67 |
| Highest-revenue flavor | Black Currant — ₹4,847.72 |
| Highest-revenue city | Salem — ₹7,741.16 |
| Highest-sales month | March — ₹3,544.09 |

*These are descriptive results from the supplied dataset, not forecasts or claims about the wider ice cream market.*

## How to Run the Python Analysis

1. Clone or download this repository.
2. Install the required packages:

   ```bash
   pip install pandas numpy matplotlib seaborn openpyxl jupyter
   ```

3. Open `Python/Ice_Cream_Sales_Data_Analysis.ipynb` in Jupyter or Google Colab.
4. Run the notebook cells from top to bottom. The notebook looks for the workbook in the repository and can also load it from the public repository URL.

## SQL Analysis

The SQL script defines a MySQL table matching the workbook's 16 columns and includes business analysis queries. To populate the table, export the Excel workbook to CSV and follow the import instructions in `SQL/ICE CREAM DB.sql`.

## Power BI

Open the `.pbix` file in Power BI Desktop to explore the dashboard. The report file is included in the `Power BI/` folder.

## Limitations & Next Improvements

- Add dashboard screenshots so visitors can preview the report without opening Power BI Desktop.
- Document the exact DAX measures and dashboard filters used.
- Verify that the Power BI report uses the same 1,000-row workbook as the Python analysis.
- Add a reproducible SQL import/export walkthrough.
- Add a data dictionary and dataset provenance/licensing details.

## Author

**Ajay Vasudevan**  
B.Sc. Data Science | Aspiring Data Analyst & Data Science Professional

[GitHub Profile](https://github.com/ajayvasudevancbe-Datascience)

---

*Python • SQL • Power BI • Business Intelligence*
