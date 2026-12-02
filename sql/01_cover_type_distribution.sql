-- Q01: Analisis Distribusi Jenis Tutupan Hutan

SELECT
    Cover_Type,
    Cover_Type_Name,
    COUNT(*) AS jumlah_observasi,
    ROUND(
        COUNT(*) * 100.0 /
        SUM(COUNT(*)) OVER (),
        2
    ) AS persentase
FROM
    `myprojek1-515007.forest_cover_analytics.covtype_transformed`
GROUP BY
    Cover_Type,
    Cover_Type_Name
ORDER BY
    Cover_Type;
