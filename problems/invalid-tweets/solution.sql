-- Write your PostgreSQL query statement below
SELECT tweet_id
FROM Tweets
WHERE LENGTH(content) > 15;

/*
SELECT tweet_id
FROM Tweets
WHERE CHAR_LENGTH(content) > 15;
*/

/*
SELECT tweet_id
FROM Tweets
WHERE CHARACTER_LENGTH(content) > 15;
*/

/*
WITH TweetLengths AS (
    SELECT
        tweet_id,
        LENGTH(content) AS content_length
    FROM Tweets
)
SELECT tweet_id
FROM TweetLengths
WHERE content_length > 15;
*/

/*
SELECT tweet_id
FROM (
    SELECT
        tweet_id,
        LENGTH(content) AS content_length
    FROM Tweets
) t
WHERE content_length > 15;
*/