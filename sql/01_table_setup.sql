CREATE TABLE campaigns (
    campaign_id VARCHAR(20),
    campaign_type VARCHAR(50),
    target_audience VARCHAR(50),
    duration INTEGER,
    channel_used VARCHAR(100),
    impressions INTEGER,
    clicks INTEGER,
    leads INTEGER,
    conversions INTEGER,
    revenue BIGINT,
    acquisition_cost NUMERIC(10,2),
    roi NUMERIC(10,2),
    language VARCHAR(30),
    engagement_score NUMERIC(5,2),
    customer_segment VARCHAR(50),
    date DATE,
    brand VARCHAR(20),
    total_spend NUMERIC(12,2),
    roi_check NUMERIC(10,4),
    roi_diff NUMERIC(10,4)
);



CREATE TABLE campaigns_by_channel (
    campaign_id VARCHAR(20),
    campaign_type VARCHAR(50),
    target_audience VARCHAR(50),
    duration INTEGER,
    channel_used VARCHAR(100),
    impressions INTEGER,
    clicks INTEGER,
    leads INTEGER,
    conversions INTEGER,
    revenue BIGINT,
    acquisition_cost NUMERIC(10,2),
    roi NUMERIC(10,2),
    language VARCHAR(30),
    engagement_score NUMERIC(5,2),
    customer_segment VARCHAR(50),
    date DATE,
    brand VARCHAR(20),
    channel VARCHAR(30)
);