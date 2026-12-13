-- РГР, крок 1. Додаємо логічне поле «хедлайнер» у таблицю виступів.
-- Потрібне для пошуку за значенням True/False.
-- Виконувати в pgAdmin 4: база festival -> Query Tool -> вставити -> F5

ALTER TABLE lineups
    ADD COLUMN is_headliner BOOLEAN NOT NULL DEFAULT false;

-- Позначаємо хедлайнерами тих, хто виступає на головних сценах
UPDATE lineups
SET is_headliner = true
WHERE stage_name IN ('Main Stage', 'Головна сцена');

-- Перевірка
SELECT * FROM lineups ORDER BY id;
