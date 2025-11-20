create database test_exame;
use test_exame;
create table flight(
	flight_id varchar(10) primary key,
	airline_name varchar(100),
	depature_airport varchar(100),
	arrival_airport varchar(100),
	departure_time date,
	arrival_time date,
	ticket_price float 
	);

create table passenger(
	passenger_id varchar(10) primary key,
	passenger_full_name varchar(150) not null,
	passenger_email varchar(255) unique not null,
	passenger_phone varchar(15) unique not null,
	passenger_bod date
	);

create table booking(
	booking_id int primary key auto_increment ,
	passenger_id varchar(10),
	flight_id varchar (10),
	foreign key(passenger_id) references passenger(passenger_id),
	foreign key(flight_id) references flight(flight_id),
	booking_date date,
	booking_status ENUM('Confirmed', 'Cancelled', 'Pending')
	);
CREATE TABLE Payment (
	payment_id INT AUTO_INCREMENT PRIMARY KEY,
	booking_id INT NOT NULL,
	payment_method ENUM('Credit Card','Bank Transfer','Cash'),
	payment_amount float,
	payment_date DATE,
	payment_status ENUM('Success','Failed','Pending'),
	FOREIGN KEY (booking_id) REFERENCES Booking(booking_id)
	);
alter table passenger
add passenger_gender enum('nam','nữ','khác');
alter table booking
add ticket_quantity int not null default 1;
alter table payment 
modify column payment_amount decimal(10,2) check(payment_amount>0);
 insert into passenger
 values 
	('P0001', 'Nguyen Anh Tuan', 'tuan.nguyen@example.com', '0901234567', '1995-05-15', 'Nam'),
	('P0002', 'Tran Thi Mai', 'mai.tran@example.com', '0912345678', '1996-06-16', 'Nữ'),
	('P0003', 'Le Minh Tuan', 'tuan.le@example.com', '0923456789', '1997-07-17', 'Nam'),
	('P0004', 'Pham Hong Son', 'son.pham@example.com', '0934567890', '1998-08-18', 'Nam'),
	('P0005', 'Nguyen Thi Lan', 'lan.nguyen@example.com', '0945678901', '1999-09-19', 'Nữ'),
	('P0006', 'Vu Thi Bao', 'bao.vu@example.com', '0956789012', '2000-10-20', 'Nữ'),
	('P0007', 'Doan Minh Hoang', 'hoang.doan@example.com', '0967890123', '2001-11-21', 'Nam'),
	('P0008', 'Nguyen Thi Thanh', 'thanh.nguyen@example.com', '0978901234', '2002-12-22', 'Nữ'),
	('P0009', 'Trinh Bao Vy', 'vy.trinh@example.com', '0989012345', '2003-01-23', 'Nữ'),
	('P0010', 'Bui Hoang Nam', 'nam.bui@example.com', '0990123456', '2004-02-24', 'Nam');
INSERT INTO flight VALUES
	('F001', 'VietJet Air', 'Tan Son Nhat', 'Nha Trang', '2025-03-01 08:00:00', '2025-03-01 10:00:00', 150.5),
	('F002', 'Vietnam Airlines', 'Noi Bai', 'Hanoi', '2025-03-01 09:00:00', '2025-03-01 11:30:00', 200.0),
	('F003', 'Bamboo Airways', 'Da Nang', 'Phu Quoc', '2025-03-01 10:00:00', '2025-03-01 12:00:00', 120.8),
	('F004', 'Vietravel Airlines', 'Can Tho', 'Ho Chi Minh', '2025-03-01 11:00:00', '2025-03-01 12:30:00', 180.0);
SET SQL_SAFE_UPDATES = 0;
     update payment
set payment_status = 'Success'
where payment_amount>0 and payment_method = 'Credit Card';
     update payment
set payment_status = 'Pending'
where payment_amount>0 and payment_method = 'Bank Transfer';
     update Payment
set payment_status = 'Pending'
where payment_date < CURRENT_DATE;
     delete from payment
where payment_status = 'Pending' and payment_method= 'Cash';

select passenger_id, passenger_full_name, passenger_email,passenger_bod, passenger_gender
from Passenger
order by passenger_full_name ASC
limit 5;

select flight_id, airline_name, depature_airport, arrival_airport, ticket_price
from Flight
order by ticket_price desc;

select p.passenger_id, p.passenger_full_name, b.flight_id, b.booking_status
from Booking b
join Passenger p ON b.passenger_id = p.passenger_id
where b.booking_status = 'Cancelled';

select b.booking_id, b.passenger_id, b.flight_id, b.ticket_quantity
from Booking b
where b.booking_status = 'Confirmed'
order by b.ticket_quantity desc;



