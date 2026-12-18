-- create table practice.norvatis_tbl(id integer,name varchar);
-- INSERT INTO practice.norvatis_tbl (id,name) values(1,'a'),(1,'B');

-- SELECT * FROM practice.norvatis_tbl;
-- SELECT id,string_agg(name,',') as concat from practice.norvatis_tbl GROUP BY 1;
-- SELECT id,concat_ws(',',collect_list(name)) as concat from practice.norvatis_tbl GROUP BY 1;
SELECT
    email,
    SPLIT_PART(email, '@', 2) AS domain
FROM employees;
-- select *,SUBSTRING(city,1,4) as subcity from practice.norvatis_city;
-- create table practice.norvatis_city (city varchar);
-- insert into practice.norvatis_city (city) values('bangalore'),('chennai'),('mumbai');