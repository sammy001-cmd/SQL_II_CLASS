CREATE database global_store;
USE global_store;

-- Table schema
create table superstore1 (
	row_id INT,
    order_id varchar(50),
    order_date varchar(30),
    ship_date varchar(30),
    ship_mode varchar(30),
    customer_id varchar(20),
    customer_name varchar(100),
    segment varchar(20),
    postal_code varchar(20),
    city varchar (50),
    state varchar(50),
    country varchar (50),
    region varchar(20),
    market varchar(20),
    product_id varchar(30),
    category varchar(30),
    sub_category varchar(30),
    product_name varchar(255),
    sales varchar(50) not null,
    order_priority varchar(50)
    
    );
    
    -- enable load data local infile
    SET global local_infile = 1;
    
    SHOW variables LIKE 'secure_file_priv';
    
    -- check if connection to local file is successfully on
    
    SHOW GLOBAL variables LIKE 'local_infinite';
    
    
SET sql_mode = '';
LOAD DATA infile "C://ProgramData//MySQL//MySQL Server 8.2//Uploads//global_superstore_2016.csv"
INTO TABLE superstore1
character SET latin1
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS
    (
    row_id,
    order_id,
    order_date ,
    ship_date,
    ship_mode ,
    customer_id ,
    customer_name,
    segment ,
    postal_code ,
    city ,
    state ,
    country ,
    region ,
    market ,
    product_id ,
    category ,
    sub_category,
    product_name ,
    sales,
    order_priority 
    );
    