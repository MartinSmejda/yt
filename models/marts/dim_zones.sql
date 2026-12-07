{{ config(
    materialized='table',
    engine='MergeTree()',
    order_by='(location_id)'
) }}

SELECT
    location_id,
    borough,
    zone_name,
    service_zone
FROM {{ ref('stg_taxi_zones') }}