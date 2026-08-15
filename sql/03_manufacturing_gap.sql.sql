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
),

district_data AS (
    SELECT
        district_name,
        state_name,
        manufacturing_total * 100.0 / total
            AS district_manufacturing_share
    FROM district_msmes
    JOIN district_manufacturing
        ON district_msmes.district_key = district_manufacturing.district_key
)

SELECT
    district_data.state_name,
    district_data.district_name,
    district_data.district_manufacturing_share,
    state_summary.state_manufacturing_share,
    district_data.district_manufacturing_share
        - state_summary.state_manufacturing_share
        AS relative_manufacturing_gap

FROM state_summary
JOIN district_data
    ON state_summary.state_name = district_data.state_name;