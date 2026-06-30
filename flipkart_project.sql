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

