SELECT a.num ConsecutiveNums from practice.logs a join practice.logs b on a.num=b.num and a.id=b.id+1
join practice.logs c on a.num=c.num and a.id=c.id+2;
-- create table practice.logs(id integer,num integer);
-- INSERT into practice.logs(id,num) values(1,1),(2,1),(3,1),(4,2),(5,1),(6,2),(7,2);