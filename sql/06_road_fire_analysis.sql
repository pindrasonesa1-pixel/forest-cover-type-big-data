-- Q06: Analisis Jarak terhadap Jalan dan Titik Api

SELECT
    Cover_Type,
    Cover_Type_Name,

    -- Statistik jarak terhadap jalan
    ROUND(AVG(Horizontal_Distance_To_Roadways), 2)
        AS rata_rata_jarak_jalan,

    APPROX_QUANTILES(
        Horizontal_Distance_To_Roadways, 100
    )[OFFSET(50)] AS median_jarak_jalan,

    MIN(Horizontal_Distance_To_Roadways)
        AS jarak_jalan_minimum,

    MAX(Horizontal_Distance_To_Roadways)
        AS jarak_jalan_maksimum,

    ROUND(STDDEV(Horizontal_Distance_To_Roadways), 2)
        AS standar_deviasi_jarak_jalan,

    -- Statistik jarak terhadap titik api
    ROUND(AVG(Horizontal_Distance_To_Fire_Points), 2)
        AS rata_rata_jarak_titik_api,

    APPROX_QUANTILES(
        Horizontal_Distance_To_Fire_Points, 100
    )[OFFSET(50)] AS median_jarak_titik_api,

    MIN(Horizontal_Distance_To_Fire_Points)
        AS jarak_titik_api_minimum,

    MAX(Horizontal_Distance_To_Fire_Points)
        AS jarak_titik_api_maksimum,

    ROUND(STDDEV(Horizontal_Distance_To_Fire_Points), 2)
        AS standar_deviasi_jarak_titik_api

FROM
    `myprojek1-515007.forest_cover_analytics.covtype_transformed`

GROUP BY
    Cover_Type,
    Cover_Type_Name

ORDER BY
    Cover_Type;
