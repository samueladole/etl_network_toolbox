-- PostgreSQL script to create destination tables
create table users(username varchar(50), userid int, homedirectory varchar(100));

create table access_log(timestamp TIMESTAMP, latitude float, longitude float, vistorid char(37));