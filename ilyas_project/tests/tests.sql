{{ config(
    severity='error') }}

SELECT 
    1
FROM 
    {{ source('ingesting','bookings') }}
WHERE 
    BOOKING_AMOUNT < 10
    