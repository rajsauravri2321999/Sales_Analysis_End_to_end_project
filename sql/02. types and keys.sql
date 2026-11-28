-- 02. Types and keys
-- 02.01 Data types checks and fix

-- 02.01.03 FIX THE DATA TYPES --

ALTER TABLE customers
	MODIFY customer_id INT NOT NULL,
    MODIFY customer_name VARCHAR(100),
    MODIFY segment VARCHAR(50),
    MODIFY city VARCHAR(50),
    MODIFY region VARCHAR(50),
    MODIFY signup_date date;
    
ALTER TABLE order_items
	MODIFY order_item_id INT NOT NULL,
    MODIFY order_id INT NOT NULL,
    MODIFY product_id INT NOT NULL,
    MODIFY quantity INT,
    MODIFY discount_pct DECIMAL(5,2);
    
ALTER TABLE orders
	MODIFY order_id INT NOT NULL,
    MODIFY customer_id INT NOT NULL,
    MODIFY order_date DATE,
    MODIFY ship_mode VARCHAR(50),
    MODIFY payment_method VARCHAR(50),
    MODIFY order_status VARCHAR(50);

ALTER TABLE products
	MODIFY product_id INT NOT NULL,
    MODIFY product_name VARCHAR(100),
    MODIFY category VARCHAR(50),
    MODIFY unit_price DECIMAL(10,2),
    MODIFY unit_cost DECIMAL(10,2);
    
-- 02.02 Primary and Foreign Keys
-- 02.02.01 ADD PRIMARY KEYS TO TABLES ---

ALTER TABLE customers ADD PRIMARY KEY (customer_id);
ALTER TABLE products ADD PRIMARY KEY (product_id);
ALTER TABLE orders ADD PRIMARY KEY (order_id);
ALTER TABLE order_items ADD PRIMARY KEY (order_item_id);

-- 02.02.02 ADD FOREIGN KEYS TO TABLES ---

ALTER TABLE orders
	ADD constraint fk_orders_customers
    foreign key (customer_id) references customers(customer_id);
    
ALTER TABLE order_items
	Add constraint fk_items_orders
    foreign key (order_id) references orders(order_id);
    
Alter table order_items
	add constraint fk_items_products
    foreign key (product_id) references products(product_id);
    
