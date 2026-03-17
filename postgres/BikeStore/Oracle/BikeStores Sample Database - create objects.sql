/*
--------------------------------------------------------------------
© 2017 sqlservertutorial.net All Rights Reserved
--------------------------------------------------------------------
Name   : BikeStores
Link   : http://www.sqlservertutorial.net/load-sample-database/
Version: 1.0
--------------------------------------------------------------------
*/
-- create schemas
CREATE USER bikestore IDENTIFIED BY secretpassword DEFAULT TABLESPACE USERS;
ALTER USER bikestore QUOTA UNLIMITED ON USERS; 
GRANT CONNECT TO bikestore;
GRANT CREATE TABLE TO bikestore;

ALTER SESSION SET CURRENT_SCHEMA = bikestore;

CREATE TABLE categories (
	category_id INT PRIMARY KEY,
	category_name VARCHAR (255) NOT NULL
);

CREATE TABLE brands (
	brand_id INT PRIMARY KEY,
	brand_name VARCHAR (255) NOT NULL
);

CREATE TABLE products (
	product_id INT PRIMARY KEY,
	product_name VARCHAR (255) NOT NULL,
	brand_id INT NOT NULL,
	category_id INT NOT NULL,
	model_year SMALLINT NOT NULL,
	list_price DECIMAL (10, 2) NOT NULL,
	FOREIGN KEY (category_id) REFERENCES categories (category_id),
	FOREIGN KEY (brand_id) REFERENCES brands (brand_id)
);

CREATE TABLE customers (
	customer_id INT PRIMARY KEY,
	first_name VARCHAR (255) NOT NULL,
	last_name VARCHAR (255) NOT NULL,
	phone VARCHAR (25),
	email VARCHAR (255) NOT NULL,
	street VARCHAR (255),
	city VARCHAR (50),
	state VARCHAR (25),
	zip_code VARCHAR (5)
);

CREATE TABLE stores (
	store_id INT PRIMARY KEY,
	store_name VARCHAR (255) NOT NULL,
	phone VARCHAR (25),
	email VARCHAR (255),
	street VARCHAR (255),
	city VARCHAR (255),
	state VARCHAR (10),
	zip_code VARCHAR (5)
);

CREATE TABLE staffs (
	staff_id INT PRIMARY KEY,
	first_name VARCHAR (50) NOT NULL,
	last_name VARCHAR (50) NOT NULL,
	email VARCHAR (255) NOT NULL UNIQUE,
	phone VARCHAR (25),
	active INT NOT NULL,
	store_id INT NOT NULL,
	manager_id INT,
	FOREIGN KEY (store_id) REFERENCES stores (store_id),
	FOREIGN KEY (manager_id) REFERENCES staffs (staff_id)
);

CREATE TABLE orders (
	order_id INT PRIMARY KEY,
	customer_id INT,
	order_status INT NOT NULL,
	-- Order status: 1 = Pending; 2 = Processing; 3 = Rejected; 4 = Completed
	order_date DATE NOT NULL,
	required_date DATE NOT NULL,
	shipped_date DATE,
	store_id INT NOT NULL,
	staff_id INT NOT NULL,
	FOREIGN KEY (customer_id) REFERENCES customers (customer_id),
	FOREIGN KEY (store_id) REFERENCES stores (store_id),
	FOREIGN KEY (staff_id) REFERENCES staffs (staff_id)
);

CREATE TABLE order_items (
	order_id INT,
	item_id INT,
	product_id INT NOT NULL,
	quantity INT NOT NULL,
	list_price DECIMAL (10, 2) NOT NULL,
	discount DECIMAL (4, 2) NOT NULL,
	PRIMARY KEY (order_id, item_id),
	FOREIGN KEY (order_id) REFERENCES orders (order_id),
	FOREIGN KEY (product_id) REFERENCES products (product_id)
);

CREATE TABLE stocks (
	store_id INT,
	product_id INT,
	quantity INT,
	PRIMARY KEY (store_id, product_id),
	FOREIGN KEY (store_id) REFERENCES stores (store_id),
	FOREIGN KEY (product_id) REFERENCES products (product_id)
);


CREATE SEQUENCE brands_brand_id_seq START WITH 10 INCREMENT BY 1;
CREATE SEQUENCE categories_category_id_seq START WITH 8 INCREMENT BY 1;
CREATE SEQUENCE customers_customer_id_seq START WITH 1446 INCREMENT BY 1;
CREATE SEQUENCE orders_order_id_seq START WITH 1616 INCREMENT BY 1;
CREATE SEQUENCE products_product_id_seq START WITH 1 INCREMENT BY 1;
CREATE SEQUENCE staffs_staff_id_seq START WITH 11 INCREMENT BY 1;
CREATE SEQUENCE stores_store_id_seq START WITH 4 INCREMENT BY 1;

CREATE OR REPLACE TRIGGER BRAND_ID_TRIGGER
BEFORE INSERT ON BRANDS
FOR EACH ROW
BEGIN
	IF :new.BRAND_ID IS NULL THEN 
		SELECT brands_brand_id_seq.NEXTVAL 
		INTO :new.BRAND_ID
		FROM dual;
	END IF;
END;

CREATE OR REPLACE TRIGGER CATEGORY_ID_TRIGGER
BEFORE INSERT ON CATEGORIES
FOR EACH ROW
BEGIN
	IF :new.CATEGORY_ID IS NULL THEN 
		SELECT categories_category_id_seq.NEXTVAL 
		INTO :new.CATEGORY_ID
		FROM dual;
	END IF;
END;

CREATE OR REPLACE TRIGGER CUSTOMER_ID_TRIGGER
BEFORE INSERT ON CUSTOMERS
FOR EACH ROW
BEGIN
	IF :new.CUSTOMER_ID IS NULL THEN 
		SELECT customers_customer_id_seq.NEXTVAL 
		INTO :new.CUSTOMER_ID
		FROM dual;
	END IF;
END;

CREATE OR REPLACE TRIGGER ORDER_ID_TRIGGER
BEFORE INSERT ON ORDERS
FOR EACH ROW
BEGIN
	IF :new.ORDER_ID IS NULL THEN 
		SELECT orders_order_id_seq.NEXTVAL 
		INTO :new.ORDER_ID
		FROM dual;
	END IF;
END;

CREATE OR REPLACE TRIGGER PRODUCT_ID_TRIGGER
BEFORE INSERT ON PRODUCTS
FOR EACH ROW
BEGIN
	IF :new.PRODUCT_ID IS NULL THEN 
		SELECT products_product_id_seq.NEXTVAL 
		INTO :new.PRODUCT_ID
		FROM dual;
	END IF;
END;

CREATE OR REPLACE TRIGGER STAFF_ID_TRIGGER
BEFORE INSERT ON STAFFS
FOR EACH ROW
BEGIN
	IF :new.STAFF_ID IS NULL THEN 
		SELECT staffs_staff_id_seq.NEXTVAL 
		INTO :new.STAFF_ID
		FROM dual;
	END IF;
END;


CREATE OR REPLACE TRIGGER STORE_ID_TRIGGER
BEFORE INSERT ON STORES
FOR EACH ROW
BEGIN
	IF :new.STORE_ID IS NULL THEN 
		SELECT stores_store_id_seq.NEXTVAL 
		INTO :new.STORE_ID
		FROM dual;
	END IF;
END;