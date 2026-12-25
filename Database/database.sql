create database db;
use db;
create table users(user_id int primary key, fullName varchar(100), email varchar(70) unique, password_hash varchar(255),
                   phone varchar(25), role varchar(20), created_at datetime);
create table tour_packages(package_id int primary key, title varchar(255), description text, destination varchar(150),
                         price decimal(10,2), duration_days smallint, start_date datetime, end_date datetime,
                         partner_id int);
create table bookings(booking_id int primary key, user_id int, package_id int, booking_date datetime, number_of_people smallint,
                     total_price decimal(10,2), status varchar(20) default 'pending');
create table reviews(review_id int primary key, user_id int, package_id int, rating tinyint, comment text,
                    created_at datetime);
create table media(media_id int primary key, package_id int, file_url varchar(500), file_type varchar(10));
create table partners(partner_id int primary key, company_name varchar(150), contact_email varchar(150),
                     commission_rate decimal(5,2));
alter table tour_packages add constraint fk_package_partners foreign key(partner_id) references partners(partner_id);
alter table bookings add constraint fk_bookings_users foreign key(user_id) references users(user_id);
alter table bookings add constraint fk_bookings_packages foreign key(package_id) references tour_packages(package_id);
alter table reviews add constraint fk_reviews_users foreign key(user_id) references users(user_id);
alter table reviews add constraint fk_reviews_packages foreign key(package_id) references tour_packages(package_id);
alter table media add constraint fk_media_packages foreign key(package_id) references tour_packages(package_id);