SELECT COUNT(*)
FROM district_msmes;

SELECT COUNT(*)
FROM district_manufacturing;

SELECT COUNT(*)
FROM district_msmes m
JOIN district_manufacturing f
    ON m.district_key = f.district_key;