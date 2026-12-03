-- Q05: Analisis Jarak terhadap Sumber Hidrologi
-- Berdasarkan Jenis Tutupan Hutan

SELECT
    Cover_Type,
    Cover_Type_Name,

    -- Statistik jarak horizontal
    ROUND(AVG(Horizontal_Distance_To_Hydrology), 2)
        AS rata_rata_jarak_horizontal,

    APPROX_QUANTILES(
        Horizontal_Distance_To_Hydrology, 100
    )[OFFSET(50)] AS median_jarak_horizontal,

    MIN(Horizontal_Distance_To_Hydrology)
        AS jarak_horizontal_minimum,

    MAX(Horizontal_Distance_To_Hydrology)
        AS jarak_horizontal_maksimum,

    ROUND(STDDEV(Horizontal_Distance_To_Hydrology), 2)
        AS standar_deviasi_horizontal,

    -- Statistik jarak vertikal
    ROUND(AVG(Vertical_Distance_To_Hydrology), 2)
        AS rata_rata_jarak_vertikal,

    APPROX_QUANTILES(
        Vertical_Distance_To_Hydrology, 100
    )[OFFSET(50)] AS median_jarak_vertikal,

    MIN(Vertical_Distance_To_Hydrology)
        AS jarak_vertikal_minimum,

    MAX(Vertical_Distance_To_Hydrology)
        AS jarak_vertikal_maksimum,

    ROUND(STDDEV(Vertical_Distance_To_Hydrology), 2)
        AS standar_deviasi_vertikal

FROM
    `myprojek1-515007.forest_cover_analytics.covtype_transformed`

GROUP BY
    Cover_Type,
    Cover_Type_Name

ORDER BY
    Cover_Type;
