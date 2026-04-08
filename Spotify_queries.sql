SELECT COUNT(*) FROM spotify_data;

-- 1. Top 5 Most Popular Songs
SELECT DISTINCT track_name, artists, popularity
FROM spotify_data
ORDER BY popularity DESC
LIMIT 5;

-- 2. Top Genres by Avg Popularity
SELECT track_genre, ROUND(AVG(popularity),2) AS avg_popularity
FROM spotify_data
GROUP BY track_genre
ORDER BY avg_popularity DESC
LIMIT 5;

-- 3. Popularity Distribution
SELECT popularity_group, COUNT(*) AS total_songs
FROM spotify_data
GROUP BY popularity_group
ORDER BY total_songs DESC;

-- 4. Explicit vs Non-Explicit Songs
SELECT explicit, COUNT(*) AS total
FROM spotify_data
GROUP BY explicit;

-- 5. Avg Duration by Genre
SELECT track_genre, 
       ROUND(AVG(duration_min)::numeric, 2) AS avg_duration
FROM spotify_data
GROUP BY track_genre
ORDER BY avg_duration DESC
LIMIT 5;

-- 6. Top Artists by Avg Popularity
SELECT artists, ROUND(AVG(popularity),2) AS avg_popularity
FROM spotify_data
GROUP BY artists
ORDER BY avg_popularity DESC
LIMIT 5;

-- 7. High Popular Songs Only (Filtering)
SELECT track_name, artists, popularity
FROM spotify_data
WHERE popularity > 80
ORDER BY popularity DESC
LIMIT 5;

-- 8. Genre vs Popularity Group
SELECT track_genre, popularity_group, COUNT(*) AS total
FROM spotify_data
GROUP BY track_genre, popularity_group
ORDER BY track_genre
LIMIT 5;

-- 9. Top 5 Genres with Most Songs
SELECT track_genre, COUNT(*) AS total_songs
FROM spotify_data
GROUP BY track_genre
ORDER BY total_songs DESC
LIMIT 5;

-- 10. Songs with Low Energy but High Popularity
SELECT track_name, artists, energy, popularity
FROM spotify_data
WHERE energy < 0.3 AND popularity > 70
ORDER BY popularity DESC
LIMIT 5;

SELECT * FROM spotify_data LIMIT 5;