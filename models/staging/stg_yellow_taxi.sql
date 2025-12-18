{{ config(materialized='view') }}

select
    "VendorID"               as vendor_id,
    "tpep_pickup_datetime"   as pickup_datetime,
    "trip_distance"          as trip_distance,
    "total_amount"           as total_amount
from {{ source('raw', 'yellow_taxi_raw') }}
