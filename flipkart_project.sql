CREATE TABLE flipkart_db (
    product_id SERIAL PRIMARY KEY,
    worker_name VARCHAR(20),
    sku_code VARCHAR(20),
    price INT CHECK (price > 0),
    stock_quantity INT CHECK (stock_quantity > 0),
    category VARCHAR(100) NOT NULL,
    added_on DATE DEFAULT CURRENT_DATE,
    last_update DATE
);

insert into flipkart_db(worker_name,sku_code,price,stock_quantity,category)
values ('deb biswas','sk109d',1200,30,'Tshirt'),
	   ('raj deep','dk12kf',200,21,'electrical'),
	   ('rohan','dk1235g',12000,200,'Iron product');


select * from flipkart_db;


update flipkart_db
set last_update='2026-10-5'
where product_id=3

select worker_name,category from flipkart_db;

select * from flipkart_db where category='electrical';

select category from flipkart_db;

insert into flipkart_db(worker_name,sku_code,price,stock_quantity,category)
values ('lorenzo','sk983ab',1200,20,'Tshirt'),
       ('zenefer','sk90845',12300,200,'GyM items'),
	   ('loki','wn083453',12344,30,'gym bags'),
	   ('thor','av2345r',1233,34,'electrical'),
	   ('panther','sk45673j',123,34,'kichen');
select worker_name,sku_code from flipkart_db;

select * from flipkart_db where category='GyM items';

select worker_name from flipkart_db Group by worker_name;

select category,count(*) as total_product
from flipkart_db
group by category; ---this is how ypu can do group by 

select category, count(*) from flipkart_db
group by category
having count(*)>1; --- this is how you cab do group by values 

select * from flipkart_db order by price; --- this helps to show all the item by prixe low to high

select * from flipkart_db limit 3; --- this is how ypu can limit show 

select price  as price_,worker_name as worker
from flipkart_db; ---this is how you can change the data name for tempory
select * from flipkart_db;

select distinct category from flipkart_db;---this is you see the unique i  the data base

