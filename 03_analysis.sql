-- Video Game Sales | SQL Final Project

-- Query 1: Top 10 game releases
SELECT g.game_name,p.platform_name,g.release_year,s.global_sales FROM games g JOIN platforms p ON g.platform_id=p.platform_id JOIN sales s ON g.game_id=s.game_id ORDER BY s.global_sales DESC,g.game_id LIMIT 10;

-- Query 2: Platform sales and release counts
SELECT p.platform_name,COUNT(g.game_id) AS releases,ROUND(SUM(s.global_sales),2) AS sales_m FROM platforms p JOIN games g ON p.platform_id=g.platform_id JOIN sales s ON g.game_id=s.game_id GROUP BY p.platform_id ORDER BY sales_m DESC;

-- Query 3: Genre performance
SELECT t.genre_name,COUNT(*) AS releases,ROUND(SUM(s.global_sales),2) AS sales_m,ROUND(AVG(s.global_sales),3) AS avg_sales_m FROM genres t JOIN games g ON t.genre_id=g.genre_id JOIN sales s ON g.game_id=s.game_id GROUP BY t.genre_id ORDER BY sales_m DESC;

-- Query 4: Regional sales totals
SELECT ROUND(SUM(na_sales),2) AS north_america,ROUND(SUM(eu_sales),2) AS europe,ROUND(SUM(jp_sales),2) AS japan,ROUND(SUM(other_sales),2) AS other,ROUND(SUM(global_sales),2) AS global FROM sales;

-- Query 5: Top 10 publishers
SELECT p.publisher_name,COUNT(*) AS releases,ROUND(SUM(s.global_sales),2) AS sales_m FROM publishers p JOIN games g ON p.publisher_id=g.publisher_id JOIN sales s ON g.game_id=s.game_id GROUP BY p.publisher_id ORDER BY sales_m DESC LIMIT 10;

-- Query 6: Yearly sales since 2000
SELECT g.release_year,COUNT(*) AS releases,ROUND(SUM(s.global_sales),2) AS sales_m FROM games g JOIN sales s ON g.game_id=s.game_id WHERE g.release_year >= 2000 GROUP BY g.release_year ORDER BY g.release_year;

-- Query 7: Above-average releases using a subquery
SELECT COUNT(*) AS above_average,ROUND((SELECT AVG(global_sales) FROM sales),3) AS overall_avg_m FROM sales WHERE global_sales > (SELECT AVG(global_sales) FROM sales);

-- Query 8: Best-selling genre in Japan using a CTE
WITH genre_sales AS (SELECT t.genre_name,SUM(s.jp_sales) AS jp_m FROM genres t JOIN games g ON t.genre_id=g.genre_id JOIN sales s ON g.game_id=s.game_id GROUP BY t.genre_id) SELECT genre_name,ROUND(jp_m,2) AS japan_sales_m FROM genre_sales ORDER BY jp_m DESC LIMIT 5;

-- Query 9: Publishers with at least 100 releases using LEFT JOIN
SELECT p.publisher_name,COUNT(g.game_id) AS releases,ROUND(AVG(s.global_sales),3) AS avg_sales_m FROM publishers p LEFT JOIN games g ON p.publisher_id=g.publisher_id LEFT JOIN sales s ON g.game_id=s.game_id GROUP BY p.publisher_id HAVING COUNT(g.game_id)>=100 ORDER BY avg_sales_m DESC;

-- Query 10: High-selling releases since 2010
SELECT g.game_name,g.release_year,p.platform_name,s.global_sales FROM games g JOIN sales s ON g.game_id=s.game_id JOIN platforms p ON g.platform_id=p.platform_id WHERE g.release_year>=2010 AND s.global_sales>=10 ORDER BY s.global_sales DESC;