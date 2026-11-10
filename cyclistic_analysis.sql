WITH all_trips AS (
    SELECT 
        CAST(trip_id AS STRING) AS ride_id,
        start_time AS started_at,
        end_time AS ended_at,
        CASE WHEN usertype = 'Subscriber' THEN 'member' ELSE 'casual' END AS member_casual
    FROM `cyclistic_data.trips_2019`
    
    UNION ALL
    
    SELECT 
        CAST(ride_id AS STRING) AS ride_id,
        started_at,
        ended_at,
        member_casual
    FROM `cyclistic_data.trips_2020`
)
SELECT 
    member_casual,
    COUNT(ride_id) AS total_rides,
    ROUND(AVG(TIMESTAMP_DIFF(CAST(ended_at AS TIMESTAMP), CAST(started_at AS TIMESTAMP), SECOND) / 60), 2) AS avg_ride_length_minutes
FROM all_trips
WHERE ended_at > started_at
GROUP BY member_casual;