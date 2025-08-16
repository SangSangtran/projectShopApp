create database shopapp;
use shopapp;

create table roles(
	id int primary key,
	name varchar(20) not null
);

-- Khach hang khi muon mua hang => phai dang ky tai khoan => bang users
create table users (
    id int primary key auto_increment,
    fullname varchar(100) default '',
    phone_number varchar(10) not null,
    address varchar(200) default '',
    password varchar(100) not null default '', -- Mat khau da ma hoa
    created_at timestamp,
    updated_at timestamp, 
    is_active tinyint(1) default 1,
    date_of_birth date, 
    facebook_account_id int default 0,
    google_account_id int default 0,
    role_id int,
    foreign key (role_id) references roles (id)
);

create table tokens (
    id int primary key auto_increment,
    token varchar(255) unique not null,
    token_type varchar(50) not null,
    expiration_date datetime,
    revoked tinyint(1) not null,
    expired tinyint(1) not null,
    user_id int,
    foreign key (user_id) references users(id)
);

-- Ho tro dang nhap tu facebook va google
create table social_accounts (
    id int primary key auto_increment,
    provider varchar(20) not null comment 'ten nha social network',
    provider_id varchar(50) not null,
    email varchar(150) not null comment 'email tai khoan',
    name varchar(100) not null comment 'ten nguoi dung',
    user_id int,
    foreign key (user_id) references users(id)
);

-- Bang danh muc san pham (category)
create table categories (
	id int primary key auto_increment,
    name varchar(100) not null default '' comment 'ten danh muc, vd: do dien tu'
);

-- Bang chua san pham (product)
create table products (
    id int primary key auto_increment,
    name varchar(350) comment 'ten san pham',
    price float not null check(price >= 0),
    thumbnail varchar(300) default '',
    description longtext,
    created_at timestamp,
    updated_at timestamp,
    category_id int,
    foreign key (category_id) references categories(id)
);

-- Dat hang (orders)
create table orders(
	id int primary key auto_increment,
    user_id int,
    foreign key (user_id) references users(id),
    fullname varchar(100) default '',
    email varchar(100) default '',
    phone_number varchar(20) not null,
    address varchar(200) default '',
    note varchar(100) default '',
    order_date datetime default current_timestamp,
    status enum('pending', 'processing', 'shipped', 'delivered', 'cancelled')
	comment 'trang thai don hang',
    total_money float check(total_money >= 0),
    shipping_method varchar(100),
    shipping_address varchar(200),
    shipping_date date,
    tracking_number varchar(100),
    payment_method varchar(100),
    active tinyint(1) 
);

create table order_details(
	id int primary key auto_increment,
    order_id int,
    foreign key (order_id) references orders (id),
    product_id int,
    foreign key (product_id) references products (id),
    price float check(price >= 0),
    number_of_products int check(number_of_products > 0),
    total_money float check(total_money >= 0),
    color varchar(20) default ''
);