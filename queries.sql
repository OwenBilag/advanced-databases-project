-- Add any queries that you write against the database in this file
-- Add any stored procedures, triggers, or views as needed here

--for creating a user
create procedure create_user(in user_name varchar(255), in user_email varchar(255), in user_password varchar(100), in user_bio varchar(255), in user_profile_picture varchar(500))
begin
    INSERT INTO users(full_name, email, password, bio, profile_picture)
    VALUES
    (user_name, user_email, user_password, user_bio, user_profile_picture);
end //

--how many games a user has
create procedure user_game_count(in user_id BIGINT, out total int)
begin
    select count(game_id) into total from library where library.user_id = user_id group by user_id;
end //

--counting a users friends
create procedure user_friend_count(in user_id BIGINT, out total int)
begin
    select count(friend_list.user2_id) into total from friend_list where friend_list.user_id = user_id group by user_id;
end //

--inserting funds into user steam wallet
create procedure insert_funds(in user_id BIGINT, in funds int)
begin
    start transaction;
        update users set steam_wallet = steam_wallet + funds where users.id = user_id;
    commit;
end //

--taking away funds from a users steam wallet NOTE: steam library is not kept as decimal so some simple maths needed to fix this
create procedure remove_funds(in user_id BIGINT, in funds int)
begin
    declare balance decimal(6, 2) unsigned;

    start transaction;
        select users.steam_wallet into balance from users where id = user_id for update;

        if balance/100 < funds then rollback;
        signal sqlstate '45000' set message_text = 'You do not have enough in your steam wallet';
        end if;

        update users set steam_wallet = steam_wallet - funds*100 where id = user_id;
    commit;
end

--buying game
create procedure purchase_game(in pg_user_id BIGINT, in pg_game_id bigint)
begin
    declare funds BIGINT;

    select price into funds from game where game.id = pg_game_id;

    call remove_funds(pg_user_id, funds);

    INSERT INTO library(user_id, game_id, paid_price)
        VALUES(pg_user_id, pg_game_id, funds);
end //

--removing a game from the wishlist after you buy the game
create trigger remove_from_wl
after insert on library
for each row
begin
    delete from wishlist where game_id = NEW.game_id AND user_id = NEW.user_id;
end //

--view of users purchase history
create procedure user_purchase_history(in user bigint)
begin
    select users.full_name, game.title, library.purchase_time, library.paid_price
        from users join library on users.id = library.user_id
        join game on library.game_id = game.id
    where users.id = user;
end 
    
--view of users game and play times
create procedure user_games(in user bigint)
begin
    select users.full_name, game.title, TIMEDIFF(library.stop_played, library.start_played) as total_time, library.stop_played
        from users join library on users.id = library.user_id
        join game on library.game_id = game.id
    where users.id = user;
end

--play start
create procedure play_start(in user int, in game int)
begin
    UPDATE library set start_played = current_timestamp where user_id = user AND game_id = game;
    UPDATE library set stop_played = 0 where user_id = user AND game_id = game;
end

--play stop
create procedure play_stop(in user int, in game int)
begin
    UPDATE library set stop_played = current_timestamp where user_id = user AND game_id = game;
end

--adding to the wishlist
create procedure wishlist_game(in user bigint, in game bigint)
begin
    insert into wishlist(user_id, game_id)
    VALUES
        (user, game);
end

--user wishlist 
create procedure users_wishlist(in user bigint)
begin
    select game.title, game.description, game.release_date
        from wishlist join game on game_id = game.id
        join users on user_id = users.id
    where users.id = user;
end

--trigger that adds a vote to a game
create trigger add_vote
after insert on vote_tag
for each row
begin
    update game_tag set votes = votes + 1 where game_id = NEW.game_id;
end 

--a vote
create procedure user_vote(in user int, in game int, in tag int)
begin
    insert into vote_tag
        values
            (user, tag, game);
end;

--new review
create procedure new_review(in user int, in game int, in com VARCHAR(255), in rec VARCHAR(100))
begin
    insert into reviews(user_id, game_id, comment, reccomend)
        values
            (user, game, com, rec);
end;

--reccomend review
create procedure rec_review(in user int, in review int, in rec VARCHAR(100))
begin
    insert into reccomend_review
        values
            (user, review, rec);
end;

--all reviews for a game
create procedure game_reviews(in games int)
begin
    select game.title, reviews.comment, reviews.reccomend
        from reviews join game on reviews.game_id = game.id
    where game.id = games;
end;

--send friend request
create procedure send_friend_request(in r_user int, in r_user2 int)
begin
    insert into friend_request(user_id, friend_id)
        values
            (r_user, r_user2);
end;

--if a friend request gets deleted or accepted
create trigger remove_request
after update on friend_request
for each row
begin
    if new.request = 'rejected' then
        delete from friend_request where user_id = old.user_id AND friend_id = old.friend_id;
    elseif old.request = 'accepted' then
        delete from friend_request where user_id = old.user_id AND friend_id = old.friend_id;
        insert into friend_list(user_id, user2_id)
            values
                (old.user_id, old.friend_id),
                (old.friend_id, old.user_id);
    end if;
end;

--friend list
create procedure users_friends_list(in fl_user int)
begin
    select users.id, users.full_name from friend_list join users on friend_list.user2_id = users.id
    where user_id = fl_user;
end;

--search game
create procedure search_game(in game_title VARCHAR(500))
begin
    select * from game where game.title LIKE '%' game_title '%';
end;

--games by tags
create procedure tag_search(in vs_tag varchar(500))
begin
    select tag.name, game.title, game_tag.votes from tag join game_tag on tag.id = game_tag.tag_id join game on game_tag.game_id = game.id
    where tag.name LIKE '%' vs_tag '%' order by votes desc;
end;