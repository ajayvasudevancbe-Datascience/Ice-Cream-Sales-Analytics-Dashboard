# 🍦 Ice Cream Sales Analytics Dashboard

## 📌 Project Overview

An end-to-end **Data Analytics project** focused on analyzing ice cream sales data to identify revenue, profit, product performance, sales trends, and business insights.

The project uses **Python, Excel, SQL, and Power BI** to transform raw sales data into an interactive business dashboard.

## 🎯 Project Objectives

- Analyze overall sales performance.
- Identify top-performing products and categories.
- Analyze revenue and profit.
- Track sales trends.
- Compare store and location performance.
- Create meaningful KPIs.
- Build an interactive Power BI dashboard.
- Support data-driven business decisions.

## 🛠️ Tools & Technologies

| Tool | Purpose |
|---|---|
| 🐍 Python | Exploratory Data Analysis |
| 📊 Pandas | Data Processing & Analysis |
| 📗 Excel | Data Cleaning |
| 🗄️ SQL | Data Querying & Analysis |
| 📈 Power BI | Dashboard & Visualization |
| 📐 DAX | KPI & Measure Calculations |

## 🔄 Project Workflow

```mermaid
flowchart TD
    A(["🍦 Raw Sales Data"])

    subgraph P1["PHASE 1 — DATA PREPARATION"]
        direction LR
        B["🧹 Data Cleaning"]
        C["🐍 Python & Pandas"]
        B --> C
    end

    subgraph P2["PHASE 2 — DATA ANALYSIS"]
        direction LR
        D["🔍 Exploratory Data Analysis"]
        E["📗 Excel Analysis"]
        F["🗄️ SQL Analysis"]
        D --> E --> F
    end

    subgraph P3["PHASE 3 — DATA TRANSFORMATION"]
        direction LR
        G["⚙️ Power Query"]
        H["🔗 Data Modeling"]
        I["📐 DAX Measures"]
        G --> H --> I
    end

    subgraph P4["PHASE 4 — DASHBOARD DEVELOPMENT"]
        direction LR
        J["📊 Power BI Dashboard"]
        K["📈 Interactive Visualizations"]
        L(["💡 Business Insights"])
        J --> K --> L
    end

    A --> B
    C --> D
    F --> G
    I --> J

    classDef start fill:#D1FAE5,stroke:#059669,color:#064E3B,stroke-width:2px
    classDef process fill:#DBEAFE,stroke:#2563EB,color:#1E3A8A,stroke-width:1.5px
    classDef analysis fill:#FEF3C7,stroke:#D97706,color:#78350F,stroke-width:1.5px
    classDef finish fill:#DCFCE7,stroke:#16A34A,color:#14532D,stroke-width:2px

    class A start
    class B,C,G,H,I process
    class D,E,F,J,K analysis
    class L finish
```

## 📊 Dashboard Features

- Sales performance analysis
- Revenue and profit analysis
- Product and category performance
- Sales trend analysis
- Store and location comparison
- Key Performance Indicators (KPIs)
- Interactive Power BI visualizations

## 📈 Business Analysis

The dashboard focuses on understanding:

- Overall sales and business performance.
- Products and categories contributing to sales.
- Revenue and profit patterns.
- Sales trends across different periods.
- Performance differences across stores and locations.

## 💡 Project Outcomes

- Transformed raw sales data into an analytical dashboard.
- Used multiple tools for data cleaning, processing, and analysis.
- Created KPIs to monitor business performance.
- Presented sales information through interactive Power BI visualizations.
- Supported data-driven business analysis.

