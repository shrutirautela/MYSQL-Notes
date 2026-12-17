-- if there is 3 tasks one developer can do 3 tasks or 2 developers can do same 3 tasks 



create database work;

use work;

create table employees (
     employee_id varchar(50) primary key,
     name varchar(50)
);


create table tasks (
    task_id varchar(50) primary key,
    description varchar(200)
);

create table task_assigns (
    employee_id varchar(50) null,
    task_id varchar(50) null,
    foreign key(employee_id) references employees(employee_id),
    foreign key(task_id) references tasks(task_id)
);

insert into employees values ("e1", "anil");
insert into employees values ("e2", "akshay");
insert into employees values ("e3", "karan");

insert into tasks values ("t1", "task 1");
insert into tasks values ("t2", "task 2");
insert into tasks values ("t3", "task 3");

insert into task_assigns values ("e1", "t1");
insert into task_assigns values ("e1", "t2");
insert into task_assigns values ("e2", "t1");
insert into task_assigns values ("e2", "t2");

select e.name, t.description
from task_assigns as ta
inner join employees as e
on ta.employee_id = e.employee_id
inner join tasks as t
on ta.task_id = t.task_id;