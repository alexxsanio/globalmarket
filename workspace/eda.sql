USE DATABASE globalmarket;
USE SCHEMA public;

/*
SELECT 
    COUNT(*) - COUNT(season) AS null_count_season,
    COUNT(*) - COUNT(order_date) AS null_count_date,
    COUNT(*) - COUNT(order_year) AS null_count_year,
    COUNT(*) - COUNT(order_month) AS null_count_month,
    COUNT(*) - COUNT(order_day) AS null_count_day,
    COUNT(*) - COUNT(quarter) AS null_count_quarter,
    COUNT(*) - COUNT(day_of_week) AS null_count_day_of_week
FROM globalmarket.public.globalmarket_base;*/

/*
SELECT 
    COUNT(*) - COUNT(country) AS null_count_country,
    COUNT(*) - COUNT(region) AS null_count_region
FROM globalmarket.public.globalmarket_base;*/

/*
SELECT country
FROM globalmarket.public.globalmarket_base
ORDER BY RANDOM()
LIMIT 100;*/

/*
SELECT DISTINCT region
FROM globalmarket.public.globalmarket_base
ORDER BY region;*/

/*
The number of rows where country is null but region is not null
99786 rows around the same as how much rows the attribute region 
can't be filled because country is null
*/
/*
SELECT COUNT(*) AS row_count
FROM globalmarket.public.globalmarket_base
WHERE country IS NULL
  AND region IS NOT NULL;*/

--> `product_rating_ave` and `product_review_count` are all nulls from a dropped table, 
--> deleting to clean the table
/*
SELECT 
    COUNT(*) - COUNT(discount_percentage) AS null_count_dscp,
    COUNT(*) - COUNT(profit_margin_percentage) AS null_count_pmgp,
    COUNT(*) - COUNT(rating) AS null_count_rating,
    COUNT(*) - COUNT(product_rating_ave) AS null_count_pra,
    COUNT(*) - COUNT(product_review_count) AS null_count_prc,
    COUNT(*) - COUNT(profit_margin) AS null_count_pm,
    COUNT(*) - COUNT(unit_price_usd) AS null_count_price,
    COUNT(*) - COUNT(profit_usd) AS null_count_profit,
FROM globalmarket.public.globalmarket_base;*/