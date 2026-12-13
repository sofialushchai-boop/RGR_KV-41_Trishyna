-- РГР, генерація випадкових даних (ті самі запити, що виконує програма).
-- У програмі кількість записів n вводить користувач і передається параметром %(n)s.
-- Тут для прикладу підставлено конкретні числа. Порядок важливий через зовнішні ключі.

-- organizers: 100 записів
INSERT INTO organizers (company_name, contact_email)
SELECT
    (ARRAY['Sound', 'Music', 'Live', 'Stage', 'Beat', 'Wave', 'Star', 'Fest'])[1 + floor(random() * 8)::int]
        || ' ' ||
    (ARRAY['Agency', 'Events', 'Group', 'Production', 'Company', 'Team'])[1 + floor(random() * 6)::int]
        || ' ' || g,
    'org' || g || '_' || substr(md5(random()::text), 1, 8) || '@'
        || (ARRAY['gmail.com', 'ukr.net', 'music.ua', 'events.com'])[1 + floor(random() * 4)::int]
FROM generate_series(1, 100) AS g;

-- festivals: 1000 записів
INSERT INTO festivals (title, city, event_date, organizer_id)
SELECT
    (ARRAY['Summer', 'Autumn', 'Winter', 'Spring', 'Night', 'Sun', 'Sea', 'Rock'])[1 + floor(random() * 8)::int]
        || ' ' ||
    (ARRAY['Sound', 'Beats', 'Fest', 'Vibes', 'Days', 'Music'])[1 + floor(random() * 6)::int]
        || ' ' || g,
    (ARRAY['Київ', 'Львів', 'Одеса', 'Дніпро', 'Харків', 'Ужгород', 'Луцьк', 'Полтава'])[1 + floor(random() * 8)::int],
    DATE '2020-01-01' + floor(random() * 2557)::int,
    ids.arr[1 + floor(random() * array_length(ids.arr, 1))::int]
FROM generate_series(1, 1000) AS g,
     (SELECT array_agg(id) AS arr FROM organizers) AS ids;

-- artists: 100000 записів
INSERT INTO artists (name, genre, country)
SELECT
    (ARRAY['Blue', 'Red', 'Wild', 'Silent', 'Golden', 'Dark', 'Neon', 'Little'])[1 + floor(random() * 8)::int]
        || ' ' ||
    (ARRAY['Foxes', 'Birds', 'Lights', 'Rivers', 'Waves', 'Hearts', 'Stones'])[1 + floor(random() * 7)::int]
        || ' ' || g,
    (ARRAY['Rock', 'Pop', 'Jazz', 'Indie', 'Electronic', 'Folk', 'Hip-hop', 'Metal'])[1 + floor(random() * 8)::int],
    (ARRAY['Україна', 'Польща', 'США', 'Велика Британія', 'Німеччина', 'Франція'])[1 + floor(random() * 6)::int]
FROM generate_series(1, 100000) AS g;

-- lineups: 100000 записів
INSERT INTO lineups (festival_id, artist_id, stage_name, fee_amount, is_headliner)
SELECT
    f.arr[1 + floor(random() * array_length(f.arr, 1))::int],
    a.arr[1 + floor(random() * array_length(a.arr, 1))::int],
    (ARRAY['Main Stage', 'Club Stage', 'Open Air', 'Jazz Hall', 'Arena Stage'])[1 + floor(random() * 5)::int],
    round((1000 + random() * 499000)::numeric, 2),
    random() < 0.2
FROM generate_series(1, 100000) AS g,
     (SELECT array_agg(id) AS arr FROM festivals) AS f,
     (SELECT array_agg(id) AS arr FROM artists) AS a
ON CONFLICT (festival_id, artist_id) DO NOTHING;

-- Перевірка кількості
SELECT 'organizers' AS t, COUNT(*) FROM organizers UNION ALL
SELECT 'festivals', COUNT(*) FROM festivals UNION ALL
SELECT 'artists', COUNT(*) FROM artists UNION ALL
SELECT 'lineups', COUNT(*) FROM lineups;
