# Marketing Campaign ROI Analysis
## Business Insights Summary

**Dataset:** Marketing Campaign Performance data across three beauty e-commerce brands — Nykaa, Purplle, Tira (Kaggle, nalisha)
**Period:** July 2024 – June 2025
**Tools:** PostgreSQL, Python (pandas), Power BI

---

## 1. Business Question

The business wanted to know whether marketing spend was being allocated efficiently — specifically, whether any channel, campaign type, or brand was significantly outperforming others in ROI, and whether budget should be reallocated toward an underfunded high performer.

---

## 2. Data Overview

- **166,665** campaigns combined across three brands (55,555 each: Nykaa, Purplle, Tira)
- **333,381** campaign-channel records after splitting multi-channel campaigns into individual channel rows (many campaigns ran across 1–3 channels simultaneously)
- No missing values or duplicates in the source data
- Data validated: derived total spend (`Acquisition_Cost x Conversions`) matched the dataset's provided ROI column in 99.93% of rows, confirming data integrity

---

## 3. Methodology

Rather than assuming a "best channel" exists, this analysis tested for meaningful ROI variation across **8 independent dimensions**:

1. Channel (WhatsApp, YouTube, Google, Facebook, Instagram, Email)
2. Campaign Type (Paid Ads, Social Media, Email, SEO, Influencer)
3. Brand (Nykaa, Purplle, Tira)
4. Month (12-month trend)
5. Campaign Duration (grouped into 4 buckets)
6. Customer Segment
7. Target Audience
8. Language

Each dimension was evaluated on average ROI, CTR, and conversion rate using SQL aggregate queries.

---

## 4. Key Finding: No Significant Performance Variation

**Every dimension tested returned results within a narrow, statistically insignificant range:**

| Dimension | ROI Range |
|---|---|
| Channel | 192.89% - 196.18% |
| Campaign Type | 191.47% - 196.28% |
| Brand | 192.97% - 195.45% |
| Month | 188.84% - 198.17% |
| Duration | No meaningful correlation |
| Customer Segment | 2.65 - 2.71 (raw ratio) |
| Target Audience | 2.67 - 2.71 (raw ratio) |
| Language | 2.65 - 2.71 (raw ratio) |

Spend distribution across channels was also nearly perfectly even (16.6%-16.7% of total spend per channel), confirming that budget allocation already closely mirrors performance.

**Conclusion:** There is no evidence of an underperforming or underfunded channel, campaign type, or brand in this dataset. Marketing spend is already efficiently and proportionally distributed.

---

## 5. Why This Finding Matters

A common assumption in marketing analytics is that some channel or segment is being neglected relative to its performance. This analysis tested that assumption directly and found it did not hold - which is itself a valuable, actionable business conclusion:

- **Reallocating budget between channels, campaign types, or brands is unlikely to improve ROI**, since none show a meaningful performance edge
- Marketing leadership should **redirect optimization efforts elsewhere** - e.g., creative quality, landing page conversion, offer design, or overall budget expansion - rather than searching for a reallocation opportunity that isn't supported by the data
- This kind of "clean audit" result is common in real marketing operations and is valuable precisely because it prevents wasted effort chasing a false signal

---

## 6. Recommendations

1. **Do not reallocate budget** based on channel, campaign type, or brand - current distribution is already efficient
2. **Shift analysis focus to creative and landing page performance**, since channel-level variables don't explain ROI differences - the next investigation should look at ad creative, offer messaging, and post-click experience
3. **Monitor rather than optimize** channel mix going forward - set up recurring tracking (this dashboard) to catch any future divergence, rather than assuming static allocation is always correct
4. **Investigate CPA outliers at the individual campaign level** (not just aggregated by dimension) - while category-level averages are flat, individual campaign-level variance may still reveal specific high- or low-performing creative executions worth studying

---

*Analysis conducted using PostgreSQL (data querying, dimension variance testing), Python/pandas (data cleaning, multi-channel data restructuring), and Power BI (dashboard, DAX measures, visualization).*
