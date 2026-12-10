-- Video Game Sales | SQL Final Project

PRAGMA integrity_check;
PRAGMA foreign_key_check;
SELECT (SELECT COUNT(*) FROM games) AS games, (SELECT COUNT(*) FROM sales) AS sales, (SELECT COUNT(*) FROM platforms) AS platforms, (SELECT COUNT(*) FROM genres) AS genres, (SELECT COUNT(*) FROM publishers) AS publishers;
SELECT COUNT(*) AS missing_values FROM games WHERE game_name IS NULL OR release_year IS NULL OR platform_id IS NULL OR genre_id IS NULL OR publisher_id IS NULL;
SELECT COUNT(*) AS missing_sales_values FROM sales WHERE na_sales IS NULL OR eu_sales IS NULL OR jp_sales IS NULL OR other_sales IS NULL OR global_sales IS NULL;
SELECT game_name,release_year,platform_id,genre_id,publisher_id,COUNT(*) AS duplicates FROM games GROUP BY game_name,release_year,platform_id,genre_id,publisher_id HAVING COUNT(*)>1;
SELECT g.game_id FROM games g LEFT JOIN sales s ON g.game_id=s.game_id WHERE s.game_id IS NULL;
