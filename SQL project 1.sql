alter table batch7.students
rename column course to learning;

select * from batch7.students

alter table batch7.students
drop column leaning;

create database youtube;
use youtube;

select * from youtube.aadh;

update youtube.aadh
set aadhar=2525
where passport=112321;

set sql_safe_updates=0;

delete from youtube.aadh
where aadhar=2525;

select * from youtube.car_prices
where make="Ford" and color="red"
order by price desc;

select distinct make from youtube.car_prices;

select distinct color from youtube.car_prices;
select * from youtube.car_prices
order by price asc;

select * from youtube.car_prices
order by price desc
limit 5;

select * from youtube.feb_admission
limit 2,2;

select * from youtube.car_prices
where color in ("blue,""silver","red");

select * from youtube.car_prices
where make between "a" and "i";

select * from youtube.aadh
where aadhar is not null;

select * from youtube.car_prices;

select count(*) as Totalsum
from youtube.car_prices;

select * from youtube.car_prices;
select count(color) as totalcount
from youtube.car_prices
where make='ford' and color='white';

select * from youtube.car_prices;

select color,count(color) from youtube.car_prices
group by color;

select upper(make) from youtube.car_prices;

select substring(make,1,3) from youtube.car_prices;

select make,instr(make,"a") from youtube.car_prices

select now();
select current_date();
select datediff("2025-10-11","2022-10-11")/365
as years_old;

select * from youtube.personal;
select * from youtube.personal;

select * from personal as a
inner join city as b
on a.id=b.city-id;

select * from youtube.jan_admission
except
select * from youtube.feb_admission;

select * from youtube.car_prices;

select *, case
when price>=45000 then "high price"
when price>=30000 then "medium price"
else "low price"
end as price_range from youtube.car_prices;

select * from youtube.car_prices;

select *, case
when price>=2016 then "high price"
when price>=2014 then "medium price"
else "low price"
end as price_range from youtube.car_prices;

select * from youtube.car_prices;
select avg(age) from youtube.personal;
select name from personal
where age>=

select*,(price-(select avg(price)from youtube.car_prices)) as diff_prices from youtube.car_prices;

select * from youtube.car_prices;
select*,(price-(select avg(price)from youtube.car_prices)) as high_prices from youtube.car_prices;

select * from youtube.car_prices
where price>(select avg(price)from youtube.car_prices);

select * from youtube.car_prices where mileage<(select min(mileage) from youtube.car_prices where make='toyota');
select * from youtube.car_prices where price>(select avg(price) from youtube.car_prices where make='honda');
select * from youtube.car_prices where year>(select avg(year) from youtube.car_prices where make='nissan');
select * from youtube.car_prices where price=(select max(price) from youtube.car_prices where make='ford');



select * from youtube.car_prices where price>(select avg(price) from youtube.car_prices where make='honda');
select * from youtube.car_prices where state= (select from youtube.car_prices order by price desc limit 1);

CREATE TABLE youtube.sales (
id INT PRIMARY KEY AUTO_INCREMENT,
name VARCHAR(50),
dept VARCHAR(50),
amount DECIMAL(10,2)
);


INSERT INTO youtube.sales (id, name, dept, amount) VALUES
(1, 'Arjun', 'Electronics', 1250.75),
(2, 'Meera', 'Clothing', 980.00),
(3, 'Karan', 'Furniture', 2150.50),
(4, 'Riya', 'Electronics', 1750.00),
(5, 'Arjun', 'Electronics', 1425.60),
(6, 'Priya', 'Groceries', 560.30),
(7, 'Karan', 'Furniture', 3100.20),
(8, 'Riya', 'Electronics', 1980.00),
(9, 'Meera', 'Clothing', 1340.00),
(10, 'David', 'Groceries', 760.45),
(11, 'Priya', 'Groceries', 840.90),
(12, 'Anita', 'Clothing', 1650.75),
(13, 'Arjun', 'Electronics', 1200.00),
(14, 'Karan', 'Furniture', 2900.10),
(15, 'Riya', 'Electronics', 1550.40),
(16, 'Anita', 'Clothing', 1390.00),
(17, 'Meera', 'Clothing', 1015.50),
(18, 'David', 'Groceries', 900.25),
(19, 'Priya', 'Groceries', 600.00),
(20, 'Riya', 'Electronics', 1800.00);

select * from youtube.sales;
select name, amount,
rank() OVER(PARTITION BY name ORDER BY amount)
as running_total
from youtube.sales;

create database amazon;
