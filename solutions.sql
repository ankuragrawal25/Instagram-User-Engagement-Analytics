-- 1. We want to reward our users who have been around the longest.
--    Find the 5 oldest users. 

SELECT * 
FROM users
ORDER BY created_at LIMIT 5;


-- 2. What day of the week do most users register on?
--    We need to figure out when to schedule an ad campaign.
--    Most Popular Registration Date

SELECT 
DAYNAME(created_at) AS day,
COUNT(*) AS total
FROM users
GROUP BY day
ORDER BY total DESC
LIMIT 2;


-- 3. We want to target our inactive users with an email campaign.
--    Find the users who have never posted a photo.
--    Identify Inactive Users

SELECT username
FROM users
LEFT JOIN photos
ON users.id = photos.user_id
WHERE image_url IS NULL;


-- 4. We're running a new context to see who can get the most likes on a single photo.
--    Who won?
--    Identify most popular photo (and user who created it)

SELECT photos.id, photos.image_url, COUNT(*) AS total, users.username
FROM photos
INNER JOIN likes
ON likes.photo_id = photos.id
INNER JOIN users
ON photos.user_id = users.id
GROUP BY photos.id
ORDER BY total DESC
LIMIT 1;


-- 5. Our Investors wants to know..
--    How many times does the average user post?
--    Calculate avg number of photos per user

--   Total number of photos / Total number of users

SELECT (
	(SELECT COUNT(*) FROM photos) / (SELECT COUNT(*) FROM users) 
) AS avg;


-- 6. A Brand wants to know which hashtags to use in a post
--    What are the top 5 most commonly used hashtags?

SELECT tags.tag_name, COUNT(*) AS total
FROM photo_tags
JOIN tags 
ON tags.id = photo_tags.tag_id
GROUP BY tags.id
ORDER BY total DESC
LIMIT 5;


-- 7. We have a small problem with bots on our site..
--    Find users who have liked every single photo on the site

SELECT username, user_id, COUNT(*) AS num_likes
FROM users
INNER JOIN likes
ON users.id = likes.user_id
GROUP BY likes.user_id
HAVING num_likes = (SELECT COUNT(*) FROM photos);





