-- Q04: Distribusi Jenis Tutupan Hutan
-- Berdasarkan Kelompok Kemiringan Lereng

WITH distribusi AS (
    SELECT
        Slope_Group,
        Cover_Type,
        Cover_Type_Name,
        COUNT(*) AS jumlah_observasi
    FROM
        `myprojek1-515007.forest_cover_analytics.covtype_transformed`
    GROUP BY
        Slope_Group,
        Cover_Type,
        Cover_Type_Name
)

SELECT
    Slope_Group,
    Cover_Type,
    Cover_Type_Name,
    jumlah_observasi,
    SUM(jumlah_observasi) OVER (
        PARTITION BY Slope_Group
    ) AS total_observasi_slope,
    ROUND(
        jumlah_observasi * 100.0 /
        SUM(jumlah_observasi) OVER (
            PARTITION BY Slope_Group
        ),
        2
    ) AS persentase
FROM
    distribusi
ORDER BY
    CASE Slope_Group
        WHEN 'Datar-Landai' THEN 1
        WHEN 'Agak Miring' THEN 2
        WHEN 'Miring' THEN 3
        WHEN 'Curam' THEN 4
        ELSE 5
    END,
    Cover_Type;
