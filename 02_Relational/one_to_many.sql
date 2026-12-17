-- if a user is using instagram he can post multiple images videos as user entry is one but they can post multiple things 
-- • One (1): One user exists in the users table (identified by their unique Primary Key id).
-- Many (N): That same user can create multiple rows in the posts table (images, videos, etc.).


-- 1 to M users to posts
-- M to 1 posts to users

create database instagram;

use instagram;

create table users (
    user_id varchar(50) primary key,
    name varchar(100),
    bio varchar(200)
);


create table posts (
    post_id varchar(50) primary key,
    image varchar(100),
    caption varchar(1000),
    user_id varchar(50),
    foreign key (user_id) references users (user_id)
);


insert into users values ("u1", "shivam", "tech");
insert into users values ("u2", "priya", "tech");

select * from users;

insert into posts values ("p1", "img 1", "caption 1", "u1");
insert into posts values ("p2", "img 2", "caption 2", "u1");

select * from posts;

