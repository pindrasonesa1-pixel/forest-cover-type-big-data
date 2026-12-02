-- Q03: Distribusi Jenis Tutupan Hutan
-- Berdasarkan Kelompok Elevasi

WITH distribusi AS (
    SELECT
        Elevation_Group,
        Cover_Type,
        Cover_Type_Name,
        COUNT(*) AS jumlah_observasi
    FROM
        `myprojek1-515007.forest_cover_analytics.covtype_transformed`
    GROUP BY
        Elevation_Group,
        Cover_Type,
        Cover_Type_Name
)

SELECT
    Elevation_Group,
    Cover_Type,
    Cover_Type_Name,
    jumlah_observasi,
    SUM(jumlah_observasi) OVER (
        PARTITION BY Elevation_Group
    ) AS total_observasi_elevasi,
    ROUND(
        jumlah_observasi * 100.0 /
        SUM(jumlah_observasi) OVER (
            PARTITION BY Elevation_Group
        ),
        2
    ) AS persentase
FROM
    distribusi
ORDER BY
    CASE Elevation_Group
        WHEN 'Rendah' THEN 1
        WHEN 'Menengah' THEN 2
        WHEN 'Tinggi' THEN 3
        WHEN 'Sangat Tinggi' THEN 4
        ELSE 5
    END,
    Cover_Type;
