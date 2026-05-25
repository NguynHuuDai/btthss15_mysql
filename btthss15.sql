-- tao database

create database if not exists rikkeifood_db;
use rikkeifood_db;

drop table if exists orders;
drop table if exists foods;
drop table if exists restaurants;
drop table if exists users;

-- bang users

create table users (
    user_id int auto_increment,
    full_name varchar(100) not null,
    email varchar(100) not null,
    phone varchar(15) not null,
    wallet_balance decimal(10, 2) default 0.00,
    created_at timestamp default current_timestamp,

    constraint pk_users primary key (user_id),
    constraint uq_user_email unique (email),
    constraint chk_user_wallet check (wallet_balance >= 0)
);

-- bang restaurants

create table restaurants (
    restaurant_id int auto_increment,
    restaurant_name varchar(150) not null,
    address varchar(255) not null,
    rating decimal(2, 1) default 5.0,
    is_active tinyint(1) default 1,

    constraint pk_restaurants primary key (restaurant_id),
    constraint chk_restaurant_rating check (rating >= 0.0 and rating <= 5.0)
);

-- bang foods

create table foods (
    food_id int auto_increment,
    restaurant_id int not null,
    food_name varchar(150) not null,
    price decimal(10, 2) not null,
    stock_quantity int default 99,
    is_available tinyint(1) default 1,

    constraint pk_foods primary key (food_id),

    constraint fk_foods_restaurants foreign key (restaurant_id)
        references restaurants(restaurant_id)
        on delete cascade,

    constraint chk_food_price check (price > 0),

    constraint chk_food_stock check (stock_quantity >= 0)
);

-- bang orders

create table orders (
    order_id int auto_increment,
    user_id int not null,
    restaurant_id int not null,
    total_amount decimal(10, 2) not null,

    order_status enum(
        'PENDING',
        'PREPARING',
        'SHIPPING',
        'COMPLETED',
        'CANCELLED'
    ) default 'PENDING',

    order_date timestamp default current_timestamp,

    constraint pk_orders primary key (order_id),

    constraint fk_orders_users foreign key (user_id)
        references users(user_id),

    constraint fk_orders_restaurants foreign key (restaurant_id)
        references restaurants(restaurant_id)
        on delete restrict,

    constraint chk_order_amount check (total_amount >= 0)
);

-- index

create index idx_food_name
on foods(food_name);

create index idx_order_user
on orders(user_id);

-- seed data users

insert into users (full_name, email, phone, wallet_balance)
values
('Nguyen Van A', 'vana@gmail.com', '0912345678', 500000.00),
('Tran Thi B', 'thib@gmail.com', '0923456789', 120000.00),
('Le Van C', 'vanc@gmail.com', '0934567890', 0.00),
('Pham Minh D', 'minhd@gmail.com', '0945678901', 250000.00),
('Hoang Thi E', 'thie@gmail.com', '0956789012', 1050000.00),
('Vu Hoang F', 'hoangf@gmail.com', '0967890123', 50000.00),
('Do Thi G', 'thig@gmail.com', '0978901234', 320000.00),
('Bui Van H', 'vanh@gmail.com', '0989012345', 75000.00),
('Dang Thi I', 'thii@gmail.com', '0990123456', 0.00),
('Ngo Van K', 'vank@gmail.com', '0901234567', 1500000.00);

-- seed data restaurants

insert into restaurants (
    restaurant_name,
    address,
    rating,
    is_active
)
values
('Bun Cha Obama', '24 Le Van Huu, Hai Ba Trung, Ha Noi', 4.8, 1),
('Pho Thin Bo Ho', '61 Dinh Tien Hoang, Hoan Kiem, Ha Noi', 4.5, 1),
('Com Tam Cali', '123 Nguyen Hue, Quan 1, TP HCM', 4.2, 1),
('Pizza Hut Cau Giay', '222 Xuan Thuy, Cau Giay, Ha Noi', 4.0, 1),
('Ga Ran KFC Kim Ma', '102 Kim Ma, Ba Dinh, Ha Noi', 4.1, 1),
('Banh Mi Huynh Hoa', '26 Le Thi Rieng, Quan 1, TP HCM', 4.9, 1),
('Tra Sua DingTea', '88 Tran Dai Nghia, Hai Ba Trung, Ha Noi', 3.9, 1),
('Sushi Kei', 'Tang 3 Aeon Mall Long Bien, Ha Noi', 4.4, 1),
('Lau Phan', '7 Dao Duy Anh, Dong Da, Ha Noi', 4.3, 1),
('Com Nieu Sai Gon', '59 Ho Xuan Huong, Quan 3, TP HCM', 4.6, 1);

-- seed data foods

insert into foods (
    restaurant_id,
    food_name,
    price,
    stock_quantity,
    is_available
)
values
(1, 'Bun Cha Dac Biet', 60000.00, 50, 1),
(1, 'Nem Cua Be', 20000.00, 100, 1),
(2, 'Pho Bo Tai Lan', 55000.00, 30, 1),
(3, 'Com Tam Suon Bi Cha', 65000.00, 40, 1),
(4, 'Pizza Hai San Co Vua', 189000.00, 15, 1),
(5, 'Combo Ga Ran 2 Mieng', 89000.00, 60, 1),
(6, 'Banh Mi Thap Cam', 58000.00, 120, 1),
(7, 'Tra Sua Tran Chau O Long', 45000.00, 200, 1),
(9, 'Buffet Lau Bo 199k', 199000.00, 80, 1),
(10, 'Com Nieu Dap', 75000.00, 25, 1);

-- seed data orders

insert into orders (
    user_id,
    restaurant_id,
    total_amount,
    order_status
)
values
(1, 1, 140000.00, 'COMPLETED'),
(1, 4, 189000.00, 'SHIPPING'),
(2, 2, 55000.00, 'COMPLETED'),
(4, 3, 65000.00, 'PREPARING'),
(5, 6, 116000.00, 'COMPLETED'),
(5, 9, 398000.00, 'COMPLETED'),
(7, 7, 45000.00, 'PENDING'),
(8, 5, 89000.00, 'CANCELLED'),
(10, 10, 150000.00, 'COMPLETED'),
(10, 1, 60000.00, 'PENDING');

-- bai 1

select *
from foods
where is_available = 1;

-- bai 2

select *
from restaurants
where rating >= 4.5
order by rating desc;

-- bai 3

select *
from users
where wallet_balance > 200000;

-- bai 4

select *
from orders
where order_status = 'PENDING'
order by order_date desc
limit 5;

-- bai 5

select count(*) as total_active_restaurants
from restaurants
where is_active = 1;

-- bai 6

select
    r.restaurant_id,
    r.restaurant_name,
    sum(o.total_amount) as total_revenue
from restaurants r
join orders o
    on r.restaurant_id = o.restaurant_id
where o.order_status = 'COMPLETED'
group by r.restaurant_id, r.restaurant_name;

-- bai 7

select
    u.user_id,
    u.full_name,
    sum(o.total_amount) as total_spent
from users u
join orders o
    on u.user_id = o.user_id
group by u.user_id, u.full_name
order by total_spent desc
limit 3;

-- bai 8

select *
from foods
where price > (
    select avg(price)
    from foods
);

-- bai 9

select
    r.restaurant_id,
    r.restaurant_name
from restaurants r
left join orders o
    on r.restaurant_id = o.restaurant_id
where o.order_id is null;

-- procedure lay mon an

delimiter $$

create procedure sp_get_foods_by_restaurant(
    in p_restaurant_id int
)
begin

    select *
    from foods
    where restaurant_id = p_restaurant_id;

end $$

delimiter ;

-- procedure nap tien

delimiter $$

create procedure sp_deposit_wallet(
    in p_user_id int,
    inout p_amount decimal(10,2)
)
begin

    declare v_old_balance decimal(10,2);

    select wallet_balance
    into v_old_balance
    from users
    where user_id = p_user_id;

    update users
    set wallet_balance = wallet_balance + p_amount
    where user_id = p_user_id;

    set p_amount = v_old_balance + p_amount;

end $$

delimiter ;

-- trigger het hang

delimiter $$

create trigger tg_after_food_update
after update
on foods
for each row
begin

    if new.stock_quantity = 0 then

        update foods
        set is_available = 0
        where food_id = new.food_id;

    end if;

end $$

delimiter ;

-- trigger check vi

delimiter $$

create trigger tg_before_order_insert
before insert
on orders
for each row
begin

    declare v_wallet_balance decimal(10,2);

    select wallet_balance
    into v_wallet_balance
    from users
    where user_id = new.user_id;

    if v_wallet_balance < new.total_amount then

        signal sqlstate '45000'
        set message_text = 'so du vi khong du';

    end if;

end $$

delimiter ;

-- transaction thanh toan

delimiter $$

create procedure sp_process_payment(
    in p_order_id int
)
begin

    declare v_user_id int;
    declare v_total_amount decimal(10,2);

    declare exit handler for sqlexception
    begin
        rollback;
    end;

    start transaction;

    select
        user_id,
        total_amount
    into
        v_user_id,
        v_total_amount
    from orders
    where order_id = p_order_id;

    update users
    set wallet_balance = wallet_balance - v_total_amount
    where user_id = v_user_id;

    update orders
    set order_status = 'COMPLETED'
    where order_id = p_order_id;

    commit;

end $$

delimiter ;

-- transaction huy don

delimiter $$

create procedure sp_cancel_order(
    in p_order_id int
)
begin

    declare v_user_id int;
    declare v_total_amount decimal(10,2);

    declare exit handler for sqlexception
    begin
        rollback;
    end;

    start transaction;

    select
        user_id,
        total_amount
    into
        v_user_id,
        v_total_amount
    from orders
    where order_id = p_order_id;

    update users
    set wallet_balance = wallet_balance + v_total_amount
    where user_id = v_user_id;

    signal sqlstate '45000'
    set message_text = 'gia lap loi rollback';

    update orders
    set order_status = 'CANCELLED'
    where order_id = p_order_id;

    commit;

end $$

delimiter ;

-- procedure dat hang

delimiter $$

create procedure sp_create_order(
    in p_user_id int,
    in p_restaurant_id int,
    in p_food_id int,
    in p_quantity int
)
begin

    declare v_price decimal(10,2);
    declare v_stock int;
    declare v_total_amount decimal(10,2);

    declare exit handler for sqlexception
    begin
        rollback;

        select 'dat hang that bai'
        as message;
    end;

    start transaction;

    select
        price,
        stock_quantity
    into
        v_price,
        v_stock
    from foods
    where food_id = p_food_id;

    if v_stock < p_quantity then

        signal sqlstate '45000'
        set message_text = 'mon an da het hang';

    end if;

    set v_total_amount = v_price * p_quantity;

    update foods
    set stock_quantity = stock_quantity - p_quantity
    where food_id = p_food_id;

    insert into orders(
        user_id,
        restaurant_id,
        total_amount,
        order_status
    )
    values(
        p_user_id,
        p_restaurant_id,
        v_total_amount,
        'PENDING'
    );

    commit;

    select 'dat hang thanh cong'
    as message;

end $$

delimiter ;

-- test

call sp_get_foods_by_restaurant(1);

set @new_balance = 100000;
call sp_deposit_wallet(1, @new_balance);
select @new_balance;

update foods
set stock_quantity = 0
where food_id = 1;

call sp_process_payment(1);

call sp_cancel_order(2);

call sp_create_order(1, 1, 1, 2);