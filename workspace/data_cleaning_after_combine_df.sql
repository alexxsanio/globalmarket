--> use order_date to fill in order_year, order_month and order_day
/*
UPDATE globalmarket.public.globalmarket_base
SET
    order_year = COALESCE(order_year, YEAR(order_date)),
    order_month = COALESCE(order_month, MONTH(order_date)),
    order_day = COALESCE(order_day, DAY(order_date))
WHERE order_date IS NOT NULL
  AND (
      order_year IS NULL
      OR order_month IS NULL
      OR order_day IS NULL
  );*/

--> use order_date and globalholidays_2020_2026 to fill in season, quarter and day_of_week
/*
UPDATE globalmarket.public.globalmarket_base AS t
SET season = CASE
    WHEN t.order_date::DATE IN (
        SELECT h.date::DATE
        FROM globalmarket.public.globalholidays_2020_2026 AS h
    ) THEN 'Holiday'

    WHEN MONTH(t.order_date) IN (12, 1, 2) THEN 'Winter'
    WHEN MONTH(t.order_date) IN (3, 4, 5) THEN 'Spring'
    WHEN MONTH(t.order_date) IN (6, 7, 8) THEN 'Summer'
    WHEN MONTH(t.order_date) IN (9, 10, 11) THEN 'Fall'
END
WHERE t.season IS NULL
  AND t.order_date IS NOT NULL;*/

--> use `order_date` to fill `quarter` and `day_of_week`
/*
UPDATE globalmarket.public.globalmarket_base
SET
    quarter = COALESCE(
        quarter,
        CONCAT('Q', QUARTER(order_date))
    ),
    day_of_week = COALESCE(
        day_of_week,
        DAYOFWEEKISO(order_date) - 1
    )
WHERE order_date IS NOT NULL
  AND (
      quarter IS NULL
      OR day_of_week IS NULL
  );*/

--> use `country` to fill `region`, except `country` with null values 
--> corresponds with `region` with non-null values
/*
UPDATE globalmarket.public.globalmarket_base
SET region = CASE

    WHEN INITCAP(TRIM(country)) IN (
        'Algeria', 'Angola', 'Benin', 'Botswana',
        'Burkina Faso', 'Burundi', 'Cameroon', 'Chad',
        'Egypt', 'Ethiopia', 'Gabon', 'Gambia',
        'Ghana', 'Guinea', 'Kenya', 'Liberia',
        'Libya', 'Madagascar', 'Malawi', 'Mali',
        'Mauritania', 'Mauritius', 'Morocco', 'Mozambique',
        'Namibia', 'Niger', 'Nigeria', 'Rwanda',
        'Senegal', 'Somalia', 'South Africa', 'Sudan',
        'South Sudan', 'Tanzania', 'Tunisia', 'Uganda',
        'Zambia', 'Zimbabwe', 'Congo', 'Eritrea',
        'Sierra Leone', 'Seychelles', 'Djibouti',
        'Comoros', 'Togo', 'Ivory Coast',
        'Democratic Republic Of The Congo',
        'Republic Of The Congo', 'Central African Republic',
        'Equatorial Guinea', 'Lesotho', 'Eswatini',
        'Guinea-Bissau', 'Cape Verde',
        'Sao Tome And Principe'
    ) THEN 'Africa'

    WHEN INITCAP(TRIM(country)) IN (
        'China', 'Japan', 'India', 'South Korea',
        'North Korea', 'Taiwan', 'Hong Kong', 'Macau',
        'Singapore', 'Malaysia', 'Thailand', 'Vietnam',
        'Indonesia', 'Philippines', 'Pakistan',
        'Bangladesh', 'Nepal', 'Sri Lanka', 'Bhutan',
        'Myanmar', 'Cambodia', 'Laos', 'Mongolia',
        'Kazakhstan', 'Uzbekistan', 'Kyrgyzstan',
        'Tajikistan', 'Turkmenistan', 'Afghanistan',
        'Brunei', 'Maldives', 'Timor-Leste'
    ) THEN 'Asia'

    WHEN INITCAP(TRIM(country)) IN (
        'Australia', 'Aus'
    ) THEN 'Australia'

    WHEN INITCAP(TRIM(country)) IN (
        'Uk', 'United Kingdom', 'England', 'Scotland',
        'Wales', 'Northern Ireland', 'Germany', 'France',
        'Italy', 'Spain', 'Portugal', 'Netherlands',
        'Belgium', 'Switzerland', 'Austria', 'Sweden',
        'Norway', 'Denmark', 'Finland', 'Poland',
        'Greece', 'Ireland', 'Czech Republic', 'Czechia',
        'Hungary', 'Romania', 'Ukraine', 'Russia',
        'Iceland', 'Bulgaria', 'Croatia', 'Serbia',
        'Slovakia', 'Slovenia', 'Estonia', 'Latvia',
        'Lithuania', 'Belarus', 'Moldova', 'Albania',
        'Montenegro', 'North Macedonia',
        'Bosnia And Herzegovina', 'Luxembourg',
        'Malta', 'Cyprus', 'Monaco', 'Andorra',
        'Liechtenstein', 'San Marino', 'Vatican City',
        'Kosovo'
    ) THEN 'Europe'

    WHEN INITCAP(TRIM(country)) IN (
        'Saudi Arabia', 'Uae', 'United Arab Emirates',
        'Israel', 'Palestine', 'Qatar', 'Turkey',
        'Türkiye', 'Iran', 'Iraq', 'Jordan',
        'Lebanon', 'Syria', 'Oman', 'Yemen',
        'Kuwait', 'Bahrain'
    ) THEN 'Middle East'

    WHEN INITCAP(TRIM(country)) IN (
        'Usa', 'Us', 'United States',
        'United States Of America', 'Canada', 'Mexico',
        'Guatemala', 'Belize', 'Honduras', 'El Salvador',
        'Nicaragua', 'Costa Rica', 'Panama',
        'Cuba', 'Jamaica', 'Haiti', 'Dominican Republic',
        'Bahamas', 'Barbados', 'Puerto Rico',
        'Trinidad And Tobago', 'Greenland',
        'Dominica', 'Grenada', 'Saint Lucia',
        'Antigua And Barbuda', 'Saint Kitts And Nevis',
        'Saint Vincent And The Grenadines'
    ) THEN 'North America'

    WHEN INITCAP(TRIM(country)) IN (
        'New Zealand', 'Fiji', 'Papua New Guinea',
        'Samoa', 'Tonga', 'Vanuatu', 'Solomon Islands',
        'Kiribati', 'Tuvalu', 'Nauru', 'Palau',
        'Marshall Islands', 'Micronesia',
        'French Polynesia', 'New Caledonia', 'Guam',
        'Cook Islands'
    ) THEN 'Oceania'

    WHEN INITCAP(TRIM(country)) IN (
        'Brazil', 'Argentina', 'Chile', 'Colombia',
        'Peru', 'Ecuador', 'Uruguay', 'Paraguay',
        'Bolivia', 'Venezuela', 'Guyana', 'Suriname',
        'French Guiana'
    ) THEN 'South America'

    ELSE region

END
WHERE region IS NULL
  AND country IS NOT NULL;*/

ALTER TABLE globalmarket.public.globalmarket_base
DROP COLUMN product_rating_ave, product_review_count;