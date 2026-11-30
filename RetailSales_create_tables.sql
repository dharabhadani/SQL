--E-commerce Sales Analytics
--Database Design
CREATE DATABASE RetailSales;

SELECT name
FROM   sys.databases;

USE RetailSales;

CREATE TABLE customers (
    customer_id INT           PRIMARY KEY,
    first_name  VARCHAR (100) NOT NULL,
    last_name   VARCHAR (100) NOT NULL,
    email       VARCHAR (150) UNIQUE NOT NULL,
    city        VARCHAR (100) NOT NULL,
    country     VARCHAR (100) NOT NULL,
    signup_date DATE          NOT NULL
);

CREATE TABLE categories (
    category_id   INT           PRIMARY KEY,
    category_name VARCHAR (100) NOT NULL,
    parent_id     INT           FOREIGN KEY REFERENCES categories (category_id) --supports sub categories
);

CREATE TABLE products (
    product_id     INT             PRIMARY KEY,
    product_name   VARCHAR (255)   NOT NULL,
    category_id    INT             NOT NULL FOREIGN KEY REFERENCES categories (category_id),
    unit_price     NUMERIC (10, 2) NOT NULL CHECK (unit_price >= 0),
    stoke_quantity INT             DEFAULT 0 NOT NULL
);

CREATE TABLE orders (
    order_id         INT           PRIMARY KEY,
    customer_id      INT           NOT NULL FOREIGN KEY REFERENCES customers (customer_id),
    order_date       TIMESTAMP     NOT NULL,
    status           VARCHAR (30)  NOT NULL CHECK (status IN ('pending', 'processing', 'shipped', 'delivered', 'cancelled')),
    payment_method   VARCHAR (255),
    shipping_country VARCHAR (60) 
);

ALTER TABLE orders DROP COLUMN order_date;

ALTER TABLE orders
    ADD order_date DATETIME2 NOT NULL;

CREATE TABLE order_items (
    order_item_id INT             PRIMARY KEY,
    order_id      INT             NOT NULL FOREIGN KEY REFERENCES orders (order_id),
    product_id    INT             NOT NULL FOREIGN KEY REFERENCES products (product_id),
    quantity      INT             NOT NULL CHECK (quantity > 0),
    unit_price    NUMERIC (10, 2) NOT NULL --snapshot price at time of purchase,
);

CREATE TABLE reviews (
    review_id   INT      PRIMARY KEY,
    product_id  INT      NOT NULL FOREIGN KEY REFERENCES products (product_id),
    customer_id INT      NOT NULL FOREIGN KEY REFERENCES customers (customer_id),
    rating      SMALLINT NOT NULL CHECK (rating BETWEEN 1 AND 5),
    review_date DATE     DEFAULT CURRENT_DATE NOT NULL,
    comment     TEXT    
);

SELECT *
FROM   SYS.TABLES;

SELECT *
FROM   customers;

SELECT *
FROM   products;

SELECT *
FROM   orders;

SELECT *
FROM   order_items;

SELECT *
FROM   categories;

SELECT *
FROM   reviews;

DROP TABLE customers;

DROP TABLE products;

DROP TABLE categories;

DROP TABLE IF EXISTS orders;

DROP TABLE order_items;

DROP TABLE reviews;