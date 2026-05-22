create database warehouse_management_db;
use warehouse_management_db;

create table products(
	product_id int primary key auto_increment,
    product_name varchar(255) not null,
    sku_code varchar(20) not null unique,
    category varchar(100) not null,
    manufacture_date datetime default current_timestamp
);

create table employees(
	employee_id int primary key auto_increment,
    full_name varchar(255) not null,
    role varchar(50) not null,
    phone_number varchar(15) not null,
    performance_score int default 5.0
);

create table stock_orders(
	order_id varchar(50) primary key,
    product_id int,
    employee_id int, 
    order_time timestamp,
    quantity int check(quantity > 0),
    status varchar(50) default ('Pending, Completed, Cancelled'),
    foreign key(product_id) references products(product_id),
    foreign key(employee_id) references employees(employee_id)
);

create table order_details(
	detail_id varchar(20) primary key,
    order_id int,
    storage_zone varchar(50) not null,
    condition_check varchar(255) not null,
    handling_method text,
    detail_date datetime default current_timestamp,
    foreign key(order_id) references stock_orders(order_id)
);

create table transaction_logs(
	log_id int primary key auto_increment,
    detail_id int,
    employee_id int,
    log_time timestamp not null,
    note text,
    foreign key (detail_id) references order_detail(detail_id),
	foreign key (employee_id) references employees(employee_id)
);

insert into products(product_name, sku_code, category, manufacture_date)
values 
	('Laptop Dell XPS', 'DELL01', 'Điện tử', '2023-12-03'),
    ('Bàn phím cơ', 'KEY02', 'Phụ kiện', '1996-11-25'),
    ('Chuột Logitech', 'LOG03', 'Phụ kiện', '2001-07-08'),
    ('Màn hình LG 27 inch', 'LG04', 'Điện tử', '1998-01-19'),
    ('Tai nghe Sony', 'SONY05', 'Âm thanh', '2000-09-30');
    
insert into employees(full_name, role, phone_number, performance_score)
values 
	('Nguyễn Văn Hải', 'Chủ kho', '0931112223', 4.8),
    ('Trần Thu Hà', 'Thủ kho', '0932223334', 5.0),
    ('Lê Quốc Tuấn', 'Tài xế', '0933334445', 4.6),
    ('Phạm Minh Châu', 'Kiểm kê', '0934445556', 4.9),
    ('Hoàng Gia Bảo', 'Thủ kho', '0935556667', 4.7);
    
insert into stock_orders(order_id, product_id, employee_id, order_time, quantity, status)
values 
	('7001', 1, 1, '2024-05-20 08:00', 200, 'Pending'),
    ('7002', 2, 2, '2024-05-20 09:30', 250, 'Completed'),
    ('7003', 3, 3, '2024-05-20 10:15', 300, 'Pending'),
    ('7004', 4, 5, '2024-05-21 07:00', 350, 'Completed'),
    ('7005', 5, 4, '2024-05-21 08:45', 220, 'Cancelled');
    
insert into order_details(detail_id, order_id, storage_zone, condition_check, handling_method, detail_date)
values 
	('8001', '7002', 'Khu A1', 'Bao bì nguyên vẹn', 'Nhập Kho', '2024-05-20 10:00'),
    ('8002', '7004', 'Khu B2', 'Thùng móp nhẹ', 'Kiểm tra kỹ + Nhập', '2024-05-21 08:00'),
    ('8003', '7001', 'Khu C1', 'Đang tháo dỡ', 'Phân Loại', '2024-05-20 09:00'),
    ('8004', '7003', 'Khu A2', 'Chờ xe nâng', 'Sắp xếp pallet', '2024-05-20 11:00'),
    ('8005', '7005', 'Khu D1', 'Sai mã hàng', 'Trả về NCC', '2024-05-20 09:00');
    
insert into transaction_logs(order_id, detail_id, log_time, note)
values 
	('8003', 1, 'Khu A1', '2024-05-20 09:05', 'Bắt đầu dỡ hàng'),
    ('8001', 2, 'Khu B2', '2024-05-20 10:05', 'Hoàn tất nhập kho'),
    ('8004', 3, 'Khu C1', '2024-05-20 11:10', 'Đang vận chuyển nội bộ'),
    ('8002', 5, 'Khu A2', '2024-05-21 08:10', 'Chờ phê duyệt ngoại lệ'),
    ('8005', 4, 'Khu D1', '2024-05-21 09:05', 'hủy do sai mã');
  
-- câu 2: update / delete 
update stock_orders
set quantity = quantity * 1.1
where status = 'completed' 
and (select * from products where year(manufacture_date < 2000));

delete from transaction_log
where log_time < '20-05-2024';

-- p3. câu 1 
select full_name, role, performance_score
from employees 
where performance_score > 4.7 and role = 'Thủ Kho';

-- câu 2
select product_name, sku_code
from products
where manufacture_date between (1998-01-01 and 2001-12-31)
and sku_code like '%L%';

-- câu 3
select order_id, order_time, quantity
from stock_orders
order by quantity desc
limit 2 offset 2;

-- P4 câu 1
select p.product_name, e.full_name, e.role, s.quantity, s.order_time
from stock_orders s
join products p
on  p.product_id = s.product_id
join employees e
on e.employee_id = s.employee_id;

-- Câu 3
select employee_id, full_name, performance_score, max(performance_score) 
from employees
group by performance_score;

-- P5 câu 1
create index idx_stock_orders 
on stock_orders (status, quantity);

-- câu 2
create view vw_emp_stock_orders as
select


