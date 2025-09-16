SQL> CREATE TABLE Product(
  2    product_id number(3) PRIMARY KEY,
  3    product_name varchar(15) UNIQUE NOT NULL,
  4    saler_name varchar(15) NOT NULL,
  5    unit_price number(6,2) CHECK(unit_price>0)
  6  );

Table created.

SQL> desc product;
 Name                                      Null?    Type
 ----------------------------------------- -------- ----------------------------
 PRODUCT_ID                                NOT NULL NUMBER(3)
 PRODUCT_NAME                              NOT NULL VARCHAR2(15)
 SALER_NAME                                NOT NULL VARCHAR2(15)
 UNIT_PRICE                                         NUMBER(6,2)

SQL> 
SQL> 
SQL> CREATE TABLE Sales (
  2   customer_id NUMBER(3) PRIMARY KEY,
  3   custumer_name varchar(15) NOT NULL,
  4   product_id number(3) NOT NULL,
  5   sale_date DATE NOT NULL,
  6   quantity number(10) CHECK(quantity>0),
  7   total_price number(6,2) CHECK(total_price>0),
  8   email varchar(15) UNIQUE NOT NULL,
  9   phono number(10) CHECK(length(phono)=10),
 10   constraint pro_id foreign key(product_id) references Product(product_id)
 11  );

Table created.

SQL> desc sales;
 Name                                      Null?    Type
 ----------------------------------------- -------- ----------------------------
 CUSTOMER_ID                               NOT NULL NUMBER(3)
 CUSTUMER_NAME                             NOT NULL VARCHAR2(15)
 PRODUCT_ID                                NOT NULL NUMBER(3)
 SALE_DATE                                 NOT NULL DATE
 QUANTITY                                           NUMBER(10)
 TOTAL_PRICE                                        NUMBER(6,2)
 EMAIL                                     NOT NULL VARCHAR2(15)
 PHONO                                              NUMBER(10)

SQL> 







//INSERTING A DATA INTO PRODUCT TABLE

SQL> insert into Product
  2  values(&product_id, &product_name, &saler_name, &unit_price);
Enter value for product_id: 301
Enter value for product_name: 'mouse'
Enter value for saler_name: 'patlu'
Enter value for unit_price: 700
old   2: values(&product_id, &product_name, &saler_name, &unit_price)
new   2: values(301, 'mouse', 'patlu', 700)

1 row created.


SQL> /
Enter value for product_id: 302
Enter value for product_name: 'keyboard'
Enter value for saler_name: 'motu'
Enter value for unit_price: 800
old   2: values(&product_id, &product_name, &saler_name, &unit_price)
new   2: values(302, 'keyboard', 'motu', 800)

1 row created.

SQL> /
Enter value for product_id: 303
Enter value for product_name: 'monitor'
Enter value for saler_name: 'zandu'
Enter value for unit_price: 8000
old   2: values(&product_id, &product_name, &saler_name, &unit_price)
new   2: values(303, 'monitor', 'zandu', 8000)

1 row created.

SQL> /
Enter value for product_id: 304
Enter value for product_name: 'webcam'
Enter value for saler_name: 'bindu'
Enter value for unit_price: 6000
old   2: values(&product_id, &product_name, &saler_name, &unit_price)
new   2: values(304, 'webcam', 'bindu', 6000)

1 row created.

SQL> commit;

Commit complete.

SQL> 







//INSERTING DATA INTO SALES TABLE

SQL> INSERT into sales
  2  values(&customer_id, &customer_name, &product_id, &sale_date, &quantity, &total_price, &email, 
     &phono);
Enter value for customer_id: 1
Enter value for customer_name: 'Alice'
Enter value for product_id: 301
Enter value for sale_date: '1-sep-25'
Enter value for quantity: 2
Enter value for total_price: 1400
Enter value for email: 'alice@123'
Enter value for phono: 1234567899
old   2: values(&customer_id, &customer_name, &product_id, &sale_date, &quantity, &total_price, &ema
new   2: values(1, 'Alice', 301, '1-sep-25', 2, 1400, 'alice@123',      1234567899)

1 row created.


SQL> /
Enter value for customer_id: 2
Enter value for customer_name: 'Bob'
Enter value for product_id: 301
Enter value for sale_date: '3-sep-25'
Enter value for quantity: 3
Enter value for total_price: 2100
Enter value for email: 'bob@234'
old   2: values(&customer_id, &customer_name, &product_id, &sale_date, &quantity, &total_price, &ema
new   2: values(2, 'Bob', 301, '3-sep-25', 3, 2100, 'bob@234',
Enter value for phono: 1325647891
old   3: &phono)
new   3: 1325647891)

1 row created.

SQL> /
Enter value for customer_id: 3
Enter value for customer_name: 'Diana'
Enter value for product_id: 303
Enter value for sale_date: '1-sep-25'
Enter value for quantity: 1
Enter value for total_price: 8000
Enter value for email: 'dia@1234'
old   2: values(&customer_id, &customer_name, &product_id, &sale_date, &quantity, &total_price, &ema
new   2: values(3, 'Diana', 303, '1-sep-25', 1, 8000, 'dia@1234',
Enter value for phono: 2584967131
old   3: &phono)
new   3: 2584967131)

1 row created.


SQL> /
Enter value for customer_id: 4
Enter value for customer_name: 'smith'
Enter value for product_id: 304
Enter value for sale_date: '12-sep-25'
Enter value for quantity: 1
Enter value for total_price: 6000
Enter value for email: 'smi@123'
old   2: values(&customer_id, &customer_name, &product_id, &sale_date, &quantity, &total_price, &ema
new   2: values(4, 'smith', 304, '12-sep-25', 1, 6000, 'smi@123',
Enter value for phono: 1254789632
old   3: &phono)
new   3: 1254789632)

1 row created.

SQL> /
Enter value for customer_id: 5
Enter value for customer_name: 'Ethan'
Enter value for product_id: 302
Enter value for sale_date: '9-sep-25'
Enter value for quantity: 2
Enter value for total_price: 1600
Enter value for email: 'ethan@12'
old   2: values(&customer_id, &customer_name, &product_id, &sale_date, &quantity, &total_price, &ema
new   2: values(5, 'Ethan', 302, '9-sep-25', 2, 1600, 'ethan@12',
Enter value for phono: 3654278919
old   3: &phono)
new   3: 3654278919)

1 row created.


SQL> /
Enter value for customer_id: 6
Enter value for customer_name: 'hunt'
Enter value for product_id: 302
Enter value for sale_date: '7-sep-25'
Enter value for quantity: 2
Enter value for total_price: 1600
Enter value for email: 'hunt@21'
old   2: values(&customer_id, &customer_name, &product_id, &sale_date, &quantity, &total_price, &ema
new   2: values(6, 'hunt', 302, '7-sep-25', 2, 1600, 'hunt@21',
Enter value for phono: 5428764583
old   3: &phono)
new   3: 5428764583)

1 row created.

SQL> commit;

Commit complete.

SQL> 





//Query to calculate daily sales totals

SQL> select sum(total_price), sale_date
  2  from sales
  3  group by sale_date;



//Query to calculate the average transaction value

SQL> select avg(total_price) avg_transaction
  2  from sales;



// Query to find the top 3 products by total sales

SQL> SELECT
  2      product_name,
  3      total_sales
  4  FROM
  5      (SELECT
  6          product_name,
  7          SUM(total_price) AS total_sales,
  8          ROW_NUMBER() OVER (ORDER BY SUM(total_price) DESC) AS rn
  9      FROM
 10          sales 
 11      JOIN
 12          product ON product.product_id = sales.product_id
 13      GROUP BY
 14          product_name
 15      )
 16  WHERE
 17      rn <=3;

