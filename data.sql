-- Add sample data for the database tables that you create in this file

-- USERS
INSERT INTO users(full_name, email, password, bio, profile_picture, steam_wallet)
VALUES
    ('Gray Man', 'fakeemail@gmail.com', 'password', 'Having fun!', 'pictures/default.png', 20.00),
    ('James Murphy', 'james.murphy@example.com', 'password', 'Big fan of RPGs and open-world games.', 'pictures/james.png', 25.00),
    ('Emily Johnson', 'emily.johnson@example.com', 'password', NULL, 'pictures/default.png', 12.50),
    ('Daniel Wilson', 'daniel.wilson@example.com', 'password', 'Competitive FPS player. Mostly playing Counter-Strike.', 'pictures/daniel.jpg', 15.00),
    ('Sophie Taylor', 'sophie.taylor@example.com', 'password', NULL, 'pictures/default.png', 30.00),
    ('Michael Brown', 'michael.brown@example.com', 'password', 'Minecraft enthusiast and occasional strategy gamer.', 'pictures/michael.png', 10.00),
    ('Olivia Davis', 'olivia.davis@example.com', 'password', NULL, 'pictures/default.png', 17.75),
    ('Jack Thompson', 'jack.thompson@example.com', 'password', 'Love indie games and discovering hidden gems.', 'pictures/jack.jpg', 28.00),
    ('Isabella White', 'isabella.white@example.com', 'password', NULL, 'pictures/default.png', 14.25),
    ('Ryan Harris', 'ryan.harris@example.com', 'password', 'Mostly play racing games and simulation games.', 'pictures/ryan.png', 22.50),
    ('Charlotte Martin', 'charlotte.martin@example.com', 'password', NULL, 'pictures/default.png', 19.99);

--LIBRARY
-- Gray Man (user 1): 16 games
INSERT INTO library(user_id, game_id, paid_price, purchase_time, start_played, stop_played)
VALUES
    (1, 72850, 19.99, '2026-03-04 11:01:47', '2026-03-04 15:47:47', '2026-03-06 01:43:47'),  -- The Elder Scrolls V: Skyrim
    (1, 292030, 39.99, '2021-07-03 12:47:06', '2021-07-03 22:10:06', '2021-07-04 10:32:06'),  -- The Witcher 3: Wild Hunt
    (1, 730, 0.00, '2025-08-15 21:02:01', '2025-08-15 22:42:01', '2025-08-17 05:03:01'),  -- Counter-Strike 2
    (1, 620, 9.99, '2021-08-10 08:35:12', '2021-08-10 17:58:12', '2021-08-13 03:44:12'),  -- Portal 2
    (1, 105600, 9.99, '2021-06-21 22:37:17', '2021-06-21 22:48:17', '2021-06-22 21:05:17'),  -- Terraria
    (1, 413150, 14.99, '2026-10-30 21:21:17', '2026-10-31 00:05:17', '2026-11-01 05:58:17'),  -- Stardew Valley
    (1, 1145360, 24.99, '2024-06-26 11:05:24', '2024-06-26 12:49:24', '2024-06-28 14:19:24'),  -- Hades
    (1, 1245620, 59.99, '2026-11-25 19:38:16', '2026-11-25 20:27:16', '2026-11-28 11:40:16'),  -- ELDEN RING
    (1, 367520, 14.99, '2025-01-05 11:59:24', '2025-01-05 13:24:24', '2025-01-08 17:16:24'),  -- Hollow Knight
    (1, 255710, 29.99, '2022-04-15 19:36:12', '2022-04-15 20:52:12', '2022-04-16 03:37:12'),  -- Cities: Skylines
    (1, 892970, 19.99, '2023-08-24 17:05:54', '2023-08-24 21:08:54', '2023-08-25 11:25:54'),  -- Valheim
    (1, 570, 0.00, '2023-04-06 16:29:40', '2023-04-06 22:47:40', '2023-04-07 21:29:40'),  -- Dota 2
    (1, 252950, 0.00, '2023-02-25 19:13:42', '2023-02-25 23:51:42', '2023-03-02 00:10:42'),  -- Rocket League®
    (1, 504230, 19.99, '2026-08-31 10:38:40', '2026-08-31 13:38:40', '2026-09-03 15:03:40'),  -- Celeste
    (1, 264710, 29.99, '2021-09-29 13:29:24', '2021-09-29 18:10:24', '2021-10-03 10:02:24'),  -- Subnautica
    (1, 427520, 35.00, '2026-11-12 15:43:20', '2026-11-12 16:45:20', '2026-11-14 00:31:20');  -- Factorio

-- James Murphy (user 2): 16 games
INSERT INTO library(user_id, game_id, paid_price, purchase_time, start_played, stop_played)
VALUES
    (2, 489830, 39.99, '2019-05-12 18:25:17', '2019-05-12 19:37:17', '2019-05-14 00:55:17'),  -- The Elder Scrolls V: Skyrim Special Edition
    (2, 292030, 39.99, '2025-05-12 18:13:41', '2025-05-13 02:49:41', '2025-05-15 09:20:41'),  -- The Witcher 3: Wild Hunt
    (2, 1091500, 59.99, '2026-01-31 12:16:08', '2026-01-31 16:33:08', '2026-02-03 21:41:08'),  -- Cyberpunk 2077
    (2, 1245620, 59.99, '2025-03-03 16:47:37', '2025-03-04 00:10:37', '2025-03-07 08:20:37'),  -- ELDEN RING
    (2, 1174180, 59.99, '2024-05-27 19:14:08', '2024-05-28 04:00:08', '2024-05-30 23:52:08'),  -- Red Dead Redemption 2
    (2, 377160, 19.99, '2020-01-08 09:55:07', '2020-01-08 12:36:07', '2020-01-12 02:46:07'),  -- Fallout 4
    (2, 1086940, 59.99, '2024-06-25 21:38:04', '2024-06-26 04:17:04', '2024-06-28 08:53:04'),  -- Baldur's Gate 3
    (2, 1328670, 59.99, '2024-09-15 22:33:16', '2024-09-16 08:04:16', '2024-09-16 10:08:16'),  -- Mass Effect™ Legendary Edition
    (2, 374320, 59.99, '2026-08-18 11:43:56', '2026-08-18 20:57:56', '2026-08-20 09:52:56'),  -- DARK SOULS™ III
    (2, 582010, 29.99, '2026-03-10 18:07:18', '2026-03-11 01:37:18', '2026-03-11 23:42:18'),  -- Monster Hunter: World
    (2, 632470, 39.99, '2024-11-15 08:46:56', '2024-11-15 13:20:56', '2024-11-18 10:10:56'),  -- Disco Elysium - The Final Cut
    (2, 233860, 29.99, '2021-01-01 11:55:40', '2021-01-01 17:05:40', '2021-01-05 08:49:40'),  -- Kenshi
    (2, 814380, 59.99, '2024-11-28 14:09:23', '2024-11-28 16:59:23', '2024-12-01 19:07:23'),  -- Sekiro™: Shadows Die Twice - GOTY Edition
    (2, 3240220, 29.99, '2026-08-29 08:38:20', '2026-08-29 17:03:20', '2026-08-29 20:12:20'),  -- Grand Theft Auto V Enhanced
    (2, 220240, 19.99, '2020-04-03 19:56:53', '2020-04-04 01:15:53', '2020-04-05 10:26:53'),  -- Far Cry 3
    (2, 49520, 19.99, '2019-08-26 15:56:36', '2019-08-26 17:21:36', '2019-08-27 05:32:36');  -- Borderlands 2

-- Emily Johnson (user 3): 15 games
INSERT INTO library(user_id, game_id, paid_price, purchase_time, start_played, stop_played)
VALUES
    (3, 413150, 14.99, '2024-06-13 10:48:34', '2024-06-13 13:01:34', '2024-06-14 07:02:34'),  -- Stardew Valley
    (3, 504230, 19.99, '2026-05-26 23:35:10', '2026-05-27 04:11:10', '2026-05-30 04:43:10'),  -- Celeste
    (3, 367520, 14.99, '2025-10-20 21:13:59', '2025-10-21 06:30:59', '2025-10-25 05:11:59'),  -- Hollow Knight
    (3, 391540, 9.99, '2021-04-03 17:25:42', '2021-04-03 23:52:42', '2021-04-06 12:10:42'),  -- Undertale
    (3, 268910, 19.99, '2024-10-20 22:07:15', '2024-10-21 02:02:15', '2024-10-21 11:16:15'),  -- Cuphead
    (3, 837470, 19.99, '2024-07-08 08:37:35', '2024-07-08 12:37:35', '2024-07-11 21:27:35'),  -- Untitled Goose Game
    (3, 433340, 4.99, '2021-06-21 08:04:45', '2021-06-21 09:09:45', '2021-06-22 16:54:45'),  -- Slime Rancher
    (3, 105600, 9.99, '2019-10-04 09:55:21', '2019-10-04 11:12:21', '2019-10-07 09:53:21'),  -- Terraria
    (3, 945360, 4.99, '2021-09-01 16:42:31', '2021-09-01 20:26:31', '2021-09-04 22:33:31'),  -- Among Us
    (3, 322330, 14.99, '2020-06-25 23:15:50', '2020-06-26 07:24:50', '2020-06-28 15:28:50'),  -- Don't Starve Together
    (3, 1145360, 24.99, '2022-11-05 11:06:42', '2022-11-05 18:32:42', '2022-11-07 19:24:42'),  -- Hades
    (3, 424840, 19.99, '2023-10-01 21:29:55', '2023-10-01 22:29:55', '2023-10-05 18:55:55'),  -- Little Nightmares
    (3, 264710, 29.99, '2026-04-30 11:03:25', '2026-04-30 16:55:25', '2026-05-01 08:20:25'),  -- Subnautica
    (3, 620, 9.99, '2021-10-15 14:12:34', '2021-10-15 21:56:34', '2021-10-16 17:34:34'),  -- Portal 2
    (3, 1794680, 4.99, '2025-03-02 13:17:29', '2025-03-02 17:37:29', '2025-03-03 04:24:29');  -- Vampire Survivors

-- Daniel Wilson (user 4): 18 games
INSERT INTO library(user_id, game_id, paid_price, purchase_time, start_played, stop_played)
VALUES
    (4, 10, 9.99, '2023-12-21 11:03:41', '2023-12-21 20:21:41', '2023-12-21 22:51:41'),  -- Counter-Strike
    (4, 240, 9.99, '2020-01-18 15:10:26', '2020-01-18 23:32:26', '2020-01-21 17:45:26'),  -- Counter-Strike: Source
    (4, 730, 0.00, '2021-05-25 20:57:03', '2021-05-25 23:50:03', '2021-05-28 04:04:03'),  -- Counter-Strike 2
    (4, 550, 1.99, '2019-01-09 20:16:59', '2019-01-10 04:06:59', '2019-01-11 19:32:59'),  -- Left 4 Dead 2
    (4, 220, 9.99, '2023-09-29 23:09:12', '2023-09-30 04:17:12', '2023-10-01 10:30:12'),  -- Half-Life 2
    (4, 1172470, 0.00, '2021-07-01 09:47:20', '2021-07-01 10:50:20', '2021-07-01 18:10:20'),  -- Apex Legends™
    (4, 13540, 9.99, '2025-07-20 23:32:58', '2025-07-21 08:40:58', '2025-07-22 06:39:58'),  -- Tom Clancy's Rainbow Six® Vegas
    (4, 1238840, 39.99, '2021-01-29 10:54:11', '2021-01-29 12:09:11', '2021-02-01 21:53:11'),  -- Battlefield™ 1
    (4, 1238810, 49.99, '2021-07-27 15:25:07', '2021-07-28 01:13:07', '2021-07-29 11:19:07'),  -- Battlefield™ V
    (4, 201810, 19.99, '2025-06-29 09:39:05', '2025-06-29 16:53:05', '2025-07-03 11:08:05'),  -- Wolfenstein: The New Order
    (4, 205100, 9.99, '2025-07-18 18:59:16', '2025-07-18 22:33:16', '2025-07-22 18:29:16'),  -- Dishonored
    (4, 480490, 29.99, '2022-07-10 15:16:25', '2022-07-10 17:35:25', '2022-07-14 13:47:25'),  -- Prey
    (4, 220240, 19.99, '2026-03-28 17:29:20', '2026-03-28 18:48:20', '2026-03-28 20:34:20'),  -- Far Cry 3
    (4, 49520, 19.99, '2024-02-21 11:04:34', '2024-02-21 14:47:34', '2024-02-24 12:21:34'),  -- Borderlands 2
    (4, 553850, 39.99, '2025-08-04 12:59:22', '2025-08-04 14:14:22', '2025-08-06 00:05:22'),  -- HELLDIVERS™ 2
    (4, 322500, 24.99, '2023-02-22 17:10:28', '2023-02-23 02:31:28', '2023-02-27 03:04:28'),  -- SUPERHOT
    (4, 400, 9.99, '2022-05-24 08:42:52', '2022-05-24 18:14:52', '2022-05-26 11:36:52'),  -- Portal
    (4, 500, 9.99, '2026-06-10 11:56:08', '2026-06-10 16:31:08', '2026-06-11 08:46:08');  -- Left 4 Dead

-- Sophie Taylor (user 5): 15 games
INSERT INTO library(user_id, game_id, paid_price, purchase_time, start_played, stop_played)
VALUES
    (5, 1086940, 59.99, '2024-03-09 12:17:18', '2024-03-09 15:57:18', '2024-03-13 18:25:18'),  -- Baldur's Gate 3
    (5, 255710, 29.99, '2022-11-05 14:43:40', '2022-11-05 19:18:40', '2022-11-08 16:48:40'),  -- Cities: Skylines
    (5, 413150, 14.99, '2024-06-24 16:57:58', '2024-06-24 17:54:58', '2024-06-25 07:00:58'),  -- Stardew Valley
    (5, 1145360, 24.99, '2025-06-17 16:02:00', '2025-06-17 21:48:00', '2025-06-18 16:09:00'),  -- Hades
    (5, 1145350, 29.99, '2026-08-17 16:10:47', '2026-08-17 23:47:47', '2026-08-21 03:36:47'),  -- Hades II
    (5, 2379780, 12.74, '2026-02-11 21:35:00', '2026-02-11 23:34:00', '2026-02-12 10:20:00'),  -- Balatro
    (5, 1623730, 29.99, '2024-11-18 09:53:23', '2024-11-18 19:23:23', '2024-11-19 16:06:23'),  -- Palworld
    (5, 1966720, 9.99, '2026-03-21 12:02:19', '2026-03-21 18:20:19', '2026-03-22 00:16:19'),  -- Lethal Company
    (5, 739630, 19.99, '2024-09-22 14:43:15', '2024-09-22 16:33:15', '2024-09-24 17:20:15'),  -- Phasmophobia
    (5, 892970, 19.99, '2025-08-24 12:59:59', '2025-08-24 17:06:59', '2025-08-25 15:47:59'),  -- Valheim
    (5, 526870, 39.99, '2025-03-10 21:01:11', '2025-03-11 02:46:11', '2025-03-13 11:28:11'),  -- Satisfactory
    (5, 848450, 29.99, '2025-11-10 15:17:10', '2025-11-10 17:12:10', '2025-11-12 21:55:10'),  -- Subnautica: Below Zero
    (5, 1551360, 59.99, '2026-09-29 09:54:30', '2026-09-29 13:46:30', '2026-09-30 17:30:30'),  -- Forza Horizon 5
    (5, 504230, 19.99, '2024-02-29 19:19:52', '2024-02-29 23:17:52', '2024-03-02 06:13:52'),  -- Celeste
    (5, 646570, 24.99, '2019-04-29 14:25:21', '2019-04-29 19:15:21', '2019-04-30 05:13:21');  -- Slay the Spire

-- Michael Brown (user 6): 18 games
INSERT INTO library(user_id, game_id, paid_price, purchase_time, start_played, stop_played)
VALUES
    (6, 1672970, 19.99, '2026-01-22 16:22:41', '2026-01-23 01:08:41', '2026-01-25 08:12:41'),  -- Minecraft Dungeons
    (6, 105600, 9.99, '2026-08-15 18:01:07', '2026-08-15 22:33:07', '2026-08-16 23:25:07'),  -- Terraria
    (6, 813780, 34.99, '2026-05-19 16:02:06', '2026-05-19 23:31:06', '2026-05-21 23:12:06'),  -- Age of Empires II: Definitive Edition
    (6, 1017900, 19.99, '2023-02-23 21:38:32', '2023-02-23 23:41:32', '2023-02-26 04:46:32'),  -- Age of Empires: Definitive Edition
    (6, 3900, 29.99, '2025-06-19 14:16:02', '2025-06-19 21:47:02', '2025-06-19 22:30:02'),  -- Sid Meier's Civilization® IV
    (6, 268500, 59.99, '2024-10-30 14:23:27', '2024-10-30 15:39:27', '2024-11-03 10:50:27'),  -- XCOM® 2
    (6, 200510, 29.99, '2022-09-14 18:42:54', '2022-09-14 20:54:54', '2022-09-18 23:40:54'),  -- XCOM: Enemy Unknown
    (6, 281990, 39.99, '2022-05-15 17:42:26', '2022-05-15 23:21:26', '2022-05-18 06:47:26'),  -- Stellaris
    (6, 1158310, 49.99, '2023-12-26 12:12:26', '2023-12-26 18:45:26', '2023-12-30 15:43:26'),  -- Crusader Kings III
    (6, 255710, 29.99, '2020-12-13 17:25:35', '2020-12-13 17:30:35', '2020-12-15 11:29:35'),  -- Cities: Skylines
    (6, 4700, 24.99, '2022-03-21 14:27:50', '2022-03-22 00:25:50', '2022-03-25 11:44:50'),  -- Total War: MEDIEVAL II – Definitive Edition
    (6, 427520, 35.00, '2024-03-25 22:28:28', '2024-03-26 02:11:28', '2024-03-29 00:28:28'),  -- Factorio
    (6, 294100, 34.99, '2024-04-22 13:42:05', '2024-04-22 18:37:05', '2024-04-25 17:29:05'),  -- RimWorld
    (6, 457140, 24.99, '2026-09-03 18:05:52', '2026-09-03 22:10:52', '2026-09-07 18:31:52'),  -- Oxygen Not Included
    (6, 25890, 9.99, '2022-06-25 15:51:12', '2022-06-25 18:26:12', '2022-06-25 22:16:12'),  -- Hearts of Iron III
    (6, 892970, 19.99, '2021-08-10 15:30:39', '2021-08-10 16:49:39', '2021-08-13 07:29:39'),  -- Valheim
    (6, 219740, 9.99, '2023-08-25 14:45:44', '2023-08-25 21:23:44', '2023-08-28 17:22:44'),  -- Don't Starve
    (6, 211820, 4.49, '2023-06-25 15:09:41', '2023-06-25 15:19:41', '2023-06-26 06:22:41');  -- Starbound

-- Olivia Davis (user 7): 15 games
INSERT INTO library(user_id, game_id, paid_price, purchase_time, start_played, stop_played)
VALUES
    (7, 413150, 14.99, '2023-10-08 15:11:51', '2023-10-09 00:06:51', '2023-10-11 16:01:51'),  -- Stardew Valley
    (7, 837470, 19.99, '2021-04-16 15:58:54', '2021-04-16 18:07:54', '2021-04-19 08:56:54'),  -- Untitled Goose Game
    (7, 433340, 4.99, '2020-06-30 22:42:33', '2020-07-01 08:19:33', '2020-07-04 18:06:33'),  -- Slime Rancher
    (7, 945360, 4.99, '2022-07-23 22:39:52', '2022-07-24 07:20:52', '2022-07-26 18:05:52'),  -- Among Us
    (7, 504230, 19.99, '2025-02-22 22:57:10', '2025-02-23 07:08:10', '2025-02-25 21:04:10'),  -- Celeste
    (7, 391540, 9.99, '2021-11-27 15:53:40', '2021-11-27 20:41:40', '2021-11-30 20:21:40'),  -- Undertale
    (7, 268910, 19.99, '2024-06-07 15:17:28', '2024-06-07 16:41:28', '2024-06-11 18:36:28'),  -- Cuphead
    (7, 304430, 19.99, '2022-03-16 15:17:21', '2022-03-16 20:49:21', '2022-03-19 23:03:21'),  -- INSIDE
    (7, 48000, 9.99, '2019-11-27 12:09:14', '2019-11-27 18:46:14', '2019-12-01 18:00:14'),  -- LIMBO
    (7, 860510, 29.99, '2022-10-28 14:04:26', '2022-10-28 21:06:26', '2022-10-30 18:46:26'),  -- Little Nightmares II
    (7, 105600, 9.99, '2025-01-31 22:26:03', '2025-02-01 02:02:03', '2025-02-03 11:53:03'),  -- Terraria
    (7, 620, 9.99, '2023-05-15 08:54:56', '2023-05-15 18:48:56', '2023-05-17 23:14:56'),  -- Portal 2
    (7, 1097150, 0.00, '2025-12-08 08:22:19', '2025-12-08 15:06:19', '2025-12-11 00:48:19'),  -- Fall Guys
    (7, 1794680, 4.99, '2025-10-26 15:31:14', '2025-10-26 20:15:14', '2025-10-29 08:15:14'),  -- Vampire Survivors
    (7, 457140, 24.99, '2025-01-08 08:24:21', '2025-01-08 15:23:21', '2025-01-12 18:45:21');  -- Oxygen Not Included

-- Jack Thompson (user 8): 19 games
INSERT INTO library(user_id, game_id, paid_price, purchase_time, start_played, stop_played)
VALUES
    (8, 367520, 14.99, '2020-11-07 22:58:08', '2020-11-08 08:09:08', '2020-11-08 12:19:08'),  -- Hollow Knight
    (8, 1030300, 19.99, '2026-03-24 08:05:41', '2026-03-24 15:28:41', '2026-03-25 10:29:41'),  -- Hollow Knight: Silksong
    (8, 504230, 19.99, '2024-03-06 13:03:16', '2024-03-06 19:36:16', '2024-03-08 16:47:16'),  -- Celeste
    (8, 588650, 24.99, '2021-05-16 22:20:21', '2021-05-17 04:53:21', '2021-05-18 19:22:21'),  -- Dead Cells
    (8, 1145360, 24.99, '2025-06-09 16:53:05', '2025-06-10 00:59:05', '2025-06-10 04:07:05'),  -- Hades
    (8, 753640, 24.99, '2026-07-06 09:22:14', '2026-07-06 10:37:14', '2026-07-10 04:06:14'),  -- Outer Wilds
    (8, 653530, 19.99, '2019-06-14 08:15:12', '2019-06-14 08:40:12', '2019-06-17 21:59:12'),  -- Return of the Obra Dinn
    (8, 632470, 39.99, '2021-06-30 15:08:30', '2021-06-30 17:10:30', '2021-07-03 22:40:30'),  -- Disco Elysium - The Final Cut
    (8, 460950, 14.99, '2021-09-26 22:44:16', '2021-09-27 05:06:16', '2021-09-28 04:30:16'),  -- Katana ZERO
    (8, 219150, 9.99, '2025-10-17 11:49:52', '2025-10-17 14:41:52', '2025-10-19 09:39:52'),  -- Hotline Miami
    (8, 274170, 14.99, '2020-03-18 08:59:19', '2020-03-18 18:53:19', '2020-03-22 15:51:19'),  -- Hotline Miami 2: Wrong Number
    (8, 418530, 19.99, '2024-12-14 20:45:12', '2024-12-14 22:07:12', '2024-12-18 07:27:12'),  -- Spelunky 2
    (8, 632360, 24.99, '2023-05-02 11:44:49', '2023-05-02 16:57:49', '2023-05-06 14:52:49'),  -- Risk of Rain 2
    (8, 646570, 24.99, '2025-10-17 11:50:36', '2025-10-17 12:37:36', '2025-10-19 12:31:36'),  -- Slay the Spire
    (8, 391540, 9.99, '2024-12-22 21:42:23', '2024-12-22 22:57:23', '2024-12-25 20:31:23'),  -- Undertale
    (8, 268910, 19.99, '2026-04-06 18:00:54', '2026-04-07 01:15:54', '2026-04-09 20:40:54'),  -- Cuphead
    (8, 304430, 19.99, '2020-03-08 21:23:40', '2020-03-09 05:18:40', '2020-03-13 06:22:40'),  -- INSIDE
    (8, 48000, 9.99, '2020-09-18 21:11:46', '2020-09-19 06:10:46', '2020-09-22 23:28:46'),  -- LIMBO
    (8, 1794680, 4.99, '2024-04-25 23:29:27', '2024-04-26 04:08:27', '2024-04-28 00:38:27');  -- Vampire Survivors

-- Isabella White (user 9): 14 games
INSERT INTO library(user_id, game_id, paid_price, purchase_time, start_played, stop_played)
VALUES
    (9, 413150, 14.99, '2021-10-02 10:17:56', '2021-10-02 18:03:56', '2021-10-04 03:50:56'),  -- Stardew Valley
    (9, 433340, 4.99, '2024-03-18 20:21:01', '2024-03-19 04:52:01', '2024-03-21 01:44:01'),  -- Slime Rancher
    (9, 837470, 19.99, '2022-10-07 23:13:22', '2022-10-08 03:42:22', '2022-10-10 02:40:22'),  -- Untitled Goose Game
    (9, 945360, 4.99, '2022-02-19 16:35:00', '2022-02-20 01:29:00', '2022-02-21 04:04:00'),  -- Among Us
    (9, 105600, 9.99, '2019-12-17 15:46:26', '2019-12-18 00:11:26', '2019-12-21 04:29:26'),  -- Terraria
    (9, 391540, 9.99, '2021-09-11 23:41:45', '2021-09-12 08:08:45', '2021-09-14 21:49:45'),  -- Undertale
    (9, 504230, 19.99, '2019-03-12 10:18:14', '2019-03-12 17:17:14', '2019-03-16 16:14:14'),  -- Celeste
    (9, 1097150, 0.00, '2023-04-26 17:42:37', '2023-04-27 00:04:37', '2023-04-29 17:10:37'),  -- Fall Guys
    (9, 400, 9.99, '2025-03-17 19:27:47', '2025-03-18 04:55:47', '2025-03-20 02:34:47'),  -- Portal
    (9, 219740, 9.99, '2022-12-12 22:17:19', '2022-12-13 02:39:19', '2022-12-14 10:37:19'),  -- Don't Starve
    (9, 424840, 19.99, '2020-05-09 14:20:07', '2020-05-09 23:33:07', '2020-05-13 22:16:07'),  -- Little Nightmares
    (9, 264710, 29.99, '2021-01-28 14:13:47', '2021-01-28 22:33:47', '2021-01-30 12:48:47'),  -- Subnautica
    (9, 447020, 14.99, '2025-08-11 17:06:53', '2025-08-11 20:29:53', '2025-08-13 13:25:53'),  -- Farming Simulator 17
    (9, 1145360, 24.99, '2023-04-06 19:11:19', '2023-04-06 19:30:19', '2023-04-10 20:40:19');  -- Hades

-- Ryan Harris (user 10): 18 games
INSERT INTO library(user_id, game_id, paid_price, purchase_time, start_played, stop_played)
VALUES
    (10, 1551360, 59.99, '2024-11-05 12:17:02', '2024-11-05 13:17:02', '2024-11-08 17:20:02'),  -- Forza Horizon 5
    (10, 2440510, 69.99, '2025-05-29 12:40:55', '2025-05-29 21:07:55', '2025-05-30 11:37:55'),  -- Forza Motorsport
    (10, 244210, 19.99, '2019-02-20 17:30:30', '2019-02-21 01:06:30', '2019-02-23 00:07:30'),  -- Assetto Corsa
    (10, 805550, 39.99, '2021-06-22 09:16:55', '2021-06-22 17:30:55', '2021-06-23 09:34:55'),  -- Assetto Corsa Competizione
    (10, 227300, 19.99, '2019-09-25 20:31:04', '2019-09-26 06:26:04', '2019-09-29 20:52:04'),  -- Euro Truck Simulator 2
    (10, 690790, 19.99, '2026-11-06 09:09:09', '2026-11-06 18:50:09', '2026-11-08 12:49:09'),  -- DiRT Rally 2.0
    (10, 1038250, 59.99, '2021-10-19 15:07:35', '2021-10-19 22:18:35', '2021-10-23 09:34:35'),  -- DIRT 5
    (10, 2488620, 69.99, '2026-01-31 15:49:33', '2026-01-31 22:23:33', '2026-02-03 12:23:33'),  -- F1® 24
    (10, 1692250, 0.00, '2024-12-23 17:55:37', '2024-12-24 01:19:37', '2024-12-25 19:30:37'),  -- F1® 22
    (10, 228380, 29.99, '2025-05-18 09:39:47', '2025-05-18 11:25:47', '2025-05-19 16:17:47'),  -- Wreckfest
    (10, 284160, 24.99, '2026-01-06 14:16:42', '2026-01-06 15:44:42', '2026-01-07 13:40:42'),  -- BeamNG.drive
    (10, 1250410, 59.99, '2023-04-26 13:35:04', '2023-04-26 16:20:04', '2023-04-26 17:11:04'),  -- Microsoft Flight Simulator (2020) 40th Anniversary Edition
    (10, 2537590, 69.99, '2026-01-11 22:44:38', '2026-01-12 06:50:38', '2026-01-13 23:05:38'),  -- Microsoft Flight Simulator 2024
    (10, 1222680, 69.99, '2020-10-15 15:18:45', '2020-10-15 20:12:45', '2020-10-19 20:40:45'),  -- Need for Speed™ Heat
    (10, 1262560, 19.99, '2025-07-21 10:43:14', '2025-07-21 15:18:14', '2025-07-25 05:08:14'),  -- Need for Speed™ Most Wanted
    (10, 447020, 14.99, '2025-08-12 14:27:07', '2025-08-12 23:49:07', '2025-08-14 07:00:07'),  -- Farming Simulator 17
    (10, 255710, 29.99, '2026-04-06 12:58:17', '2026-04-06 15:28:17', '2026-04-07 01:42:17'),  -- Cities: Skylines
    (10, 526870, 39.99, '2024-11-10 13:50:19', '2024-11-10 23:37:19', '2024-11-12 15:31:19');  -- Satisfactory

-- Charlotte Martin (user 11): 14 games
INSERT INTO library(user_id, game_id, paid_price, purchase_time, start_played, stop_played)
VALUES
    (11, 413150, 14.99, '2023-12-04 11:29:44', '2023-12-04 16:45:44', '2023-12-08 16:47:44'),  -- Stardew Valley
    (11, 1145360, 24.99, '2025-03-23 16:32:34', '2025-03-24 01:02:34', '2025-03-26 13:18:34'),  -- Hades
    (11, 504230, 19.99, '2019-11-26 09:56:27', '2019-11-26 15:31:27', '2019-11-30 02:26:27'),  -- Celeste
    (11, 433340, 4.99, '2021-10-22 08:05:14', '2021-10-22 17:59:14', '2021-10-26 02:38:14'),  -- Slime Rancher
    (11, 264710, 29.99, '2019-03-26 16:36:02', '2019-03-26 19:40:02', '2019-03-29 12:24:02'),  -- Subnautica
    (11, 837470, 19.99, '2026-07-19 22:58:17', '2026-07-20 02:08:17', '2026-07-23 10:33:17'),  -- Untitled Goose Game
    (11, 620, 9.99, '2023-11-21 23:05:30', '2023-11-22 05:06:30', '2023-11-24 13:21:30'),  -- Portal 2
    (11, 105600, 9.99, '2022-09-27 18:42:06', '2022-09-27 21:31:06', '2022-09-29 19:02:06'),  -- Terraria
    (11, 945360, 4.99, '2023-08-14 23:18:42', '2023-08-15 06:13:42', '2023-08-18 09:49:42'),  -- Among Us
    (11, 391540, 9.99, '2019-05-31 22:05:20', '2019-06-01 02:28:20', '2019-06-02 23:06:20'),  -- Undertale
    (11, 424840, 19.99, '2020-04-19 20:55:32', '2020-04-19 21:01:32', '2020-04-23 15:18:32'),  -- Little Nightmares
    (11, 255710, 29.99, '2025-01-31 22:26:03', '2025-02-01 01:43:03', '2025-02-04 01:00:03'),  -- Cities: Skylines
    (11, 1551360, 59.99, '2023-11-18 23:40:28', '2023-11-19 00:37:28', '2023-11-20 04:54:28'),  -- Forza Horizon 5
    (11, 367520, 14.99, '2021-12-29 12:59:18', '2021-12-29 20:32:18', '2022-01-02 20:22:18');  -- Hollow Knight


--WISHLIST

-- Gray Man (user 1): 7 games
INSERT INTO wishlist(user_id, game_id)
VALUES
    (1, 1086940),  -- Baldur's Gate 3
    (1, 1174180),  -- Red Dead Redemption 2
    (1, 1145350),  -- Hades II
    (1, 1030300),  -- Hollow Knight: Silksong
    (1, 1091500),  -- Cyberpunk 2077
    (1, 526870),  -- Satisfactory
    (1, 632470);  -- Disco Elysium - The Final Cut

-- James Murphy (user 2): 7 games
INSERT INTO wishlist(user_id, game_id)
VALUES
    (2, 1238000),  -- Mass Effect™: Andromeda Deluxe Edition
    (2, 2246340),  -- Monster Hunter Wilds
    (2, 2622380),  -- ELDEN RING NIGHTREIGN
    (2, 570940),  -- DARK SOULS™: REMASTERED
    (2, 2668510),  -- Red Dead Redemption
    (2, 257350),  -- Baldur's Gate II: Enhanced Edition
    (2, 236430);  -- DARK SOULS™ II

-- Emily Johnson (user 3): 7 games
INSERT INTO wishlist(user_id, game_id)
VALUES
    (3, 1145350),  -- Hades II
    (3, 1030300),  -- Hollow Knight: Silksong
    (3, 1657630),  -- Slime Rancher 2
    (3, 848450),  -- Subnautica: Below Zero
    (3, 860510),  -- Little Nightmares II
    (3, 2379780),  -- Balatro
    (3, 1966720);  -- Lethal Company

-- Daniel Wilson (user 4): 6 games
INSERT INTO wishlist(user_id, game_id)
VALUES
    (4, 1238820),  -- Battlefield 3™
    (4, 350080),  -- Wolfenstein: The Old Blood
    (4, 403640),  -- Dishonored 2
    (4, 15120),  -- Tom Clancy's Rainbow Six® Vegas 2
    (4, 80),  -- Counter-Strike: Condition Zero
    (4, 394510);  -- HELLDIVERS™ Dive Harder Edition

-- Sophie Taylor (user 5): 6 games
INSERT INTO wishlist(user_id, game_id)
VALUES
    (5, 949230),  -- Cities: Skylines II
    (5, 264710),  -- Subnautica
    (5, 367520),  -- Hollow Knight
    (5, 588650),  -- Dead Cells
    (5, 1030300),  -- Hollow Knight: Silksong
    (5, 753640);  -- Outer Wilds

-- Michael Brown (user 6): 7 games
INSERT INTO wishlist(user_id, game_id)
VALUES
    (6, 1912410),  -- Minecraft Dungeons II
    (6, 949230),  -- Cities: Skylines II
    (6, 882100),  -- XCOM®: Chimera Squad
    (6, 233860),  -- Kenshi
    (6, 264710),  -- Subnautica
    (6, 4780),  -- Medieval II: Total War™ Kingdoms
    (6, 8800);  -- Civilization IV: Beyond the Sword

-- Olivia Davis (user 7): 6 games
INSERT INTO wishlist(user_id, game_id)
VALUES
    (7, 367520),  -- Hollow Knight
    (7, 1145360),  -- Hades
    (7, 1657630),  -- Slime Rancher 2
    (7, 848450),  -- Subnautica: Below Zero
    (7, 1392860),  -- Little Nightmares III
    (7, 322330);  -- Don't Starve Together

-- Jack Thompson (user 8): 6 games
INSERT INTO wishlist(user_id, game_id)
VALUES
    (8, 1145350),  -- Hades II
    (8, 2379780),  -- Balatro
    (8, 2868840),  -- Slay the Spire 2
    (8, 1337520),  -- Risk of Rain Returns
    (8, 239350),  -- Spelunky
    (8, 3265700);  -- Vampire Crawlers: The Turbo Wildcard from Vampire Survivors

-- Isabella White (user 9): 6 games
INSERT INTO wishlist(user_id, game_id)
VALUES
    (9, 367520),  -- Hollow Knight
    (9, 268910),  -- Cuphead
    (9, 1657630),  -- Slime Rancher 2
    (9, 848450),  -- Subnautica: Below Zero
    (9, 860510),  -- Little Nightmares II
    (9, 2379780);  -- Balatro

-- Ryan Harris (user 10): 6 games
INSERT INTO wishlist(user_id, game_id)
VALUES
    (10, 3058630),  -- Assetto Corsa EVO
    (10, 2483190),  -- Forza Horizon 6
    (10, 2591280),  -- F1® Manager 2024
    (10, 1203190),  -- Wreckfest 2
    (10, 3917090),  -- Assetto Corsa Rally
    (10, 1262580);  -- Need for Speed™ Payback

-- Charlotte Martin (user 11): 6 games
INSERT INTO wishlist(user_id, game_id)
VALUES
    (11, 1657630),  -- Slime Rancher 2
    (11, 860510),  -- Little Nightmares II
    (11, 848450),  -- Subnautica: Below Zero
    (11, 2379780),  -- Balatro
    (11, 268910),  -- Cuphead
    (11, 1794680);  -- Vampire Survivors

--REVIEWS
INSERT INTO reviews(user_id, game_id, comment, reccomend)
VALUES
    (1, 292030, 'Still the gold standard for open-world RPGs. The side quests have better writing than most games'' main stories.', 'liked'),  -- The Witcher 3: Wild Hunt
    (1, 1245620, 'Brutal but fair. Nothing beats finally taking down a boss you''ve been stuck on for hours.', 'liked'),  -- ELDEN RING
    (1, 105600, 'Incredible value for under ten bucks. Hundreds of hours in and I''m still finding new things.', 'liked'),  -- Terraria
    (2, 489830, 'Hundreds of hours in and I still get distracted by a random cave on the way to a quest. Mods keep it fresh.', 'liked'),  -- The Elder Scrolls V: Skyrim Special Edition
    (2, 1091500, 'Rough at launch but a great game now. Night City looks stunning and the story hit hard.', 'liked'),  -- Cyberpunk 2077
    (2, 377160, 'Settlement building is fun, but the dialogue wheel and thin RPG choices were a big step back from earlier Fallout games.', 'disliked'),  -- Fallout 4
    (3, 413150, 'So relaxing. I lost an entire weekend to farming and fishing and regret nothing.', 'liked'),  -- Stardew Valley
    (3, 504230, 'Tough, but the assist mode lets everyone enjoy the story. Beautiful soundtrack too.', 'liked'),  -- Celeste
    (3, 945360, 'Fun with friends, but random lobbies get old fast. It''s cheap, just not something I keep coming back to.', 'disliked'),  -- Among Us
    (4, 730, 'Smoother than CS:GO and the sub-tick servers feel great. Still the best competitive shooter out there.', 'liked'),  -- Counter-Strike 2
    (4, 1238840, 'The big 64-player battles feel incredible. The WW1 setting is a refreshing change from modern shooters.', 'liked'),  -- Battlefield™ 1
    (4, 1172470, 'Great gunplay and movement, but the ranked grind and cheaters wore me down.', 'disliked'),  -- Apex Legends™
    (5, 1086940, 'Every choice matters and the companions are fantastic. Easily worth full price.', 'liked'),  -- Baldur's Gate 3
    (5, 2379780, 'Started one more run and suddenly it was 3am. Dangerously addictive.', 'liked'),  -- Balatro
    (5, 1623730, 'Fun for a few hours, but it got repetitive and I hit too many bugs.', 'disliked'),  -- Palworld
    (6, 1672970, 'A solid co-op dungeon crawler for a quick session with friends, even if it''s a bit short.', 'liked'),  -- Minecraft Dungeons
    (6, 813780, 'Classic gameplay with a great visual refresh. Perfect for a long strategy session.', 'liked'),  -- Age of Empires II: Definitive Edition
    (6, 281990, 'Deep and ambitious, but the late game slows to a crawl and the pile of DLC is overwhelming.', 'disliked'),  -- Stellaris
    (7, 837470, 'Honk. Short, charming and genuinely funny. A great way to spend an evening.', 'liked'),  -- Untitled Goose Game
    (7, 860510, 'Creepy and gorgeous. The atmosphere is fantastic, though it''s over quickly.', 'liked'),  -- Little Nightmares II
    (8, 367520, 'A masterpiece. Tight controls, a haunting world and boss fights that feel earned. Best $15 I''ve spent.', 'liked'),  -- Hollow Knight
    (8, 632470, 'The writing is unreal. Every skill check feels like a different voice in your head arguing with you.', 'liked'),  -- Disco Elysium - The Final Cut
    (8, 460950, 'Stylish, fast and short in the best way. The soundtrack and the time-slowing combat are brilliant.', 'liked'),  -- Katana ZERO
    (9, 433340, 'Adorable and relaxing. I could watch the slimes bounce around for hours.', 'liked'),  -- Slime Rancher
    (9, 219740, 'Cool art style, but way too punishing for me. Kept dying on day three.', 'disliked'),  -- Don't Starve
    (10, 1551360, 'Gorgeous open world and an amazing car list. Perfect for just cruising around.', 'liked'),  -- Forza Horizon 5
    (10, 227300, 'Weirdly relaxing. Long motorway drives with a good playlist are my new favourite way to unwind.', 'liked'),  -- Euro Truck Simulator 2
    (10, 1222680, 'Fun driving, but too expensive at full price and the story is thin.', 'disliked'),  -- Need for Speed™ Heat
    (11, 1145360, 'Great combat and a story that rewards every death. Almost impossible to put down.', 'liked'),  -- Hades
    (11, 264710, 'The first time you dive past the safe zone is unforgettable. Beautiful and tense.', 'liked');  -- Subnautica

-- RECCOMEND_REVIEW
INSERT INTO reccomend_review(user_id, review_id, reccomend)
VALUES
    -- Review 1
    (2, 1, 'yes'),  -- James Murphy on Gray Man's The Witcher 3: Wild Hunt review
    (4, 1, 'no'),  -- Daniel Wilson on Gray Man's The Witcher 3: Wild Hunt review
    (9, 1, 'yes'),  -- Isabella White on Gray Man's The Witcher 3: Wild Hunt review
    (10, 1, 'yes'),  -- Ryan Harris on Gray Man's The Witcher 3: Wild Hunt review
    -- Review 2
    (2, 2, 'yes'),  -- James Murphy on Gray Man's ELDEN RING review
    (5, 2, 'yes'),  -- Sophie Taylor on Gray Man's ELDEN RING review
    (11, 2, 'yes'),  -- Charlotte Martin on Gray Man's ELDEN RING review
    -- Review 3
    (3, 3, 'yes'),  -- Emily Johnson on Gray Man's Terraria review
    (6, 3, 'yes'),  -- Michael Brown on Gray Man's Terraria review
    (7, 3, 'yes'),  -- Olivia Davis on Gray Man's Terraria review
    -- Review 4
    (6, 4, 'yes'),  -- Michael Brown on James Murphy's The Elder Scrolls V: Skyrim Special Edition review
    (7, 4, 'yes'),  -- Olivia Davis on James Murphy's The Elder Scrolls V: Skyrim Special Edition review
    (8, 4, 'yes'),  -- Jack Thompson on James Murphy's The Elder Scrolls V: Skyrim Special Edition review
    (9, 4, 'yes'),  -- Isabella White on James Murphy's The Elder Scrolls V: Skyrim Special Edition review
    (10, 4, 'yes'),  -- Ryan Harris on James Murphy's The Elder Scrolls V: Skyrim Special Edition review
    -- Review 5
    (1, 5, 'yes'),  -- Gray Man on James Murphy's Cyberpunk 2077 review
    (4, 5, 'yes'),  -- Daniel Wilson on James Murphy's Cyberpunk 2077 review
    (5, 5, 'yes'),  -- Sophie Taylor on James Murphy's Cyberpunk 2077 review
    (10, 5, 'yes'),  -- Ryan Harris on James Murphy's Cyberpunk 2077 review
    (11, 5, 'yes'),  -- Charlotte Martin on James Murphy's Cyberpunk 2077 review
    -- Review 6
    (1, 6, 'yes'),  -- Gray Man on James Murphy's Fallout 4 review
    (3, 6, 'yes'),  -- Emily Johnson on James Murphy's Fallout 4 review
    (5, 6, 'no'),  -- Sophie Taylor on James Murphy's Fallout 4 review
    (6, 6, 'no'),  -- Michael Brown on James Murphy's Fallout 4 review
    (7, 6, 'yes'),  -- Olivia Davis on James Murphy's Fallout 4 review
    -- Review 7
    (1, 7, 'yes'),  -- Gray Man on Emily Johnson's Stardew Valley review
    (5, 7, 'yes'),  -- Sophie Taylor on Emily Johnson's Stardew Valley review
    (7, 7, 'yes'),  -- Olivia Davis on Emily Johnson's Stardew Valley review
    (9, 7, 'yes'),  -- Isabella White on Emily Johnson's Stardew Valley review
    (11, 7, 'no'),  -- Charlotte Martin on Emily Johnson's Stardew Valley review
    -- Review 8
    (1, 8, 'yes'),  -- Gray Man on Emily Johnson's Celeste review
    (5, 8, 'yes'),  -- Sophie Taylor on Emily Johnson's Celeste review
    (9, 8, 'yes'),  -- Isabella White on Emily Johnson's Celeste review
    -- Review 9
    (7, 9, 'yes'),  -- Olivia Davis on Emily Johnson's Among Us review
    (9, 9, 'yes'),  -- Isabella White on Emily Johnson's Among Us review
    (11, 9, 'no'),  -- Charlotte Martin on Emily Johnson's Among Us review
    -- Review 10
    (1, 10, 'yes'),  -- Gray Man on Daniel Wilson's Counter-Strike 2 review
    (3, 10, 'yes'),  -- Emily Johnson on Daniel Wilson's Counter-Strike 2 review
    (10, 10, 'yes'),  -- Ryan Harris on Daniel Wilson's Counter-Strike 2 review
    -- Review 11
    (2, 11, 'yes'),  -- James Murphy on Daniel Wilson's Battlefield™ 1 review
    (5, 11, 'no'),  -- Sophie Taylor on Daniel Wilson's Battlefield™ 1 review
    (7, 11, 'yes'),  -- Olivia Davis on Daniel Wilson's Battlefield™ 1 review
    (8, 11, 'yes'),  -- Jack Thompson on Daniel Wilson's Battlefield™ 1 review
    (11, 11, 'yes'),  -- Charlotte Martin on Daniel Wilson's Battlefield™ 1 review
    -- Review 12
    (2, 12, 'yes'),  -- James Murphy on Daniel Wilson's Apex Legends™ review
    (3, 12, 'no'),  -- Emily Johnson on Daniel Wilson's Apex Legends™ review
    (6, 12, 'yes'),  -- Michael Brown on Daniel Wilson's Apex Legends™ review
    -- Review 13
    (2, 13, 'yes'),  -- James Murphy on Sophie Taylor's Baldur's Gate 3 review
    (4, 13, 'yes'),  -- Daniel Wilson on Sophie Taylor's Baldur's Gate 3 review
    (6, 13, 'yes'),  -- Michael Brown on Sophie Taylor's Baldur's Gate 3 review
    (9, 13, 'no'),  -- Isabella White on Sophie Taylor's Baldur's Gate 3 review
    (11, 13, 'yes'),  -- Charlotte Martin on Sophie Taylor's Baldur's Gate 3 review
    -- Review 14
    (1, 14, 'yes'),  -- Gray Man on Sophie Taylor's Balatro review
    (2, 14, 'yes'),  -- James Murphy on Sophie Taylor's Balatro review
    (8, 14, 'yes'),  -- Jack Thompson on Sophie Taylor's Balatro review
    (9, 14, 'yes'),  -- Isabella White on Sophie Taylor's Balatro review
    -- Review 15
    (2, 15, 'yes'),  -- James Murphy on Sophie Taylor's Palworld review
    (4, 15, 'no'),  -- Daniel Wilson on Sophie Taylor's Palworld review
    (7, 15, 'yes'),  -- Olivia Davis on Sophie Taylor's Palworld review
    (8, 15, 'no'),  -- Jack Thompson on Sophie Taylor's Palworld review
    (10, 15, 'yes'),  -- Ryan Harris on Sophie Taylor's Palworld review
    -- Review 16
    (1, 16, 'yes'),  -- Gray Man on Michael Brown's Minecraft Dungeons review
    (2, 16, 'no'),  -- James Murphy on Michael Brown's Minecraft Dungeons review
    (9, 16, 'no'),  -- Isabella White on Michael Brown's Minecraft Dungeons review
    (10, 16, 'yes'),  -- Ryan Harris on Michael Brown's Minecraft Dungeons review
    (11, 16, 'yes'),  -- Charlotte Martin on Michael Brown's Minecraft Dungeons review
    -- Review 17
    (2, 17, 'yes'),  -- James Murphy on Michael Brown's Age of Empires II: Definitive Edition review
    (5, 17, 'yes'),  -- Sophie Taylor on Michael Brown's Age of Empires II: Definitive Edition review
    (8, 17, 'yes'),  -- Jack Thompson on Michael Brown's Age of Empires II: Definitive Edition review
    (10, 17, 'yes'),  -- Ryan Harris on Michael Brown's Age of Empires II: Definitive Edition review
    -- Review 18
    (3, 18, 'yes'),  -- Emily Johnson on Michael Brown's Stellaris review
    (5, 18, 'no'),  -- Sophie Taylor on Michael Brown's Stellaris review
    (10, 18, 'no'),  -- Ryan Harris on Michael Brown's Stellaris review
    -- Review 19
    (3, 19, 'no'),  -- Emily Johnson on Olivia Davis's Untitled Goose Game review
    (9, 19, 'yes'),  -- Isabella White on Olivia Davis's Untitled Goose Game review
    (10, 19, 'yes'),  -- Ryan Harris on Olivia Davis's Untitled Goose Game review
    (11, 19, 'yes'),  -- Charlotte Martin on Olivia Davis's Untitled Goose Game review
    -- Review 20
    (3, 20, 'yes'),  -- Emily Johnson on Olivia Davis's Little Nightmares II review
    (4, 20, 'yes'),  -- Daniel Wilson on Olivia Davis's Little Nightmares II review
    (10, 20, 'yes'),  -- Ryan Harris on Olivia Davis's Little Nightmares II review
    -- Review 21
    (1, 21, 'yes'),  -- Gray Man on Jack Thompson's Hollow Knight review
    (3, 21, 'yes'),  -- Emily Johnson on Jack Thompson's Hollow Knight review
    (6, 21, 'no'),  -- Michael Brown on Jack Thompson's Hollow Knight review
    (10, 21, 'yes'),  -- Ryan Harris on Jack Thompson's Hollow Knight review
    (11, 21, 'no'),  -- Charlotte Martin on Jack Thompson's Hollow Knight review
    -- Review 22
    (2, 22, 'yes'),  -- James Murphy on Jack Thompson's Disco Elysium - The Final Cut review
    (6, 22, 'yes'),  -- Michael Brown on Jack Thompson's Disco Elysium - The Final Cut review
    (10, 22, 'yes'),  -- Ryan Harris on Jack Thompson's Disco Elysium - The Final Cut review
    (11, 22, 'yes'),  -- Charlotte Martin on Jack Thompson's Disco Elysium - The Final Cut review
    -- Review 23
    (1, 23, 'yes'),  -- Gray Man on Jack Thompson's Katana ZERO review
    (3, 23, 'yes'),  -- Emily Johnson on Jack Thompson's Katana ZERO review
    (4, 23, 'yes'),  -- Daniel Wilson on Jack Thompson's Katana ZERO review
    (6, 23, 'yes'),  -- Michael Brown on Jack Thompson's Katana ZERO review
    -- Review 24
    (3, 24, 'no'),  -- Emily Johnson on Isabella White's Slime Rancher review
    (7, 24, 'yes'),  -- Olivia Davis on Isabella White's Slime Rancher review
    (11, 24, 'yes'),  -- Charlotte Martin on Isabella White's Slime Rancher review
    -- Review 25
    (3, 25, 'no'),  -- Emily Johnson on Isabella White's Don't Starve review
    (6, 25, 'yes'),  -- Michael Brown on Isabella White's Don't Starve review
    (7, 25, 'yes'),  -- Olivia Davis on Isabella White's Don't Starve review
    (10, 25, 'no'),  -- Ryan Harris on Isabella White's Don't Starve review
    -- Review 26
    (1, 26, 'yes'),  -- Gray Man on Ryan Harris's Forza Horizon 5 review
    (5, 26, 'yes'),  -- Sophie Taylor on Ryan Harris's Forza Horizon 5 review
    (7, 26, 'yes'),  -- Olivia Davis on Ryan Harris's Forza Horizon 5 review
    (11, 26, 'yes'),  -- Charlotte Martin on Ryan Harris's Forza Horizon 5 review
    -- Review 27
    (5, 27, 'yes'),  -- Sophie Taylor on Ryan Harris's Euro Truck Simulator 2 review
    (9, 27, 'yes'),  -- Isabella White on Ryan Harris's Euro Truck Simulator 2 review
    (11, 27, 'yes'),  -- Charlotte Martin on Ryan Harris's Euro Truck Simulator 2 review
    -- Review 28
    (1, 28, 'yes'),  -- Gray Man on Ryan Harris's Need for Speed™ Heat review
    (3, 28, 'yes'),  -- Emily Johnson on Ryan Harris's Need for Speed™ Heat review
    (4, 28, 'yes'),  -- Daniel Wilson on Ryan Harris's Need for Speed™ Heat review
    (5, 28, 'yes'),  -- Sophie Taylor on Ryan Harris's Need for Speed™ Heat review
    (9, 28, 'yes'),  -- Isabella White on Ryan Harris's Need for Speed™ Heat review
    -- Review 29
    (1, 29, 'no'),  -- Gray Man on Charlotte Martin's Hades review
    (3, 29, 'yes'),  -- Emily Johnson on Charlotte Martin's Hades review
    (5, 29, 'no'),  -- Sophie Taylor on Charlotte Martin's Hades review
    (8, 29, 'yes'),  -- Jack Thompson on Charlotte Martin's Hades review
    (9, 29, 'no'),  -- Isabella White on Charlotte Martin's Hades review
    -- Review 30
    (1, 30, 'yes'),  -- Gray Man on Charlotte Martin's Subnautica review
    (3, 30, 'yes'),  -- Emily Johnson on Charlotte Martin's Subnautica review
    (6, 30, 'yes'),  -- Michael Brown on Charlotte Martin's Subnautica review
    (7, 30, 'no'),  -- Olivia Davis on Charlotte Martin's Subnautica review
    (9, 30, 'yes');  -- Isabella White on Charlotte Martin's Subnautica review

--FRIEND LIST
INSERT INTO friend_list(user_id, user2_id)
VALUES
    (1, 2),  -- Gray Man -> James Murphy
    (1, 4),  -- Gray Man -> Daniel Wilson
    (1, 5),  -- Gray Man -> Sophie Taylor
    (1, 8),  -- Gray Man -> Jack Thompson
    (1, 10),  -- Gray Man -> Ryan Harris
    (2, 1),  -- James Murphy -> Gray Man
    (2, 4),  -- James Murphy -> Daniel Wilson
    (2, 8),  -- James Murphy -> Jack Thompson
    (4, 1),  -- Daniel Wilson -> Gray Man
    (4, 2),  -- Daniel Wilson -> James Murphy
    (4, 5),  -- Daniel Wilson -> Sophie Taylor
    (5, 1),  -- Sophie Taylor -> Gray Man
    (5, 4),  -- Sophie Taylor -> Daniel Wilson
    (5, 8),  -- Sophie Taylor -> Jack Thompson
    (8, 1),  -- Jack Thompson -> Gray Man
    (8, 2),  -- Jack Thompson -> James Murphy
    (8, 5),  -- Jack Thompson -> Sophie Taylor
    (10, 1);  -- Ryan Harris -> Gray Man