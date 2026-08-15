WITH state_summary AS (
    SELECT
        state_name,
        SUM(total) AS state_total_msmes,
        SUM(manufacturing_total) AS state_manufacturing_msmes,
        SUM(manufacturing_total) * 100.0 / SUM(total)
            AS state_manufacturing_share
    FROM district_msmes
    JOIN district_manufacturing
        ON district_msmes.district_key = district_manufacturing.district_key
    GROUP BY state_name
)

SELECT *
FROM state_summary;