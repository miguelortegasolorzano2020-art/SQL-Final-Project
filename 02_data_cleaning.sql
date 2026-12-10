-- Video Game Sales | SQL Final Project
-- Import vgsales.csv into raw_sales before executing this script.
-- Exclude missing year/publisher and retain the highest-sales row per release key.
PRAGMA foreign_keys = ON;

DROP TABLE IF EXISTS temp.clean_sales;

CREATE TEMP TABLE clean_sales AS
WITH ranked AS (
    SELECT *,
        ROW_NUMBER() OVER (
            PARTITION BY Name, Platform, Year, Genre, Publisher
            ORDER BY Global_Sales DESC, Rank ASC
        ) AS rn
    FROM raw_sales
    WHERE NULLIF(TRIM(Year), '') IS NOT NULL
        AND Year <> 'N/A'
        AND NULLIF(TRIM(Publisher), '') IS NOT NULL
        AND Publisher <> 'N/A'
)
SELECT *
FROM ranked
WHERE rn = 1;

INSERT INTO platforms(platform_name)
SELECT DISTINCT Platform
FROM clean_sales
ORDER BY Platform;

INSERT INTO genres(genre_name)
SELECT DISTINCT Genre
FROM clean_sales
ORDER BY Genre;

INSERT INTO publishers(publisher_name)
SELECT DISTINCT Publisher
FROM clean_sales
ORDER BY Publisher;

INSERT INTO games
SELECT r.Rank, r.Name, CAST(r.Year AS INTEGER),
       p.platform_id, g.genre_id, b.publisher_id
FROM clean_sales r
JOIN platforms p ON r.Platform = p.platform_name
JOIN genres g ON r.Genre = g.genre_name
JOIN publishers b ON r.Publisher = b.publisher_name;

INSERT INTO sales
SELECT Rank, NA_Sales, EU_Sales, JP_Sales,
       Other_Sales, Global_Sales
FROM clean_sales;
SELECT
    (SELECT COUNT(*) FROM games) AS games,
    (SELECT COUNT(*) FROM sales) AS sales,
    (SELECT COUNT(*) FROM platforms) AS platforms,
    (SELECT COUNT(*) FROM genres) AS genres,
    (SELECT COUNT(*) FROM publishers) AS publishers;