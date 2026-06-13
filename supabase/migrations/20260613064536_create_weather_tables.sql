-- Synced current-state table
create table cities (
  city_id      bigint primary key,
  name         text not null,
  country      text,
  lat          double precision,
  lon          double precision,
  temp         double precision,
  feels_like   double precision,
  humidity     integer,
  conditions   text,
  description  text,
  wind_speed   double precision,
  weather_at   timestamptz,
  updated_at   timestamptz default now()
);

-- Append-only history table
create table readings (
  id          bigserial primary key,
  city_id     bigint references cities(city_id),
  temp        double precision,
  feels_like  double precision,
  humidity    integer,
  conditions  text,
  wind_speed  double precision,
  weather_at  timestamptz,
  recorded_at timestamptz default now()
);