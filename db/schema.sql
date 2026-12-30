create extension if not exists btree_gist;

CREATE TABLE cities(
    id integer generated always as identity PRIMARY KEY,
    name text not null unique 
);

CREATE TABLE branches(
    id integer generated always as identity PRIMARY KEY,
    city_id integer not null references cities(id),
    name text not null,
    unique (city_id, name)
);

create table car_models (
  id   integer generated always as identity primary key,
  make text not null,
  name text not null,
  type text not null check (type in ('hatchback', 'sedan', 'suv')),
  unique (make, name)
);

create table variants (
  id               integer generated always as identity primary key,
  model_id         integer not null references car_models (id),
  transmission     text not null check (transmission in ('manual', 'automatic')),
  fuel             text not null check (fuel in ('petrol', 'diesel', 'cng', 'electric')),
  seats            integer not null check (seats in (5, 6, 7)),
  daily_rate_paise integer not null check (daily_rate_paise > 0),
  deposit_paise    integer not null check (deposit_paise >= 0),
  unique (model_id, transmission, fuel, seats)
);

create table cars (
  id                  integer generated always as identity primary key,
  variant_id          integer not null references variants (id),
  branch_id           integer not null references branches (id),
  registration_number text not null unique,
  status              text not null default 'ready'
    check (status in ('ready', 'with_customer', 'preparing', 'in_service', 'retired'))
);

create table customers (
    id                  integer generated always as identity primary key,
    full_name           text not null,
    email               text not null unique,
    phone               text not null check(phone ~ '^\+[1-9][0-9]{7,14}$'),
    licence_number      text not null,
    licence_expires_on  date not null,
    licence_verified    boolean not null default false
);

create table bookings(
    id            integer generated always as identity primary key,
    customer_id   integer not null references customers (id),
    branch_id     integer not null references branches (id),
    variant_id    integer not null references variants (id),
    car_id        integer not null references cars (id),
    starts_at     timestamptz not null,
    ends_at       timestamptz not null,
    blocked_until timestamptz not null,
    status        text not null default 'held'
        check (status in ('held', 'confirmed', 'picked_up', 'returned', 'cancelled', 'expired', 'no_show')),
    rental_paise  integer not null check (rental_paise > 0),
    deposit_paise integer not null check (deposit_paise >= 0),
    created_at    timestamptz not null default now(),
    check (ends_at > starts_at),
    check (blocked_until >= ends_at),
    constraint bookings_no_overlap exclude using gist (
        car_id with =,
        tstzrange(starts_at, blocked_until) with &&
    ) where (status in ('held', 'confirmed', 'picked_up'))
);

create table extras (
    id                  integer generated always as identity primary key,
    name                text not null unique,
    daily_rate_paise    integer not null check(daily_rate_paise>0)
);

create table booking_extras (
  booking_id   integer not null references bookings (id),
  extra_id     integer not null references extras (id),
  amount_paise integer not null check (amount_paise > 0),
  primary key (booking_id, extra_id)
);
