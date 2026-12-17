-- id's will assigned unique.
--child table or order table has primary key that only one time entry is valid with one id 


-- CREATE DATABASE

create database zomato;
use zomato;

-- CREATE TABLE 1

create table users (
     user_id varchar(50) primary key,
     name varchar(50)
     phoneno varchar(10)
);

-- CREATE TABLE 2

create table orders (
     order_id varchar(50) primary key,
     restaurant_name varchar(50),
     dish_title varchar(50),
     quantity int,
     user_id varchar(50) unique,  --- here it defines the unique validate
     foreign key(user_id) references users(user_id)
);


-- INSERT VALUES INSIDE TABLE 1

insert into users values ("u1", "raj", "12345");
insert into users values ("u2", "Shobha", "12345");

select * from users;

-- INSERT VALUES INSIDE TABLE 2

insert into orders values ("o1", "Santoman dhaba", "samosa", 3, "u1");
insert into orders values ("o2", "Shyam dhaba", "jalebi", 1, "u1");

select * from orders;


-- our table will show only first which is santoman dhaba because we have given unique user_id so same id's will reject 