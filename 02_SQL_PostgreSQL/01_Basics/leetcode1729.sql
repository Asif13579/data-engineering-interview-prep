-- create table practice.followers (user_id integer,follower_id integer);
-- insert into practice.followers (user_id,follower_id) values(0,1),(1,0),(2,0),(2,1);
-- select * from practice.followers;

-- select user_id,count(follower_id) as followers_count from practice.followers GROUP BY user_id ORDER BY user_id asc;
-- select user_id,count(DISTINCT follower_id) as followers_count from practice.followers GROUP BY user_id order by user_id asc;

select * from binarytree;