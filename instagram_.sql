-- 5 oldest users
select  * from users
order by created_at 
limit 5;

-- popular day of week where max accounts created
select dayname(created_at)as high,count(username) as num  from users
group by dayname(created_at)
order by num desc
limit 2;

-- never posted a photo
select * from users
left join photos on users.id=photos.user_id
where image_url is null;

-- most liked photo
SELECT 
	username,
    photo_id, 
	COUNT(*) AS likess
FROM
    photos
        JOIN
    likes ON likes.photo_id = photos.id
        JOIN
    users ON photos.user_id = users.id
GROUP BY photo_id
ORDER BY likess DESC
LIMIT 1;
 
 
 -- avg user post
 SELECT (SELECT Count(*) 
        FROM   photos) / (SELECT Count(*) 
                          FROM   users) AS avg;
                          
                          
-- common used hash tags
select tag_name ,count(*)max_used from tags
join photo_tags on photo_tags.tag_id = tags.id
group by tag_name
order by max_used desc
limit 5;

-- user all liked photos
SELECT username, 
       Count(*) AS num_likes 
FROM   users 
       INNER JOIN likes 
               ON users.id = likes.user_id 
GROUP  BY likes.user_id 
HAVING num_likes = (SELECT Count(*) 
                    FROM   photos); 