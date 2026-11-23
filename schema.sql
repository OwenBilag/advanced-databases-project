-- Add your database schema definitions (CREATE TABLE statements) here
-- Add any necessary indexes, constraints, or relationships between tables
-- Add your roles, an example user for each role, and their permissions
--
-- You are NOT required to add the schema for the tables provided to you in the
-- starting database.

CREATE TABLE users(
    id bigint unsigned primary key auto_increment not null,
    full_name varchar(255) not null,
    email varchar(255) not null unique,
    password varchar(100) not null,
    bio varchar(255) null,
    profile_picture varchar(500) default 'pictures/default.png',
    join_date datetime not null default CURRENT_TIMESTAMP,
    steam_wallet bigint unsigned not null default 0
)

CREATE TABLE library(
    user_id bigint unsigned not null,
    game_id bigint unsigned not null,
    paid_price decimal(6,2) unsigned not null default 0.00,
    purchase_time datetime not null,
    start_played datetime not null default current_timestamp,
    stop_played datetime not null default current_timestamp,

    primary key (user_id, game_id),
    foreign key (user_id) references users(id) ON DELETE CASCADE,
    foreign key (game_id) references game(id)
)
