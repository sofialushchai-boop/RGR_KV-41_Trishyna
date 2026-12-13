-- РГР, пошукові запити. У програмі значення %(...)s передаються параметрами psycopg.
-- Для перевірки в pgAdmin замініть %(...)s на конкретні значення.

-- 1. Виступи за жанром (LIKE), гонораром (діапазон) і хедлайнером (True/False)
SELECT f.title AS festival, a.name AS artist, a.genre,
       l.stage_name, l.fee_amount, l.is_headliner
FROM lineups l
JOIN artists a ON a.id = l.artist_id
JOIN festivals f ON f.id = l.festival_id
WHERE a.genre ILIKE %(genre)s
  AND l.fee_amount BETWEEN %(fee_min)s AND %(fee_max)s
  AND l.is_headliner = %(headliner)s
ORDER BY l.fee_amount DESC
LIMIT 20;

-- 2. Фестивалі за містом (LIKE) і датою (діапазон), GROUP BY + HAVING
SELECT f.title AS festival, f.city, f.event_date, o.company_name AS organizer,
       COUNT(l.id) AS performances, SUM(l.fee_amount) AS total_fees
FROM festivals f
JOIN organizers o ON o.id = f.organizer_id
JOIN lineups l ON l.festival_id = f.id
WHERE f.city ILIKE %(city)s
  AND f.event_date BETWEEN %(date_from)s AND %(date_to)s
GROUP BY f.id, f.title, f.city, f.event_date, o.company_name
HAVING COUNT(l.id) >= %(min_count)s
ORDER BY total_fees DESC
LIMIT 20;

-- 3. Витрати організаторів: назва (LIKE), дата (діапазон), хедлайнер (True/False), GROUP BY
SELECT o.company_name AS organizer,
       COUNT(DISTINCT f.id) AS festivals,
       COUNT(l.id) AS performances,
       SUM(l.fee_amount) AS total_fees,
       ROUND(AVG(l.fee_amount), 2) AS avg_fee
FROM organizers o
JOIN festivals f ON f.organizer_id = o.id
JOIN lineups l ON l.festival_id = f.id
WHERE o.company_name ILIKE %(name)s
  AND f.event_date BETWEEN %(date_from)s AND %(date_to)s
  AND l.is_headliner = %(headliner)s
GROUP BY o.id, o.company_name
ORDER BY total_fees DESC
LIMIT 20;
