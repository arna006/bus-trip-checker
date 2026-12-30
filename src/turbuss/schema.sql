Create Table garages (
    id INTEGER PRIMARY KEY,
    domain TEXT NOT NULL,
    name TEXT NOT NULL,
) STRICT;


Create TABLE customers (
    id INTEGER PRIMARY KEY,
    domain TEXT NOT NULL,
    name TEXT NOT NULL,
    email TEXT NOT NULL COLLATE NOCASE CHECK (email = trim(email)),
    phone TEXT,
    address TEXT, 
    UNIQUE (domain, email),
) Strict;


Create TABLE vehicles (
    id INTEGER PRIMARY KEY,
    domain TEXT NOT NULL,
    license_plate TEXT NOT NULL COLLATE NOCASE CHECK (license_plate = trim(license_plate)),
    number_of_seats INTEGER NOT NULL CHECK (number_of_seats > 0),
    UNIQUE (domain, license_plate),

) Strict;

Create TABLE employees (
    id INTEGER PRIMARY KEY,
    domain TEXT NOT NULL,
    first_name TEXT NOT NULL,
    last_name TEXT NOT NULL,
    email TEXT NOT NULL COLLATE NOCASE CHECK (email = trim(email)),
    phone TEXT,
    active integer NOT NULL CHECK (active IN (0, 1)),
    UNIQUE (domain, email)
) Strict;

CREATE TABLE requests (
    id INTEGER PRIMARY KEY,
    domain TEXT NOT NULL,
    customer_id INTEGER NOT NULL REFERENCES customers(id),
    pax INTEGER NOT NULL CHECK (pax > 0),
    departure_date TEXT NOT NULL CHECK (departure_date IS date(departure_date)),
    departure_time TEXT NOT NULL CHECK (departure_time IS strftime('%H:%M', departure_time))

) STRICT;

Create TABLE orders (
    id INTEGER PRIMARY KEY,
    domain TEXT NOT NULL,
    request_id INTEGER NOT NULL REFERENCES requests(id),
    customer_id INTEGER NOT NULL REFERENCES customers(id),
    status TEXT NOT NULL CHECK (status IN ('Draft', 'Sent to customer', 'Accepted by customer', 'Active order'))

) Strict;

Create TABLE trips (
    id INTEGER PRIMARY KEY,
    domain TEXT NOT NULL,
    order_id INTEGER NOT NULL REFERENCES orders(id),
    garage_id INTEGER NOT NULL REFERENCES garages(id),
    vehicle_id INTEGER REFERENCES vehicles(id),
    driver_id INTEGER REFERENCES employees(id)
    start_utc TEXT NOT NULL CHECK (start_utc IS strftime('%Y-%m-%dT%H:%MZ', start_utc)),
    end_utc   TEXT NOT NULL CHECK (end_utc IS strftime('%Y-%m-%dT%H:%MZ', end_utc)),
    pax INTEGER NOT NULL CHECK (pax > 0),
    price_core Integer NOT NULL CHECK (price_ore >= 0),

    CHECK (end_utc > start_utc)

) STRICT;