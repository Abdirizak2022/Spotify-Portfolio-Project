

--- Spotify Portfolio Project ---


-- create table
DROP TABLE IF EXISTS spotify;
CREATE TABLE spotify (
    artist VARCHAR(255),
    track VARCHAR(255),
    album VARCHAR(255),
    album_type VARCHAR(50),
    danceability FLOAT,
    energy FLOAT,
    loudness FLOAT,
    speechiness FLOAT,
    acousticness FLOAT,
    instrumentalness FLOAT,
    liveness FLOAT,
    valence FLOAT,
    tempo FLOAT,
    duration_min FLOAT,
    title VARCHAR(255),
    channel VARCHAR(255),
    views FLOAT,
    likes BIGINT,
    comments BIGINT,
    licensed BOOLEAN,
    official_video BOOLEAN,
    stream BIGINT,
    energy_liveness FLOAT,
    most_played_on VARCHAR(50)
);




-- EDA -- 

SELECT COUNT(*) FROM spotify

SELECT COUNT(DISTINCT artist) FROM spotify

SELECT DISTINCT album_type FROM spotify

SELECT MAX(duration_min) FROM spotify
SELECT MIN(duration_min) FROM spotify

SELECT * FROM spotify
WHERE duration_min = 0

DELETE FROM spotify
WHERE duration_min = 0



---------------------------------------
-- EASY CATEGORY --
---------------------------------------

-- 1. Retrieve the names of all tracks that have more than 1 billion streams.

SELECT * 
FROM spotify
WHERE stream >1000000000


-- 2. List all albums along with their respective artists.


SELECT 
     album,
	 artist
FROM spotify
GROUP BY 1,2

-- 3. Get the total number of comments for tracks where licensed = TRUE.

SELECT 
	SUM(comments) AS no_of_comments
FROM spotify
WHERE licensed = 'True'


-- 4. Find all tracks that belong to the album type single.

SELECT 
	*
FROM spotify
WHERE album_type = 'single'

-- 5. Count the total number of tracks by each artist.

SELECT 
	artist,
	COUNT(track) AS total_no_songs
FROM spotify
GROUP BY 1
ORDER BY 2

-- 6. Retrieve the names of tracks that have a duration longer than 4 minutes.

SELECT 
	track,
	duration_min
FROM spotify
WHERE duration_min >4
ORDER BY duration_min DESC

-- 7. List all artists who have released more than 5 tracks.

SELECT 
	artist,
	COUNT(*) AS total_tracks
FROM spotify
GROUP BY 1
HAVING COUNT(*) >5


-- 8. Get the average number of streams for each album.

SELECT 
	album,
	avg(stream) AS average_no_streams
FROM spotify
GROUP BY 1

-- 9. Find all tracks where the number of likes is greater than the number of comments.

SELECT 
	artist,
	track,
	likes,
	comments
FROM spotify
WHERE likes > comments

-- 10. Count how many albums exist for each album type.

SELECT 
	album_type,
	COUNT(DISTINCT album) AS Number_albums	
FROM spotify
GROUP BY album_type



---------------------------------------
-- MEDIUM CATEGORY --
---------------------------------------

--  Q 11.Calculate the average danceability of tracks in each album.

SELECT 
	album,
	AVG(danceability) AS avg_danceability
FROM spotify
GROUP BY album
ORDER BY avg_danceability desc


-- Q 12. Find the top 5 tracks with the highest energy values.


SELECT 
	track,
	MAX(energy)AS  Max_energy
FROM spotify
GROUP BY track
ORDER BY Max_energy DESC
LIMIT 5

-- Q 13. List all tracks along with their views and likes where official_video = TRUE.

SELECT 
	track,
	views,
	likes
FROM spotify
WHERE official_video = true


-- Q 14. For each album, calculate the total views of all associated tracks.

SELECT 
	album,
	track,
	SUM(views) AS total_views
FROM spotify
GROUP BY album, track
ORDER BY total_views desc
	
-- Q 15. Retrieve the track names that have been streamed on Spotify more than YouTube.

SELECT * FROM 
(SELECT
	track,
	COALESCE(SUM(CASE WHEN most_played_on = 'Youtube' THEN stream END),0) AS streamed_on_Youtube,
	COALESCE(SUM(CASE WHEN most_played_on = 'Spotify' THEN stream END),0 )AS streamed_on_spotify
FROM spotify
GROUP BY track
) as t1
WHERE streamed_on_spotify > streamed_on_Youtube
	  AND streamed_on_Youtube != 0			

-- Q 16. Rank tracks by popularity within each artist

SELECT 
	artist,
	track,
	RANK() OVER(PARTITION BY artist ORDER BY stream desc) AS track_Rank
FROM spotify

--Q 17. Return the most streamed track in each album.

SELECT * FROM
(SELECT 
 	track,
	album,
	stream,
	RANK() OVER(partition by album ORDER BY stream) AS top_per_album
FROM spotify
) as t
WHERE top_per_album = 1

-- Q 18. Running total of streams per artist

SELECT 
	artist,
	track,
	views,
	SUM(stream) OVER(PARTITION BY artist ORDER BY views DESC) AS total_streams
FROM spotify

-- Q 19. List artists who have released tracks in more than one album

SELECT 
	artist,
	COUNT(DISTINCT album) AS album_count
FROM spotify	
GROUP BY artist
HAVING COUNT(DISTINCT album) > 1
ORDER BY album_count DESC



---------------------------------------
-- ADVANCED CATEGORY --
---------------------------------------


-- Q 20. Find the top 3 most-viewed tracks for each artist using window functions.

SELECT * FROM
(SELECT 
	artist,
	track,
	views,
	ROW_NUMBER() OVER(PARTITION BY artist ORDER BY views DESC ) AS Top_3
FROM spotify
) as t
WHERE Top_3 <= 3


-- Q 21. Write a query to find tracks where the liveness score is above the average.

SELECT * 
FROM spotify
WHERE liveness > 
	(SELECT 
		AVG(liveness)
	FROM spotify
)


-- Q 22. Use a WITH clause to calculate the difference between the highest and lowest energy values for tracks in each album.


WITH CTEs
AS
(SELECT 
	album,
	MAX(energy) AS Lowest_Energy,
	MIN(energy) AS Highest_Energy
FROM spotify
GROUP BY album
)
SELECT 
	album,
    Lowest_Energy - Highest_Energy AS Energy_Difference
FROM CTEs


















	





