use ss5 ;
CREATE TABLE customers (
customers_id INT  primary key  AUTO_INCREMENT,
customers_name VARCHAR(100) not null 
);
CREATE TABLE oders(
oders_id INT PRIMARY key  AUTO_INCREMENT,
oder_date DATE not null ,
customers_id INT NOT NULL ,
FOREIGN KEY (customers_id) REFERENCES customers(customers_id)
);

CREATE TABLE oder_items(
oder_id int  not null ,
Customers_id int not null ,
product_name VARCHAR(50) not null ,
quantity int not null ,
price DECIMAL(12,2) not null ,
PRIMARY KEY( oder_id , product_name),
FOREIGN KEY (oder_id ) REFERENCES oders( oders_id),
FOREIGN KEY (customers_id) REFERENCES customers (customers_id)
);