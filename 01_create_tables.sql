--- Video Game Sales | SQL Final Project

PRAGMA foreign_keys = ON;

CREATE TABLE IF NOT EXISTS raw_sales (
    Rank INTEGER PRIMARY KEY,
    Name TEXT,
    Platform TEXT,
    Year TEXT,
    Genre TEXT,
    Publisher TEXT,
    NA_Sales REAL,
    EU_Sales REAL,
    JP_Sales REAL,
    Other_Sales REAL,
    Global_Sales REAL
);

CREATE TABLE IF NOT EXISTS platforms (
    platform_id INTEGER PRIMARY KEY,
    platform_name TEXT NOT NULL UNIQUE
);

CREATE TABLE IF NOT EXISTS genres (
    genre_id INTEGER PRIMARY KEY,
    genre_name TEXT NOT NULL UNIQUE
);

CREATE TABLE IF NOT EXISTS publishers (
    publisher_id INTEGER PRIMARY KEY,
    publisher_name TEXT NOT NULL UNIQUE
);

CREATE TABLE IF NOT EXISTS games (
    game_id INTEGER PRIMARY KEY,
    game_name TEXT NOT NULL,
    release_year INTEGER NOT NULL,
    platform_id INTEGER NOT NULL REFERENCES platforms(platform_id),
    genre_id INTEGER NOT NULL REFERENCES genres(genre_id),
    publisher_id INTEGER NOT NULL REFERENCES publishers(publisher_id),
    UNIQUE(game_name, release_year, platform_id, genre_id, publisher_id)
);

CREATE TABLE IF NOT EXISTS sales (
    game_id INTEGER PRIMARY KEY REFERENCES games(game_id),
    na_sales REAL NOT NULL CHECK(na_sales >= 0),
    eu_sales REAL NOT NULL CHECK(eu_sales >= 0),
    jp_sales REAL NOT NULL CHECK(jp_sales >= 0),
    other_sales REAL NOT NULL CHECK(other_sales >= 0),
    global_sales REAL NOT NULL CHECK(global_sales >= 0)
);

SELECT name
FROM sqlite_master
WHERE type = 'table'
ORDER BY name;
