use ss5 ;
CREATE TABLE product(
product_id int PRIMARY KEY ,
product_name varchar(100) not null ,
category varchar(100) not null ,
price DECIMAL(12,2) not null 
);
SELECT*
from product
where category in (
SELECT DISTINCT category 
from products
where price > 20000000
) ;
SELECT *
FROM product p
WHERE price = (
    SELECT MAX(price)
    FROM product
    WHERE category = p.category
);
SELECT *
from product 
WHERE price > ( SELECT avg(price) from product );
