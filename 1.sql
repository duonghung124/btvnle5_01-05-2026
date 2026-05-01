create database cinemagic;
use cinemagic;

create table movies (
    id int primary key auto_increment,
    title varchar(255) not null,
    duration_minutes int not null check (duration_minutes > 0),
    age_restriction int default 0,
    check (age_restriction in (0, 13, 16, 18))
);

create table rooms (
    id int primary key auto_increment,
    name varchar(100) not null,
    max_seats int not null check (max_seats > 0),
    status varchar(20) default 'active',
    check (status in ('active', 'maintenance'))
);

create table showtimes (
    id int primary key auto_increment,
    movie_id int,
    room_id int,
    show_time datetime not null,
    ticket_price decimal(10,2) not null check (ticket_price >= 0),
    foreign key (movie_id) references movies(id),
    foreign key (room_id) references rooms(id)
);

create table bookings (
    id int primary key auto_increment,
    showtime_id int,
    customer_name varchar(255) not null,
    phone varchar(20) not null,
    booking_date datetime default current_timestamp,
    foreign key (showtime_id) references showtimes(id)
);

insert into movies (title, duration_minutes, age_restriction)
values
('avengers', 150, 13),
('conan', 120, 13),
('phi phong', 110, 18),
('fast x', 140, 16);

insert into rooms (name, max_seats, status)
values
('phong 1', 100, 'active'),
('phong 2', 80, 'maintenance'),
('phong 3', 120, 'active');

insert into showtimes (movie_id, room_id, show_time, ticket_price)
values
(1, 1, '2026-05-01 09:00:00', 100000),
(2, 1, '2026-05-01 13:00:00', 100000),
(3, 3, '2026-05-01 15:00:00', 120000),
(4, 3, '2026-05-01 18:00:00', 120000),
(1, 3, '2026-05-01 21:00:00', 150000);

insert into bookings (showtime_id, customer_name, phone)
values
(1, 'nguyen van a', '0900000001'),
(1, 'tran thi b', '0900000002'),
(2, 'le van c', '0900000003'),
(2, 'pham thi d', '0900000004'),
(3, 'hoang van e', '0900000005'),
(3, 'vo thi f', '0900000006'),
(4, 'dang van g', '0900000007'),
(4, 'bui thi h', '0900000008'),
(5, 'do van i', '0900000009'),
(5, 'ngo thi k', '0900000010');