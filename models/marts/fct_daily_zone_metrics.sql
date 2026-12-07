{{ config(
    materialized='table',
    engine='MergeTree()',
    order_by='(datum_jizdy, pickup_location_id)'
) }}

WITH jizdy AS (
    SELECT * FROM {{ ref('stg_nyc_yellow_taxi') }}
),

zony AS (
    SELECT * FROM {{ ref('dim_zones') }}
)

SELECT
    j.datum_jizdy,
    j.pickup_location_id,
    z.borough,
    z.zone_name,
    count() AS celkem_jizd,
    round(sum(j.celkem_usd), 2) AS celkove_trzby_usd,
    round(avg(j.vzdalenost_mil), 2) AS prumerna_vzdalenost_mil,
    round(avg(j.dysko_usd), 2) AS prumerne_dysko_usd
FROM jizdy AS j
LEFT JOIN zony AS z
    ON j.pickup_location_id = z.location_id
GROUP BY
    j.datum_jizdy,
    j.pickup_location_id,
    z.borough,
    z.zone_name