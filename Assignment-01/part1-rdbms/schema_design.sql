CREATE TABLE customer_tbl(
	customer_id varchar(255) PRIMARY KEY,
    customer_name varchar(255) NOT NULL,
    customer_email varchar(255) NOT NULL,
    customer_city varchar(255) NOT NULL
);

insert into customer_tbl 
value('C008','Kavya Rao','kavya@gmail.com','Hyderabad');
insert into customer_tbl 
value('C001','Rohan Mehta','rohan@gmail.com','Mumbai');
insert into customer_tbl 
value('C006','Neha Gupta','neha@gmail.com','Delhi');
insert into customer_tbl 
value('C004','Sneha Iyer','sneha@gmail.com','Chennai');
insert into customer_tbl 
value('C003','Amit Verma','amit@gmail.com','Bangalore');
insert into customer_tbl 
value('C005','Vikram Singh','vikram@gmail.com','Mumbai');
insert into customer_tbl 
value('C007','Arjun Nair','arjun@gmail.com','Bangalore');



CREATE TABLE product_tbl(
	product_id varchar(255) PRIMARY KEY,
   product_name varchar(255) NOT NULL,
    category varchar(255) NOT NULL,
    unit_price INT NOT NULL
);

insert into product_tbl 
values('P004','Notebook','Stationery',120),
('P007','Pen Set','Stationery',250),
('P005','Headphones','Electronics',3200),
('P008','Webcam','Electronics',2100),
('P006','Standing Desk','Furniture',22000),
('P002','Mouse','Electronics',800),
('P001','Laptop','Electronics',55000);

CREATE TABLE sales_tbl(
	sales_rep_id varchar(255) not null,
    sales_rep_name varchar(255) NOT NULL,
    sales_rep_email varchar(255) NOT NULL,
    office_address varchar(500) NOT NULL
);

insert into sales_tbl 
value('SR02','Anita Desai','anita@corp.com','Delhi Office, Connaught Place, New Delhi - 110001');
insert into sales_tbl 
value('SR01','Deepak Joshi','deepak@corp.com	Mumbai HQ','Nariman Point, Mumbai - 400021');
insert into sales_tbl 
value('SR03','Ravi Kumar','ravi@corp.com','South Zone, MG Road, Bangalore - 560001');			
insert into sales_tbl 
value('SR01','Deepak Joshi','deepak@corp.com','Mumbai HQ, Nariman Point, Mumbai - 400021');		
insert into sales_tbl 
value('SR01','Deepak Joshi','deepak@corp.com','Mumbai HQ, Nariman Point, Mumbai - 400021');		
insert into sales_tbl 
value('SR03','Ravi Kumar','ravi@corp.com','South Zone, MG Road, Bangalore - 560001');
insert into sales_tbl 
value('SR02','Anita Desai','anita@corp.com','Delhi Office, Connaught Place, New Delhi - 110001'
);
CREATE TABLE orders_tbl(
	order_id varchar(255) PRIMARY KEY,
    order_date date NOT NULL,
    quantity INT NOT NULL,
    customer_id varchar(255),
    product_id varchar(255),
    sales_rep_id varchar(255),
    FOREIGN KEY(customer_id) references customer_tbl(customer_id),
    FOREIGN KEY(product_id) references product_tbl(product_id)
);

insert into orders_tbl 
values('ORD1027','2023-11-02',4,'C001','P001','SR02'),
('ORD1114','2023-08-06',2,'C003','P002','SR01'),
('ORD1153','2023-02-14',3,'C004','P004','SR03'),
('ORD1002','2023-01-17',1,'C005','P005','SR01'),
('ORD1118','2023-11-10','5','C006','P006','SR01'),
('ORD1132','2023-03-07',5,'C007','P007','SR03'),
('ORD1037','2023-03-06',2,'C008','P008','SR02');