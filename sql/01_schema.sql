CREATE TABLE accidents

(
    id                INTEGER PRIMARY KEY AUTOINCREMENT,
    severity          INTEGER,
    state             TEXT,
    city              TEXT,
    start_time        TEXT,
    end_time          TEXT,
    latitude          REAL,
    longitude         REAL,
    temperature       REAL,
    humidity          REAL,
    visibility        REAL,
    wind_speed        REAL,
    weather_condition TEXT
);

select * from accidents limit 10;
select count(*) as total_accidents from accidents;

