-- ============================================================================
-- Benchmark Queries: CSV vs. Unpartitioned Parquet vs. Partitioned Parquet
-- Dataset: NYC Taxi (tpep_pickup_datetime, passenger_count, trip_distance, total_amount)
-- ============================================================================

-- ----------------------------------------------------------------------------
-- 1. Global aggregation test (row count & average passenger count)
-- ----------------------------------------------------------------------------
-- CSV
SELECT
    COUNT(*) AS total_rows,
    AVG(TRY(CAST(REPLACE(passenger_count, '"', '') AS DOUBLE))) AS avg_passengers
FROM raw_csv;

-- Parquet (unpartitioned)
SELECT
    COUNT(*) AS total_rows,
    AVG(passenger_count) AS avg_passengers
FROM parquet_unpartitioned;

-- Parquet (partitioned)
SELECT
    COUNT(*) AS total_rows,
    AVG(passenger_count) AS avg_passengers
FROM parquet_partitioned;

-- ----------------------------------------------------------------------------
-- 2. GROUP BY aggregation test (trip count, avg distance, avg total amount)
-- ----------------------------------------------------------------------------
-- CSV
SELECT
    TRY(CAST(REPLACE(CAST(passenger_count AS VARCHAR), '"', '') AS INT)) AS passengers,
    COUNT(*) AS trip_count,
    AVG(TRY(CAST(REPLACE(CAST(trip_distance AS VARCHAR), '"', '') AS DOUBLE))) AS avg_distance,
    AVG(TRY(CAST(REPLACE(CAST(total_amount AS VARCHAR), '"', '') AS DOUBLE))) AS avg_amount
FROM raw_csv
GROUP BY 1
ORDER BY passengers;

-- Parquet (unpartitioned)
SELECT
    passenger_count AS passengers,
    COUNT(*) AS trip_count,
    AVG(TRY(CAST(REPLACE(trip_distance, ',', '') AS DOUBLE))) AS avg_distance,
    AVG(TRY(CAST(REPLACE(total_amount, ',', '') AS DOUBLE))) AS avg_amount
FROM parquet_unpartitioned
GROUP BY passenger_count
ORDER BY passengers;

-- Parquet (partitioned)
SELECT
    passenger_count AS passengers,
    COUNT(*) AS trip_count,
    AVG(TRY(CAST(REPLACE(trip_distance, ',', '') AS DOUBLE))) AS avg_distance,
    AVG(TRY(CAST(REPLACE(total_amount, ',', '') AS DOUBLE))) AS avg_amount
FROM parquet_partitioned
GROUP BY passenger_count
ORDER BY passengers;

-- ----------------------------------------------------------------------------
-- 3. Filter test (filtered subset by pickup date pattern)
-- ----------------------------------------------------------------------------
-- CSV
SELECT
    COUNT(*) AS total_trips,
    AVG(TRY(CAST(REPLACE(REPLACE(TRIM(total_amount), '"', ''), ',', '') AS DOUBLE))) AS avg_amount
FROM raw_csv
WHERE tpep_pickup_datetime LIKE '%05/%/2023%';

-- Parquet (unpartitioned)
SELECT
    COUNT(*) AS total_trips,
    AVG(TRY(CAST(REPLACE(REPLACE(TRIM(total_amount), '"', ''), ',', '') AS DOUBLE))) AS avg_amount
FROM parquet_unpartitioned
WHERE tpep_pickup_datetime LIKE '%05/%/2023%';

-- Parquet (partitioned)
SELECT
    COUNT(*) AS total_trips,
    AVG(TRY(CAST(REPLACE(REPLACE(TRIM(total_amount), '"', ''), ',', '') AS DOUBLE))) AS avg_amount
FROM parquet_partitioned
WHERE tpep_pickup_datetime LIKE '%05/%/2023%';