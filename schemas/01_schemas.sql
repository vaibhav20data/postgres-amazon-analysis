CREATE TABLE categories(
	category_id INT PRIMARY KEY,
	category_name VARCHAR (50)
);

CREATE TABLE customers(
	Customer_id INT PRIMARY KEY,
	first_name VARCHAR (50),	
	last_name VARCHAR (50),
	state VARCHAR (50)
	);

CREATE TABLE sellers(
	seller_id INT PRIMARY KEY,
	seller_name VARCHAR (50),
	origin VARCHAR (50)
);

CREATE TABLE products(
	product_id INT PRIMARY KEY,
	product_name VARCHAR (150),
	price NUMERIC(12,2),
	cogs NUMERIC(12,2),
	category_id INT REFERENCES categories (category_id)
);


CREATE TABLE inventory(
	inventory_id INT PRIMARY KEY,
	product_id INT REFERENCES products (product_id),
	stock INT,
	warehouse_id INT,
	last_stock_date DATE
);


CREATE TABLE orders(
	order_id INT PRIMARY KEY,
	order_date DATE,
	customer_id INT REFERENCES customers(customer_id),
	seller_id INT REFERENCES sellers(seller_id),
	order_status VARCHAR(50)
);


CREATE TABLE order_items(
	order_item_id INT PRIMARY KEY,
	order_id INT REFERENCES orders(order_id),
	product_id INT REFERENCES products(product_id),
	quantity NUMERIC(12,2),
	price_per_unit NUMERIC(12,2)
);

CREATE TABLE payments(
	payment_id INT PRIMARY KEY,
	order_id INT REFERENCES orders(order_id),
	payment_date DATE,
	payment_status VARCHAR(50)
);


CREATE TABLE shipping(
	shipping_id INT PRIMARY KEY,
	order_id INT REFERENCES orders(order_id),
	shipping_date DATE,
	return_date DATE,
	shipping_providers VARCHAR(50),
	delivery_status VARCHAR(50)
);
