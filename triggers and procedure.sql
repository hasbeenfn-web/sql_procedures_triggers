create database procedures

use procedures;
create table employees (
id int auto_increment primary key,
emp_name varchar(100),
salary int
);

delimiter $$
create procedure add_emp()
begin
insert into employees values (1,'farhan',2000);
end
$$
delimiter ;

call add_emp();

drop procedure if exists update_emp_salary;

delimiter $$
create procedure update_emp_salary()
begin
    update employees set salary = 3000 where id = 1;
end $$
delimiter ;

call update_emp_salary();

create table orders (
    product_id int,
    quantity int
);

create table products (
    id int,
    stock int
);

delimiter $$
create trigger stock_update
after insert on orders
for each row
begin
    update products
    set stock = stock - new.quantity
    where id = new.product_id;
end $$
delimiter ;

create table users (
    id int,
    role varchar(20)
);

delimiter $$
create trigger no_delete_admin
before delete on users
for each row
begin
    if old.role = 'admin' then
        signal sqlstate '45000'
        set message_text = 'cannot delete admin';
    end if;
end $$
delimiter ;

delimiter $$
create procedure show_emp()
begin
select * from employees;
end
$$
delimiter ;

call show_emp();

drop procedure show_emp;
drop trigger stock_update;


