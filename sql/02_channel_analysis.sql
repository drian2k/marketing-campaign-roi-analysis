-- Channel-level performance: CPA, conversion rate, ROI, CTR
SELECT
    channel,
    COUNT(DISTINCT campaign_id) AS campaign_count,
    SUM(impressions) AS total_impressions,
    SUM(clicks) AS total_clicks,
    SUM(conversions) AS total_conversions,
    SUM(revenue) AS total_revenue,
    ROUND(SUM(acquisition_cost * conversions)::numeric, 2) AS total_spend,
    ROUND(SUM(acquisition_cost * conversions)::numeric / NULLIF(SUM(conversions), 0), 2) AS avg_cpa,
    ROUND(SUM(clicks)::numeric / NULLIF(SUM(impressions), 0) * 100, 2) AS ctr_pct,
    ROUND(SUM(conversions)::numeric / NULLIF(SUM(clicks), 0) * 100, 2) AS conversion_rate_pct,
    ROUND((SUM(revenue) - SUM(acquisition_cost * conversions))::numeric / NULLIF(SUM(acquisition_cost * conversions), 0) * 100, 2) AS roi_pct
FROM campaigns_by_channel
GROUP BY channel
ORDER BY roi_pct DESC;

-- Spend distribution by channel
SELECT
    channel,
    ROUND(SUM(acquisition_cost * conversions)::numeric, 2) AS total_spend,
    ROUND(SUM(acquisition_cost * conversions)::numeric / SUM(SUM(acquisition_cost * conversions)) OVER () * 100, 2) AS pct_of_total_spend
FROM campaigns_by_channel
GROUP BY channel
ORDER BY total_spend DESC;


SELECT
    customer_segment,
    COUNT(*) AS campaign_count,
    ROUND(AVG(roi), 2) AS avg_roi,
    ROUND(SUM(clicks)::numeric / NULLIF(SUM(impressions), 0) * 100, 2) AS ctr_pct,
    ROUND(SUM(conversions)::numeric / NULLIF(SUM(clicks), 0) * 100, 2) AS conversion_rate_pct
FROM campaigns
GROUP BY customer_segment
ORDER BY avg_roi DESC;



SELECT
    target_audience,
    COUNT(*) AS campaign_count,
    ROUND(AVG(roi), 2) AS avg_roi,
    ROUND(SUM(clicks)::numeric / NULLIF(SUM(impressions), 0) * 100, 2) AS ctr_pct,
    ROUND(SUM(conversions)::numeric / NULLIF(SUM(clicks), 0) * 100, 2) AS conversion_rate_pct
FROM campaigns
GROUP BY target_audience
ORDER BY avg_roi DESC;



SELECT
    language,
    COUNT(*) AS campaign_count,
    ROUND(AVG(roi), 2) AS avg_roi,
    ROUND(SUM(clicks)::numeric / NULLIF(SUM(impressions), 0) * 100, 2) AS ctr_pct,
    ROUND(SUM(conversions)::numeric / NULLIF(SUM(clicks), 0) * 100, 2) AS conversion_rate_pct
FROM campaigns
GROUP BY language
ORDER BY avg_roi DESC;