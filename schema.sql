-- Add your database schema definitions (CREATE TABLE statements) here
-- Add any necessary indexes, constraints, or relationships between tables
-- Add your roles, an example user for each role, and their permissions
--
-- You are NOT required to add the schema for the tables provided to you in the
-- starting database.



CREATE TABLE users(
    id bigint unsigned auto_increment primary key not null,
    full_name varchar(255) not null,
    email varchar(255) not null unique,
    password varchar(100) not null,
    bio varchar(255) null,
    profile_picture varchar(500) default 'pictures/default.png',
    join_date datetime not null default CURRENT_TIMESTAMP,
    steam_wallet decimal(6,2) unsigned not null default 0
);

CREATE TABLE library(
    user_id bigint unsigned not null,
    game_id bigint unsigned not null,
    paid_price decimal(6,2) unsigned not null default 0.00,
    purchase_time datetime not null,
    start_played datetime not null default current_timestamp,
    stop_played datetime not null default current_timestamp,

    CONSTRAINT user_game unique (user_id, game_id),
    primary key (user_id, game_id),
    foreign key (user_id) references users(id) ON DELETE CASCADE,
    foreign key (game_id) references game(id)
);

CREATE TABLE wishlist (
    user_id bigint unsigned not null,
    game_id bigint unsigned not null,

    CONSTRAINT user_game unique (user_id, game_id),
    primary key (user_id, game_id),
    foreign key (user_id) references users(id) ON DELETE CASCADE,
    foreign key (game_id) references game(id) ON DELETE CASCADE
);

CREATE TABLE reviews (
    id bigint unsigned auto_increment primary key not null,
    user_id bigint unsigned not null,
    game_id bigint unsigned not null,
    comment VARCHAR(255) not null,
    reccomend enum('liked', 'disliked') not null default 'liked',

    CONSTRAINT user_game unique (user_id, game_id),
    foreign key (user_id) references users(id) ON DELETE CASCADE,
    foreign key (game_id) references game(id) ON DELETE CASCADE
);

CREATE TABLE reccomend_review (
    user_id bigint unsigned not null,
    review_id bigint unsigned not null,
    reccomend enum('yes', 'no') not null default 'yes',

    CONSTRAINT user_review unique (user_id, review_id),
    primary key (user_id, review_id),
    foreign key (user_id) references users(id) ON DELETE CASCADE,
    foreign key (review_id) references reviews(id) ON DELETE CASCADE
);

CREATE TABLE friend_list (
    user_id bigint unsigned not null,
    user2_id bigint unsigned not null,

    CONSTRAINT user_review unique (user_id, user2_id),
    primary key (user_id, user2_id),
    foreign key (user_id) references users(id) ON DELETE CASCADE,
    foreign key (user2_id) references users(id) ON DELETE CASCADE
);

CREATE TABLE friend_request (
    user_id bigint unsigned not null,
    friend_id bigint unsigned not null,
    request enum('active' , 'accepted','rejected') not null default 'active',

    CONSTRAINT user_review unique (user_id, friend_id),
    primary key (user_id, friend_id),
    foreign key (user_id) references users(id) ON DELETE CASCADE,
    foreign key (friend_id) references users(id) ON DELETE CASCADE
);

CREATE TABLE vote_tag(
    user_id bigint unsigned not null,
    tag_id bigint unsigned not null,
    game_id bigint unsigned not null,
    CONSTRAINT user_tag_game unique (user_id, tag_id, game_id),
    primary key (user_id, tag_id),
    foreign key (user_id) references users(id) ON DELETE CASCADE,
    foreign key (tag_id) references tag(id) ON DELETE CASCADE
)