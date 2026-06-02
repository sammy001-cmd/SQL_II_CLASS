CREATE DATABASE instagram_db;
USE instagram_db;
CREATE TABLE social_media_posts (
  post_id FLOAT,
  description TEXT NOT NULL,
  duration_secs INT NOT NULL,
  publish_time VARCHAR(50) NOT NULL,
  permalink VARCHAR(255) NOT NULL,
  post_type VARCHAR(50) NOT NULL,
  data_comment TEXT NULL,
  date VARCHAR(30) NOT NULL,
  impressions INT NOT NULL,
  reach INT NOT NULL,
  likes INT NOT NULL,
  shares INT NOT NULL,
  follows  VARCHAR(50),
  comments INT NOT NULL,
  saves INT NOT NULL,
  plays  VARCHAR(50)
);
SHOW VARIABLES LIKE 'secure_file_priv';
SET sql_mode = '';
LOAD DATA INFILE "C://ProgramData//MySQL//MySQL Server 8.2//Uploads//Instagram-Data.csv"
INTO TABLE social_media_posts
CHARACTER SET latin1
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS
(
  post_id ,
  description,
  duration_secs ,
  publish_time ,
  permalink ,
  post_type ,
  data_comment,
  date,
  impressions,
  reach ,
  likes ,
  shares,
  follows,
  comments ,
  saves,
  plays 
);
SELECT * FROM social_media_posts;
  -- DESCRIBE social_media_posts;
-- What column are available
SELECT count(*) FROM social_media_posts;
-- How many post are there
SELECT distinct(count(*)) post_id FROM social_media_posts;
-- What are the average impression maximum likes and minimum likeM
SELECT avg(impressions), max(likes),min(likes) FROM social_media_posts;
-- Which column have missing values
SELECT 
    COUNT(*) - COUNT(post_id) AS missing_post_id,
    COUNT(*) - COUNT(description) AS missing_description,
    COUNT(*) - COUNT(duration_secs) AS missing_duration,
    COUNT(*) - COUNT(publish_time) AS missing_publish_time,
    COUNT(*) - COUNT(permalink) AS missing_permalink,
    COUNT(*) - COUNT(post_type) AS missing_post_type,
	COUNT(*) - COUNT(data_comment) AS missing_data_comment,
	COUNT(*) - COUNT(impressions) AS missing_impressions,
	COUNT(*) - COUNT(reach) AS missing_reach,
	COUNT(*) - COUNT(shares) AS missing_shares,
	COUNT(*) - COUNT(follows) AS missing_follows,
	COUNT(*) - COUNT(comments) AS missing_comments,
	COUNT(*) - COUNT(saves) AS missing_saves,
	COUNT(*) - COUNT(plays) AS missing_plays
FROM social_media_posts;

-- How many rows are affected
SELECT COUNT(*) AS affected_rows 
FROM social_media_posts 
WHERE description IS NULL;
SELECT COUNT(*) AS affected_rows 
FROM social_media_posts 
WHERE plays IS NULL;
 -- What is the frequency distribution of post type, and which perform best in terms of engagement
 SELECT post_type,
 count(*) AS total_posts
 FROM
 social_media_posts
 GROUP BY post_type
 ORDER BY total_posts DESC;
 
-- What is the ratio of likes and saves  to impressions for each post?
SELECT 
post_id,
likes / impressions AS likes_ratio,
saves / impressions AS saves_ratio
FROM social_media_posts;

-- How do total impressions and likes vary by  Date , and which days perform best
SELECT 
    DATE(publish_time) AS post_date,
    SUM(impressions) AS total_impressions,
    SUM(likes) AS total_likes
FROM social_media_posts
GROUP BY post_date
ORDER BY post_date;

-- Best performing days
SELECT 
    DATE(publish_time) AS post_date,
    SUM(impressions) AS total_impressions
FROM social_media_posts
GROUP BY post_date
ORDER BY total_impressions DESC;

-- Are there any posts with impressions significantly higher or lower than the average
SELECT *
FROM social_media_posts
WHERE impressions > (SELECT AVG(impressions )FROM social_media_posts);
-- lower
SELECT *
FROM social_media_posts
WHERE impressions < (SELECT AVG(impressions )FROM social_media_posts);