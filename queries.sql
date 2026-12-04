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
create procedure insert_funds(in user_id BIGINT, in funds decimal(6, 2))
begin
    start transaction;
        update users set steam_wallet = steam_wallet + funds where users.id = user_id;
    commit;
end //

--taking away funds from a users steam wallet NOTE: steam library is not kept as decimal so some simple maths needed to fix this
create procedure remove_funds(in user_id BIGINT, in funds decimal(6, 2))
begin
    declare balance decimal(6, 2) unsigned;

    start transaction;
        select users.steam_wallet into balance from users where id = user_id for update;

        if balance < funds then rollback;
        signal sqlstate '45000' set message_text = 'You do not have enough in your steam wallet';
        end if;

        update users set steam_wallet = steam_wallet - funds where id = user_id;
    commit;
end

--buying game
create procedure purchase_game(in pg_user_id BIGINT, in pg_game_id bigint)
begin
    declare funds decimal(6,2);

    select price into funds from game where game.id = pg_game_id;
    IF EXISTS (SELECT 1 FROM library WHERE user_id = pg_user_id AND game_id = pg_game_id) THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'You already own this game';
    END IF;
    call remove_funds(pg_user_id, funds);

    INSERT INTO library(user_id, game_id, paid_price, purchase_time)
        VALUES(pg_user_id, pg_game_id, funds, NOW());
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
    UPDATE library set stop_played = current_timestamp where user_id = user AND game_id = game;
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
    update game_tag set votes = votes + 1 where game_id = NEW.game_id AND tag_id = NEW.tag_id;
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
create procedure remove_request(in user1 bigint, in user2 bigint, in req VARCHAR(255))
begin
    declare user_check BIGINT;
    if (req != 'rejected' AND req != 'accepted') then
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Not valid input';
    end if;

    select count(*) into user_check from friend_request where friend_request.user_id = user1 AND friend_id = user2;

    if(user_check = 0) then
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Friend request not found';
    end if;

    delete FROM friend_request WHERE user_id = user1 AND friend_id = user2;

    if (req = 'accepted') then
        insert into friend_list(user_id, user2_id)
            values
                (user1, user2),
                (user2, user1);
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
    select * from game where game.title LIKE CONCAT('%', game_title, '%');
end;

--games by tags
create procedure tag_search(in vs_tag varchar(500))
begin
    select tag.name, game.title, game_tag.votes from tag join game_tag on tag.id = game_tag.tag_id join game on game_tag.game_id = game.id
    where tag.name LIKE CONCAT('%', vs_tag ,'%') order by votes desc;
end;

--game stats
create procedure game_stats(in gs_game INT, OUT gs_name VARCHAR(500), out user_count bigint, out review_count bigint, out review_perc varchar(10))
begin
    declare user_rec bigint;

    select game.title into gs_name from game where game.id = gs_game;

    select count(user_id) into user_count from library where game_id = gs_game group by gs_game;

    select  count(id) into review_count from reviews where game_id = gs_game group by gs_game;

    select count(id) into user_rec from reviews where game_id = gs_game and reccomend = 'liked';

    if review_count = 0 then
        set review_perc = '0%';
    else
        set review_perc = concat((user_rec / review_count)*100 , '%');
    end if;
end;