/* ============================================================
   HNG Ride – SQL Business Analysis
   Period: June 2021 – December 2024
   Author: Phemelo Sebopelo
   Database: PostgreSQL
   ============================================================ */


/* ============================================================
   Q1. Top 10 Longest Rides (by distance)
   ============================================================ */

SELECT 
    d.name AS driver_name,
    ri.name AS rider_name,
    r.pickup_city,
    r.dropoff_city,
    r.distance_km,
    p.method AS payment_method
FROM rides_cleaned r
JOIN drivers_cleaned d 
    ON r.driver_id = d.driver_id
JOIN riders_cleaned ri 
    ON r.rider_id = ri.rider_id
JOIN payments_cleaned p 
    ON r.ride_id = p.ride_id
ORDER BY r.distance_km DESC
LIMIT 10;


/* ============================================================
   Q2. Riders Who Signed Up in 2021 and Were Active in 2024
   ============================================================ */

SELECT 
    COUNT(DISTINCT r.rider_id) AS active_2021_riders_in_2024
FROM riders_cleaned r
JOIN rides_cleaned rd 
    ON r.rider_id = rd.rider_id
WHERE EXTRACT(YEAR FROM r.signup_date) = 2021
  AND EXTRACT(YEAR FROM rd.request_date) = 2024;


/* ============================================================
   Q3. Quarterly Revenue & Year-over-Year (YoY) Growth
   ============================================================ */

WITH quarterly_revenue AS (
    SELECT
        EXTRACT(YEAR FROM paid_date) AS year,
        EXTRACT(QUARTER FROM paid_date) AS quarter,
        SUM(amount) AS total_revenue
    FROM payments_cleaned
    WHERE paid_date BETWEEN '2021-01-01' AND '2024-12-31'
    GROUP BY EXTRACT(YEAR FROM paid_date), EXTRACT(QUARTER FROM paid_date)
),
yoy_growth AS (
    SELECT
        curr.year,
        curr.quarter,
        curr.total_revenue,
        prev.total_revenue AS prev_year_revenue,
        ROUND(
            ((curr.total_revenue - prev.total_revenue) 
            / NULLIF(prev.total_revenue, 0)) * 100, 
            2
        ) AS yoy_growth_percent
    FROM quarterly_revenue curr
    LEFT JOIN quarterly_revenue prev
        ON curr.quarter = prev.quarter
       AND curr.year = prev.year + 1
)
SELECT 
    year, 
    quarter, 
    total_revenue,
    prev_year_revenue,
    yoy_growth_percent
FROM yoy_growth
ORDER BY year, quarter;


/* ============================================================
   Q4. Most Consistent Drivers (Avg Monthly Rides)
   ============================================================ */

WITH driver_activity AS (
    SELECT
        r.driver_id,
        COUNT(r.ride_id) AS total_rides,
        MIN(d.signup_date) AS signup_date,
        MAX(r.pickup_date) AS last_ride_date
    FROM rides_cleaned r
    JOIN drivers_cleaned d 
        ON r.driver_id = d.driver_id
    WHERE r.status = 'completed'
    GROUP BY r.driver_id
),
driver_months AS (
    SELECT
        driver_id,
        total_rides,
        signup_date,
        last_ride_date,
        GREATEST(
            (DATE_PART('year', AGE(last_ride_date, signup_date)) * 12
             + DATE_PART('month', AGE(last_ride_date, signup_date))),
            1
        ) AS active_months
    FROM driver_activity
)
SELECT
    d.driver_id,
    dc.name AS driver_name,
    ROUND((total_rides / NULLIF(active_months, 0))::NUMERIC, 2) 
        AS avg_monthly_rides,
    total_rides,
    active_months
FROM driver_months d
JOIN drivers_cleaned dc 
    ON d.driver_id = dc.driver_id
ORDER BY avg_monthly_rides DESC
LIMIT 5;


/* ============================================================
   Q5. Cities with Highest Ride Cancellation Rates
   ============================================================ */

WITH city_cancellation AS (
    SELECT
        pickup_city AS city,
        COUNT(*) AS total_rides,
        COUNT(*) FILTER (WHERE LOWER(status) = 'cancelled') 
            AS cancelled_rides
    FROM rides_cleaned
    GROUP BY pickup_city
)
SELECT
    city,
    total_rides,
    cancelled_rides,
    ROUND(
        (cancelled_rides::NUMERIC / NULLIF(total_rides, 0)) * 100, 
        2
    ) AS cancellation_rate
FROM city_cancellation
ORDER BY cancellation_rate DESC;


/* ============================================================
   Q6. Riders with More Than 10 Rides Who Never Used Cash
   ============================================================ */

WITH rider_ride_counts AS (
    SELECT
        rider_id,
        COUNT(DISTINCT ride_id) AS total_rides
    FROM rides_cleaned
    GROUP BY rider_id
),
riders_no_cash AS (
    SELECT
        r.rider_id
    FROM payments_cleaned p
    JOIN rides_cleaned r 
        ON p.ride_id = r.ride_id
    GROUP BY r.rider_id
    HAVING SUM(
        CASE 
            WHEN LOWER(p.method) = 'cash' THEN 1 
            ELSE 0 
        END
    ) = 0
)
SELECT
    rc.rider_id,
    rd.name AS rider_name,
    rc.total_rides
FROM rider_ride_counts rc
JOIN riders_no_cash nc 
    ON rc.rider_id = nc.rider_id
JOIN riders_cleaned rd 
    ON rc.rider_id = rd.rider_id
WHERE rc.total_rides > 10
ORDER BY rc.total_rides DESC;


/* ============================================================
   Q7. Top 3 Revenue-Generating Drivers per City
   ============================================================ */

WITH city_revenue AS (
    SELECT
        r.pickup_city AS city,
        r.driver_id,
        d.name AS driver_name,
        SUM(p.amount) AS total_revenue
    FROM rides_cleaned r
    JOIN payments_cleaned p 
        ON r.ride_id = p.ride_id
    JOIN drivers_cleaned d 
        ON r.driver_id = d.driver_id
    WHERE r.pickup_date 
        BETWEEN '2021-06-01' AND '2024-12-31'
    GROUP BY r.pickup_city, r.driver_id, d.name
),
ranked_drivers AS (
    SELECT
        city,
        driver_id,
        driver_name,
        total_revenue,
        ROW_NUMBER() OVER (
            PARTITION BY city 
            ORDER BY total_revenue DESC
        ) AS city_rank
    FROM city_revenue
)
SELECT
    city,
    driver_id,
    driver_name,
    total_revenue,
    city_rank
FROM ranked_drivers
WHERE city_rank <= 3
ORDER BY city, city_rank;


/* ============================================================
   Q8. Top 10 Drivers Eligible for Performance Bonus
   ============================================================ */

SELECT 
    d.driver_id,
    d.name AS driver_name,
    COUNT(r.ride_id) AS total_rides,
    d.rating AS avg_rating,
    ROUND(
        (SUM(
            CASE 
                WHEN r.status = 'Cancelled' THEN 1 
                ELSE 0 
            END
        ) * 100.0) / COUNT(r.ride_id),
        2
    ) AS cancellation_rate
FROM rides_cleaned r
JOIN drivers_cleaned d 
    ON r.driver_id = d.driver_id
GROUP BY d.driver_id, d.name, d.rating
HAVING 
    COUNT(r.ride_id) >= 30
    AND AVG(d.rating) >= 4.5
    AND (
        SUM(
            CASE 
                WHEN r.status = 'Cancelled' THEN 1 
                ELSE 0 
            END
        ) * 100.0 / COUNT(r.ride_id)
    ) < 5
ORDER BY avg_rating DESC, total_rides DESC
LIMIT 10;
