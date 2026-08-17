# Marketing Campaign ROI Analysis

An end-to-end marketing analytics project testing whether campaign spend was being allocated efficiently across channels, campaign types, and brands for three beauty e-commerce companies - using SQL, Python, and Power BI to run a rigorous, honest audit rather than assume a conclusion.

**[Add your Power BI screenshot or dashboard walkthrough video link here]**

---

## Business Problem

The business wanted to know which marketing channels actually drive conversions cost-effectively, and whether budget should be reallocated toward an underfunded high-ROI channel.

## Dataset

- **Source:** Marketing Campaign Performance Dataset, Kaggle (nalisha) - Nykaa, Purplle, and Tira campaign data
- **Size:** 166,665 campaigns (55,555 per brand), exploded to 333,381 campaign-channel records for channel-level analysis
- **Period:** July 2024 - June 2025
- **Note:** Raw data files are not included in this repo due to size. Download from Kaggle and place in a `/data` folder to reproduce this analysis.

## Tools & Skills Demonstrated

| Tool | Applied For |
|---|---|
| **Python (pandas)** | Combining 3 datasets, cleaning, splitting multi-value channel strings, formula validation |
| **PostgreSQL** | Dimension variance testing across 8 business dimensions, aggregate KPI calculations |
| **Power BI** | Data modeling, DAX measures, 3-page interactive dashboard |

## Project Structure

```
|-- data/                       # (not included - see Dataset section above)
|-- notebooks/
|   `-- 01_data_cleaning.ipynb  # Combining brands, date cleaning, channel splitting, validation
|-- sql/
|   |-- 01_table_setup.sql
|   `-- 02_dimension_analysis.sql   # ROI variance testing across 8 dimensions
|-- powerbi/
|   `-- marketing_campaign_roi_dashboard.pbix
|-- business_insights_summary.md
`-- README.md
```

## Key Finding

After testing average ROI, CTR, and conversion rate across **8 independent dimensions** (channel, campaign type, brand, month, campaign duration, customer segment, target audience, and language), **no dimension showed meaningful performance variation**. ROI stayed within a narrow 189%-198% band regardless of channel, campaign type, or brand, and spend was already distributed almost perfectly evenly across channels (16.6%-16.7% each).

**Conclusion:** marketing spend is already efficiently allocated. Rather than recommending a reallocation that the data doesn't support, this project demonstrates a complete, honest audit process - including validating the "no significant difference" result across multiple angles before concluding.

Full findings and business recommendations: [business_insights_summary.md](./business_insights_summary.md)

## Dashboard Overview

The Power BI dashboard includes three pages:

1. **Marketing Campaign Performance Overview** - KPIs (spend, revenue, ROI, CPA, conversion rate) and monthly trend
2. **ROI Consistency Across Channels, Campaign Types & Brands** - visual proof of the "no significant variation" finding
3. **Brand Performance Comparison** - Nykaa vs. Purplle vs. Tira detailed operational breakdown

## How to Reproduce

1. Download the dataset from Kaggle and place the three brand CSVs in a `/data` folder
2. Run `notebooks/01_data_cleaning.ipynb` to combine brands, clean dates, and split multi-channel campaigns into `campaigns_cleaned.csv` and `campaigns_by_channel.csv`
3. Load both CSVs into PostgreSQL using the schema in `sql/01_table_setup.sql`
4. Run `sql/02_dimension_analysis.sql` to reproduce the dimension variance testing
5. Open `powerbi/marketing_campaign_roi_dashboard.pbix` in Power BI Desktop and refresh the data connections

## Data Notes & Limitations

- `Acquisition_Cost` in the source data represents cost **per conversion**, not total campaign spend; total spend was derived as `Acquisition_Cost x Conversions` and validated against the dataset's provided ROI column (99.93% match within rounding tolerance)
- Campaigns using multiple channels simultaneously were split into one row per channel for channel-level analysis; this means revenue/conversions are attributed to each channel independently rather than split proportionally, since the source data does not provide a per-channel breakdown for multi-channel campaigns
- The consistent lack of variation across all tested dimensions suggests this dataset may be synthetically generated without embedded category-performance relationships; this was treated as a genuine finding rather than a data error, and the project was reframed accordingly from "find the underfunded channel" to "audit spend efficiency"

---

*This project was built as a portfolio piece to demonstrate SQL, Python, and Power BI skills for data analyst roles, with an emphasis on rigorous hypothesis testing and honest reporting when data doesn't support an initial assumption.*
