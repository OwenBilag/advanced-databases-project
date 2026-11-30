-- Add any queries that you write against the database in this file
-- Add any stored procedures, triggers, or views as needed here

-- Test subject
INSERT INTO users(full_name, email, password, bio)
VALUES
    ('Gray Man', 'fakeemail@gmail.com', 'password', 'Having fun!')

    INSERT INTO users (
    full_name,
    email,
    password,
    bio,
    profile_picture,
    steam_wallet
)
VALUES
(
    'James Murphy',
    'james.murphy@example.com',
    'password',
    'Big fan of RPGs and open-world games.',
    'pictures/james.png',
    2500
),
(
    'Emily Johnson',
    'emily.johnson@example.com',
    'password',
    NULL,
    'pictures/default.png',
    0
),
(
    'Daniel Wilson',
    'daniel.wilson@example.com',
    'password',
    'Competitive FPS player. Mostly playing Counter-Strike.',
    'pictures/daniel.jpg',
    1500
),
(
    'Sophie Taylor',
    'sophie.taylor@example.com',
    'password',
    NULL,
    'pictures/default.png',
    5000
),
(
    'Michael Brown',
    'michael.brown@example.com',
    'password',
    'Minecraft enthusiast and occasional strategy gamer.',
    'pictures/michael.png',
    0
),
(
    'Olivia Davis',
    'olivia.davis@example.com',
    'password',
    NULL,
    'pictures/default.png',
    750
),
(
    'Jack Thompson',
    'jack.thompson@example.com',
    'password',
    'Love indie games and discovering hidden gems.',
    'pictures/jack.jpg',
    3200
),
(
    'Isabella White',
    'isabella.white@example.com',
    'password',
    NULL,
    'pictures/default.png',
    0
),
(
    'Ryan Harris',
    'ryan.harris@example.com',
    'password',
    'Mostly play racing games and simulation games.',
    'pictures/ryan.png',
    1200
),
(
    'Charlotte Martin',
    'charlotte.martin@example.com',
    'password',
    NULL,
    'pictures/default.png',
    0
);