-- Q07: Distribusi Jenis Tutupan Hutan
-- Berdasarkan Wilderness Area

WITH data_wilderness AS (
    SELECT
        Cover_Type,
        Cover_Type_Name,
        CASE
            WHEN Wilderness_Area1 = 1 THEN 'Wilderness Area 1'
            WHEN Wilderness_Area2 = 1 THEN 'Wilderness Area 2'
            WHEN Wilderness_Area3 = 1 THEN 'Wilderness Area 3'
            WHEN Wilderness_Area4 = 1 THEN 'Wilderness Area 4'
        END AS wilderness_area
    FROM
        `myprojek1-515007.forest_cover_analytics.covtype_transformed`
)

SELECT
    wilderness_area,
    Cover_Type,
    Cover_Type_Name,
    COUNT(*) AS jumlah_observasi,

    SUM(COUNT(*)) OVER (
        PARTITION BY wilderness_area
    ) AS total_observasi_area,

    ROUND(
        COUNT(*) * 100.0 /
        SUM(COUNT(*)) OVER (
            PARTITION BY wilderness_area
        ),
        2
    ) AS persentase

FROM
    data_wilderness

GROUP BY
    wilderness_area,
    Cover_Type,
    Cover_Type_Name

ORDER BY
    wilderness_area,
    Cover_Type;
