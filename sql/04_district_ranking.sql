SELECT
    state_name,
    district_name,
    total,
    RANK() OVER (
        PARTITION BY state_name
        ORDER BY total DESC
    ) AS district_rank
FROM district_msmes;