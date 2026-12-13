-- Створення таблиць бази «Музичний фестиваль» (з ЛР1). Виконати першим у порожній базі festival.
CREATE TABLE organizers (
    id             SERIAL       PRIMARY KEY,
    company_name   VARCHAR(100) NOT NULL,
    contact_email  VARCHAR(100) NOT NULL UNIQUE
);

CREATE TABLE festivals (
    id             SERIAL       PRIMARY KEY,
    title          VARCHAR(100) NOT NULL,
    city           VARCHAR(50)  NOT NULL,
    event_date     DATE         NOT NULL,
    organizer_id   INTEGER      NOT NULL
                   REFERENCES organizers (id) ON DELETE RESTRICT
);

CREATE TABLE artists (
    id             SERIAL       PRIMARY KEY,
    name           VARCHAR(100) NOT NULL,
    genre          VARCHAR(50)  NOT NULL,
    country        VARCHAR(50)  NOT NULL
);

-- Асоціативна таблиця «Виступ»: зв'язок M:N між фестивалями та артистами
CREATE TABLE lineups (
    id             SERIAL        PRIMARY KEY,
    festival_id    INTEGER       NOT NULL
                   REFERENCES festivals (id) ON DELETE CASCADE,
    artist_id      INTEGER       NOT NULL
                   REFERENCES artists (id) ON DELETE RESTRICT,
    stage_name     VARCHAR(50)   NOT NULL,
    fee_amount     NUMERIC(10,2) NOT NULL CHECK (fee_amount >= 0),
    CONSTRAINT uq_lineup_festival_artist UNIQUE (festival_id, artist_id)
);

