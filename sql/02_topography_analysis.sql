-- Q02: Analisis Karakteristik Topografi
-- Berdasarkan Jenis Tutupan Hutan

SELECT
    Cover_Type,
    Cover_Type_Name,

    -- Statistik Elevasi
    ROUND(AVG(Elevation), 2) AS rata_rata_elevasi,
    APPROX_QUANTILES(Elevation, 100)[OFFSET(50)] AS median_elevasi,
    MIN(Elevation) AS elevasi_minimum,
    MAX(Elevation) AS elevasi_maksimum,
    ROUND(STDDEV(Elevation), 2) AS standar_deviasi_elevasi,

    -- Statistik Kemiringan Lereng
    ROUND(AVG(Slope), 2) AS rata_rata_slope,
    APPROX_QUANTILES(Slope, 100)[OFFSET(50)] AS median_slope,
    MIN(Slope) AS slope_minimum,
    MAX(Slope) AS slope_maksimum,
    ROUND(STDDEV(Slope), 2) AS standar_deviasi_slope

FROM
    `myprojek1-515007.forest_cover_analytics.covtype_transformed`

GROUP BY
    Cover_Type,
    Cover_Type_Name

ORDER BY
    Cover_Type;
