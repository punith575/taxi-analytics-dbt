{{ config(materialized='table') }}

select
    vendor_id,
    date(pickup_datetime) as trip_date,
    count(*) as total_trips,
    sum(trip_distance) as total_distance,
    sum(total_amount) as total_revenue,
    avg(trip_distance) as avg_trip_distance
from {{ ref('stg_yellow_taxi') }}
group by
    vendor_id,
    date(pickup_datetime)
