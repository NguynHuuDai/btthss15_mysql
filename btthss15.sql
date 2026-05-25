-- phan ddl va seed data

CREATE DATABASE IF NOT EXISTS rikkeifood_db;
USE rikkeifood_db;

DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS foods;
DROP TABLE IF EXISTS restaurants;
DROP TABLE IF EXISTS users;

CREATE TABLE users (
    user_id INT AUTO_INCREMENT,
    full_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL,
    phone VARCHAR(15) NOT NULL,
    wallet_balance DECIMAL(10, 2) DEFAULT 0.00,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT pk_users PRIMARY KEY (user_id),
    CONSTRAINT uq_user_email UNIQUE (email),
    CONSTRAINT chk_user_wallet CHECK (wallet_balance >= 0)
);

CREATE TABLE restaurants (
    restaurant_id INT AUTO_INCREMENT,
    restaurant_name VARCHAR(150) NOT NULL,
    address VARCHAR(255) NOT NULL,
    rating DECIMAL(2, 1) DEFAULT 5.0,
    is_active TINYINT(1) DEFAULT 1,

    CONSTRAINT pk_restaurants PRIMARY KEY (restaurant_id),
    CONSTRAINT chk_restaurant_rating CHECK (rating >= 0.0 AND rating <= 5.0)
);

CREATE TABLE foods (
    food_id INT AUTO_INCREMENT,
    restaurant_id INT NOT NULL,
    food_name VARCHAR(150) NOT NULL,
    price DECIMAL(10, 2) NOT NULL,
    stock_quantity INT DEFAULT 99,
    is_available TINYINT(1) DEFAULT 1,

    CONSTRAINT pk_foods PRIMARY KEY (food_id),

    CONSTRAINT fk_foods_restaurants FOREIGN KEY (restaurant_id)
        REFERENCES restaurants(restaurant_id)
        ON DELETE CASCADE,

    CONSTRAINT chk_food_price CHECK (price > 0),

    CONSTRAINT chk_food_stock CHECK (stock_quantity >= 0)
);

CREATE TABLE orders (
    order_id INT AUTO_INCREMENT,
    user_id INT NOT NULL,
    restaurant_id INT NOT NULL,
    total_amount DECIMAL(10, 2) NOT NULL,

    order_status ENUM(
        'PENDING',
        'PREPARING',
        'SHIPPING',
        'COMPLETED',
        'CANCELLED'
    ) DEFAULT 'PENDING',

    order_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT pk_orders PRIMARY KEY (order_id),

    CONSTRAINT fk_orders_users FOREIGN KEY (user_id)
        REFERENCES users(user_id),

    CONSTRAINT fk_orders_restaurants FOREIGN KEY (restaurant_id)
        REFERENCES restaurants(restaurant_id)
        ON DELETE RESTRICT,

    CONSTRAINT chk_order_amount CHECK (total_amount >= 0)
);

CREATE INDEX idx_food_name
ON foods(food_name);

CREATE INDEX idx_order_user
ON orders(user_id);

INSERT INTO users (full_name, email, phone, wallet_balance) VALUES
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

INSERT INTO restaurants (restaurant_name, address, rating, is_active) VALUES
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

INSERT INTO foods (restaurant_id, food_name, price, stock_quantity, is_available) VALUES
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

INSERT INTO orders (user_id, restaurant_id, total_amount, order_status) VALUES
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

-- bai tap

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

-- bai 10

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

-- bai 11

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

-- bai 12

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

-- bai 13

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

-- bai 14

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

-- bai 15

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

-- bai 16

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
