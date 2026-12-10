# Video Game Sales Analysis Using SQL

## Objective
How can SQL be used to extract valuable insights from a dataset? This project explores game releases, platforms, genres, publishers and geographic sales using SQLite and SQL.

## Dataset
Source: [Video Game Sales on Kaggle](https://www.kaggle.com/datasets/gregorut/videogamesales). Input: `vgsales.csv`, 16,598 records, 11 columns. Sales are millions of copies, not revenue. Each row represents a game/platform release; the data is historical and not a complete current market census.

## Data preparation
The original file has 271 missing years and 58 missing publishers, with overlap (307 affected rows). These records were excluded rather than inventing values. One repeated release key (Madden NFL 13, PS3, 2012, Electronic Arts) had conflicting sales; the higher-sales record was retained as an explicit cleaning assumption. The final dataset contains 16,290 releases. The original CSV is preserved locally for reproducibility. Regional and reported global sales are retained as supplied; rounding can cause minor differences.

## Relational structure
| Table | Rows | Keys and purpose |
|---|---:|---|
| platforms | 31 | platform_id PK, unique name |
| genres | 12 | genre_id PK, unique name |
| publishers | 576 | publisher_id PK, unique name |
| games | 16290 | game_id PK (source rank), three dimension FKs, unique release key |
| sales | 16290 | game_id PK and FK to games, five sales measures |

Platforms, genres and publishers each have a one-to-many relationship with games. Games and sales have a one-to-one relationship in this dataset. Integrity checks returned OK and no foreign-key violations. NOT NULL and uniqueness constraints protect the final tables.

## SQL queries and findings

### 1. Top 10 game releases

| game_name | platform_name | release_year | global_sales |
| --- | --- | --- | --- |
| Wii Sports | Wii | 2006 | 82.74 |
| Super Mario Bros. | NES | 1985 | 40.24 |
| Mario Kart Wii | Wii | 2008 | 35.82 |
| Wii Sports Resort | Wii | 2009 | 33.0 |
| Pokemon Red/Pokemon Blue | GB | 1996 | 31.37 |

Showing 5 of 10 result rows.

### 2. Platform sales and release counts

| platform_name | releases | sales_m |
| --- | --- | --- |
| PS2 | 2127 | 1233.46 |
| X360 | 1234 | 969.6 |
| PS3 | 1303 | 949.34 |
| Wii | 1290 | 909.81 |
| DS | 2131 | 818.91 |

Showing 5 of 31 result rows.

### 3. Genre performance

| genre_name | releases | sales_m | avg_sales_m |
| --- | --- | --- | --- |
| Action | 3251 | 1722.84 | 0.53 |
| Sports | 2303 | 1309.23 | 0.568 |
| Shooter | 1282 | 1026.2 | 0.8 |
| Role-Playing | 1470 | 923.83 | 0.628 |
| Platform | 875 | 829.13 | 0.948 |

Showing 5 of 12 result rows.

### 4. Regional sales totals

| north_america | europe | japan | other | global |
| --- | --- | --- | --- | --- |
| 4327.65 | 2406.68 | 1284.27 | 788.91 | 8811.96 |

Showing 1 of 1 result rows.

### 5. Top 10 publishers

| publisher_name | releases | sales_m |
| --- | --- | --- |
| Nintendo | 696 | 1784.43 |
| Electronic Arts | 1338 | 1093.38 |
| Activision | 966 | 721.41 |
| Sony Computer Entertainment | 682 | 607.28 |
| Ubisoft | 918 | 473.54 |

Showing 5 of 10 result rows.

### 6. Yearly sales since 2000

| release_year | releases | sales_m |
| --- | --- | --- |
| 2000 | 349 | 201.56 |
| 2001 | 482 | 331.47 |
| 2002 | 829 | 395.52 |
| 2003 | 775 | 357.85 |
| 2004 | 744 | 414.01 |

Showing 5 of 19 result rows.

### 7. Above-average releases using a subquery

| above_average | overall_avg_m |
| --- | --- |
| 3634 | 0.541 |

Showing 1 of 1 result rows.

### 8. Best-selling genre in Japan using a CTE

| genre_name | japan_sales_m |
| --- | --- |
| Role-Playing | 350.29 |
| Action | 158.65 |
| Sports | 134.76 |
| Platform | 130.65 |
| Misc | 106.67 |

Showing 5 of 5 result rows.

### 9. Publishers with at least 100 releases using LEFT JOIN

| publisher_name | releases | avg_sales_m |
| --- | --- | --- |
| Nintendo | 696 | 2.564 |
| Microsoft Game Studios | 189 | 1.3 |
| Take-Two Interactive | 412 | 0.969 |
| Sony Computer Entertainment | 682 | 0.89 |
| Electronic Arts | 1338 | 0.817 |

Showing 5 of 29 result rows.

### 10. High-selling releases since 2010

| game_name | release_year | platform_name | global_sales |
| --- | --- | --- | --- |
| Kinect Adventures! | 2010 | X360 | 21.82 |
| Grand Theft Auto V | 2013 | PS3 | 21.4 |
| Grand Theft Auto V | 2013 | X360 | 16.38 |
| Pokemon Black/Pokemon White | 2010 | DS | 15.32 |
| Call of Duty: Modern Warfare 3 | 2011 | X360 | 14.76 |

Showing 5 of 19 result rows.

## Key insights
- The leading release is Wii Sports on Wii, with 82.74 million copies.
- PS2 leads platform sales (1233.46 million), while Action leads genre sales (1722.84 million).
- North America recorded 4327.65 million copies, compared with 2406.68 in Europe and 1284.27 in Japan. Japan's leading genre is Role-Playing, demonstrating regional differences.
- Nintendo leads publisher sales. The highest annual total since 2000 is 2008.
- Only 3,634 of 16,290 releases exceed average global sales, suggesting a skewed distribution. Sales totals depend on coverage and release counts, so they do not establish causality or current market share.

## Reproduce in DBeaver
Open the included SQLite database and execute `03_analysis.sql` and `04_data_validation.sql`. To rebuild, create a fresh SQLite database, execute `01_create_tables.sql`, import `vgsales.csv` into the existing `raw_sales` table (header enabled, comma delimiter, map columns by name), and execute `02_data_cleaning.sql` once. Then run analysis and validation. Do not run creation/cleaning scripts on the completed database.

## AI disclosure
ChatGPT assisted with database design, SQL generation, execution checks and README drafting. The provided database and outputs were generated and tested using SQLite; the student should reproduce and review them in DBeaver before submission.
