-- Lager tabellene og reglene.

CREATE TABLE garages (
    id      INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    domain  TEXT NOT NULL,
    name    TEXT NOT NULL
);

CREATE TABLE customers (
    id       INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    domain   TEXT NOT NULL,
    name     TEXT NOT NULL,
    email    TEXT NOT NULL CHECK (email = trim(email)),
    phone    TEXT,
    address  TEXT
);
CREATE UNIQUE INDEX customers_email_unique ON customers (domain, lower(email));

CREATE TABLE vehicles (
    id               INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    domain           TEXT NOT NULL,
    license_plate    TEXT NOT NULL CHECK (license_plate = trim(license_plate)),
    number_of_seats  INTEGER NOT NULL CHECK (number_of_seats > 0)
);
CREATE UNIQUE INDEX vehicles_license_plate_unique ON vehicles (domain, lower(license_plate));

CREATE TABLE employees (
    id          INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    domain      TEXT NOT NULL,
    first_name  TEXT NOT NULL,
    last_name   TEXT NOT NULL,
    email       TEXT NOT NULL CHECK (email = trim(email)),
    phone       TEXT,
    active      BOOLEAN NOT NULL
);
CREATE UNIQUE INDEX employees_email_unique ON employees (domain, lower(email));

CREATE TABLE requests (
    id              INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    domain          TEXT NOT NULL,
    customer_id     INTEGER NOT NULL REFERENCES customers(id),
    pax             INTEGER NOT NULL CHECK (pax > 0),
    departure_date  DATE NOT NULL,
    departure_time  TIME NOT NULL
);

CREATE TABLE orders (
    id           INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    domain       TEXT NOT NULL,
    request_id   INTEGER NOT NULL REFERENCES requests(id),
    customer_id  INTEGER NOT NULL REFERENCES customers(id),
    status       TEXT NOT NULL CHECK (status IN ('Draft', 'Sent to customer', 'Accepted by customer', 'Active order'))
);

CREATE TABLE trips (
    id          INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    domain      TEXT NOT NULL,
    order_id    INTEGER NOT NULL REFERENCES orders(id),
    garage_id   INTEGER NOT NULL REFERENCES garages(id),
    vehicle_id  INTEGER REFERENCES vehicles(id),
    driver_id   INTEGER REFERENCES employees(id),
    start_at    TIMESTAMPTZ NOT NULL,
    end_at      TIMESTAMPTZ NOT NULL,
    pax         INTEGER NOT NULL CHECK (pax > 0),
    price       NUMERIC(10, 2) NOT NULL CHECK (price >= 0),
    CHECK (end_at > start_at)
);