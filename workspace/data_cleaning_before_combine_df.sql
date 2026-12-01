USE DATABASE globalmarket;
USE SCHEMA public;

/*
COLUMN METADATA
order_date TIMESTAMP NULL,
product_name VARCHAR NULL,
revenue NUMBER NULL,
cost NUMBER NULL,
unit_price NUMBER NULL,
category VARCHAR NULL,
sub_category VARCHAR NULL,
country VARCHAR NULL,
region VARCHAR NULL,
payment_method VARCHAR NULL,
creator_followers NUMBER NULL,
engagements NUMBER NULL,
engagement_rate NUMBER NULL,
likes NUMBER NULL,
shares NUMBER NULL,
saves NUMBER NULL,
retention_score NUMBER NULL,
rewatch_rate NUMBER NULL,
product_clicks NUMBER NULL,
profile_visits NUMBER NULL,
creator_cpa NUMBER NULL,
cac NUMBER NULL,
shipping_speed VARCHAR NULL,
affiliate_cpa NUMBER NULL,
campaign_cpa NUMBER NULL,
quantity NUMBER NULL,
year NUMBER NULL,
month NUMBER NULL,
day NUMBER NULL,
quarter VARCHAR NULL,
season VARCHAR NULL,
day_of_week NUMBER NULL,
is_weekend BOOLEAN NULL,
product_rating_ave NUMBER NULL,
product_review_count NUMBER NULL,
discount_percent NUMBER NULL,
profit_margin_percentage NUMBER NULL,
rating NUMBER NULL,
creator_followers NUMBER NULL,
engagements NUMBER NULL,
engagement_rate NUMBER NULL,
likes NUMBER NULL,
shares NUMBER NULL,
saves NUMBER NULL,
retention_score NUMBER NULL,
rewatch_rate NUMBER NULL,
product_clicks NUMBER NULL,
profile_visits NUMBER NULL,
creator_cpa NUMBER NULL,
cac NUMBER NULL,
shipping_speed VARCHAR NULL,
affiliate_cpa NUMBER NULL,
campaign_cpa NUMBER NULL,
b2b BOOLEAN NULL,
*/

/*
ALTER TABLE globalmarket.public.ecoglobalb2b2022_2025
ADD revenue NUMBER NULL,
    creator_followers NUMBER NULL,
    engagements NUMBER NULL,
    engagement_rate NUMBER NULL,
    likes NUMBER NULL,
    shares NUMBER NULL,
    saves NUMBER NULL,
    retention_score NUMBER NULL,
    rewatch_rate NUMBER NULL,
    product_clicks NUMBER NULL,
    profile_visits NUMBER NULL,
    creator_cpa NUMBER NULL,
    cac NUMBER NULL,
    shipping_speed VARCHAR NULL,
    affiliate_cpa NUMBER NULL,
    campaign_cpa NUMBER NULL,
    month NUMBER NULL,
    day NUMBER NULL,
    quarter VARCHAR NULL,
    season VARCHAR NULL,
    day_of_week NUMBER NULL,
    is_weekend BOOLEAN NULL,
    product_rating_ave NUMBER NULL,
    product_review_count NUMBER NULL,
    discount_percent NUMBER NULL,
    profit_margin_percentage NUMBER NULL,
    rating NUMBER NULL,
    creator_followers NUMBER NULL,
    engagements NUMBER NULL,
    engagement_rate NUMBER NULL,
    likes NUMBER NULL,
    shares NUMBER NULL,
    saves NUMBER NULL,
    retention_score NUMBER NULL,
    rewatch_rate NUMBER NULL,
    product_clicks NUMBER NULL,
    profile_visits NUMBER NULL,
    b2b BOOLEAN NULL;
*/

/*
ALTER TABLE globalmarket.public.eco2021_2024 
ADD creator_followers NUMBER NULL,
    engagements NUMBER NULL,
    engagement_rate NUMBER NULL,
    likes NUMBER NULL,
    shares NUMBER NULL,
    saves NUMBER NULL,
    retention_score NUMBER NULL,
    rewatch_rate NUMBER NULL,
    product_clicks NUMBER NULL,
    profile_visits NUMBER NULL,
    creator_cpa NUMBER NULL,
    cac NUMBER NULL,
    shipping_speed VARCHAR NULL,
    affiliate_cpa NUMBER NULL,
    campaign_cpa NUMBER NULL,
    day NUMBER NULL,
    day_of_week NUMBER NULL,
    is_weekend BOOLEAN NULL,
    product_rating_ave NUMBER NULL,
    product_review_count NUMBER NULL,
    rating NUMBER NULL,
    profit_margin NUMBER NULL;
*/

/*
ALTER TABLE globalmarket.public.eco2022_2023 
ADD creator_followers NUMBER NULL,
    engagements NUMBER NULL,
    engagement_rate NUMBER NULL,
    likes NUMBER NULL,
    shares NUMBER NULL,
    saves NUMBER NULL,
    retention_score NUMBER NULL,
    rewatch_rate NUMBER NULL,
    product_clicks NUMBER NULL,
    profile_visits NUMBER NULL,
    creator_cpa NUMBER NULL,
    cac NUMBER NULL,
    shipping_speed VARCHAR NULL,
    affiliate_cpa NUMBER NULL,
    campaign_cpa NUMBER NULL,
    day NUMBER NULL,
    day_of_week NUMBER NULL,
    is_weekend BOOLEAN NULL,
    product_rating_ave NUMBER NULL,
    product_review_count NUMBER NULL,
    rating NUMBER NULL,
    profit_margin NUMBER NULL;
*/

/*
ALTER TABLE globalmarket.public.eco2024_2026 
ADD creator_followers NUMBER NULL,
    engagements NUMBER NULL,
    engagement_rate NUMBER NULL,
    likes NUMBER NULL,
    shares NUMBER NULL,
    saves NUMBER NULL,
    retention_score NUMBER NULL,
    rewatch_rate NUMBER NULL,
    product_clicks NUMBER NULL,
    profile_visits NUMBER NULL,
    creator_cpa NUMBER NULL,
    cac NUMBER NULL,
    shipping_speed VARCHAR NULL,
    affiliate_cpa NUMBER NULL,
    campaign_cpa NUMBER NULL,
    day_of_week NUMBER NULL,
    product_rating_ave NUMBER NULL,
    product_review_count NUMBER NULL,
    profit_margin NUMBER NULL;
*/

/*
ALTER TABLE globalmarket.public.ecoamazon2025
ADD creator_followers NUMBER NULL,
    engagements NUMBER NULL,
    engagement_rate NUMBER NULL,
    likes NUMBER NULL,
    shares NUMBER NULL,
    saves NUMBER NULL,
    retention_score NUMBER NULL,
    rewatch_rate NUMBER NULL,
    product_clicks NUMBER NULL,
    profile_visits NUMBER NULL,
    creator_cpa NUMBER NULL,
    cac NUMBER NULL,
    shipping_speed VARCHAR NULL,
    affiliate_cpa NUMBER NULL,
    campaign_cpa NUMBER NULL,
    day_of_week NUMBER NULL,
    profit_margin NUMBER NULL;
*/

/*
ALTER TABLE globalmarket.public.tiktok
ADD sub_category VARCHAR NULL,
    country VARCHAR NULL,
    region VARCHAR NULL,
    quantity NUMBER NULL,
    quarter VARCHAR NULL,
    is_weekend BOOLEAN NULL,
    product_rating_ave NUMBER NULL,
    product_review_count NUMBER NULL,
    rating NUMBER NULL,
    discount_percent NUMBER NULL,
    profit_margin_percentage NUMBER NULL;*/

/*
ALTER TABLE globalmarket.public.eco2022_2023 DROP COLUMN quater;

SELECT COUNT(*) AS row_count
FROM globalmarket.public.eco2021_2024;

DROP TABLE globalmarket.public.globalmarket_base_v1;

ALTER TABLE globalmarket.public.eco2022_2023
ADD year NUMBER NULL,
    month NUMBER NULL;

ALTER TABLE globalmarket.public.globalmarket_base_v1
ADD product_rating NUMBER NULL,
    product_review NUMBER NULL,
    rating NUMBER NULL,
    is_weekend BOOLEAN NULL,
    stock_quantity NUMBER NULL;

ALTER TABLE globalmarket.public.eco2024_2026
ADD quarter VARCHAR NULL,
    season VARCHAR NULL,
    region VARCHAR NULL,
    discount_percentage NUMBER NULL,
    profit_margin_percentage NUMBER NULL;

ALTER TABLE globalmarket.public.ecoamazon2025
ADD category VARCHAR NULL,
    sub_category VARCHAR NULL,
    country VARCHAR NULL,
    region VARCHAR NULL,
    payment_method VARCHAR NULL,
    price NUMBER NULL,
    creator_followers NUMBER NULL,
    engagements NUMBER NULL,
    engagement_rate NUMBER NULL,
    likes NUMBER NULL,
    shares NUMBER NULL,
    saves NUMBER NULL,
    retention_score NUMBER NULL,
    rewatch_rate NUMBER NULL,
    product_clicks NUMBER NULL,
    profile_visits NUMBER NULL,
    creator_cpa NUMBER NULL,
    cac NUMBER NULL,
    shipping_speed VARCHAR NULL,
    affiliate_cpa NUMBER NULL,
    campaign_cpa NUMBER NULL,
    quantity NUMBER NULL,
    year NUMBER NULL,
    month NUMBER NULL,
    day NUMBER NULL,
    day_of_week NUMBER NULL,
    quarter VARCHAR NULL,
    season VARCHAR NULL,
    is_weekend BOOLEAN NULL,
    product_rating_ave NUMBER NULL,
    product_review_count NUMBER NULL,
    rating NUMBER NULL,
    discount_percent NUMBER NULL,
    profit_margin_percentage NUMBER NULL,
    profit_margin NUMBER NULL;

SELECT *
FROM globalmarket.public.ecoamazon2025
WHERE currentordiscounted_price::VARCHAR = '4.0 out of 5 stars';

DELETE FROM globalmarket.public.globalmarket_base_v2
WHERE revenue::VARCHAR = 'Low Profile Flat Wall Mount Bracket"';

SELECT *
FROM globalmarket.public.globalmarket_base_v2
WHERE revenue::VARCHAR = 'Low Profile Flat Wall Mount Bracket"';

ALTER TABLE globalmarket.public.globalmarket_base_v2
ADD week NUMBER NULL,
    creator_followers NUMBER NULL,
    engagements NUMBER NULL,
    engagement_rate NUMBER NULL,
    likes NUMBER NULL,
    shares NUMBER NULL,
    saves NUMBER NULL,
    retention_score NUMBER NULL,
    rewatch_rate NUMBER NULL,
    product_clicks NUMBER NULL,
    profile_visits NUMBER NULL,
    creator_cpa NUMBER NULL,
    cac NUMBER NULL,
    shipping_speed VARCHAR NULL,
    affiliate_cpa NUMBER NULL,
    campaign_cpa NUMBER NULL;

ALTER TABLE globalmarket.public.tiktok
ADD sub_category VARCHAR NULL,
    country VARCHAR NULL,
    region VARCHAR NULL,
    quantity NUMBER NULL,
    quarter VARCHAR NULL,
    is_weekend BOOLEAN NULL,
    product_rating_ave NUMBER NULL,
    product_review_count NUMBER NULL,
    rating NUMBER NULL,
    discount_percent NUMBER NULL,
    profit_margin_percentage NUMBER NULL;*/

-- DROP TABLE globalmarket.public.globalmarket_base_v1;
-- DROP TABLE globalmarket.public.globalmarket_base_v2;

/*
CREATE OR REPLACE TABLE globalmarket.public.eco2024_2026 AS
SELECT *
FROM globalmarket.public.eco2024_2026
WHERE order_year <> 2026;

ALTER TABLE globalmarket.public.eco2024_2026
RENAME TO globalmarket.public.eco2024_2025;

DROP TABLE globalmarket.public.ecoamazon2025;*/

/*
ALTER TABLE globalmarket.public.eco2021_2024
ADD COLUMN B2B BOOLEAN DEFAULT FALSE;

/*
ALTER TABLE globalmarket.public.eco2022_2023
ADD COLUMN B2B BOOLEAN DEFAULT FALSE;*/

/*
ALTER TABLE globalmarket.public.eco2024_2025
ADD COLUMN B2B BOOLEAN DEFAULT FALSE;*/

/*
ALTER TABLE globalmarket.public.tiktok
ADD COLUMN B2B BOOLEAN DEFAULT FALSE;*/

/*
ALTER TABLE globalmarket.public.ecoglobalb2b2022_2025
ADD COLUMN B2B BOOLEAN DEFAULT TRUE;*/

/*
ALTER TABLE globalmarket.public.eco2021_2024
ADD COLUMN isTiktok BOOLEAN DEFAULT FALSE;*/

/*
ALTER TABLE globalmarket.public.eco2024_2025
ADD COLUMN isTiktok BOOLEAN DEFAULT FALSE;*/

/*
ALTER TABLE globalmarket.public.ecoglobalb2b2022_2025
ADD COLUMN isTiktok BOOLEAN DEFAULT FALSE;*/

/*
ALTER TABLE globalmarket.public.tiktok
ADD COLUMN isTiktok BOOLEAN DEFAULT TRUE;*/

/*
ALTER TABLE globalmarket.public.eco2021_2024
ADD order_id VARCHAR NULL,
    product_id VARCHAR NULL;*/

ALTER TABLE globalmarket.public.eco2022_2023
ADD order_id VARCHAR NULL,
    product_id VARCHAR NULL;