# Cyclistic Bike-Share Analysis (Google Data Analytics Case Study)

## Panoramica del Progetto
Questo case study fa parte del programma **Google Data Analytics Professional Certificate**. L'obiettivo dell'analisi è comprendere come i clienti occasionali (casual) e gli abbonati annuali (members) utilizzano le biciclette Cyclistic in modo diverso, per fornire raccomandazioni basate sui dati volte a convertire gli utenti occasionali in abbonati.

## Strumenti Utilizzati
* **Google BigQuery (SQL):** Per l'unione dei dataset (Q1 2019 e Q1 2020), la trasformazione dei dati e l'aggregazione delle metriche chiave.
* **GitHub:** Per la documentazione del progetto e l'hosting del codice.

## Query SQL Utilizzata
Il codice completo per pulire e aggregare i dati si trova nel file `cyclistic_analysis.sql`.

```sql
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
