"""Fyller databasen med eksempeldata."""

DOMAIN = "fjordbuss"


def seed(conn):
    """Legger inn et lite busselskap med én vanlig tur."""
    conn.execute(
        "TRUNCATE garages, customers, vehicles, employees, requests, orders, trips "
        "RESTART IDENTITY"
    )

    garage_id = conn.execute(
        "INSERT INTO garages (domain, name) VALUES (%s, %s) RETURNING id",
        (DOMAIN, "Alnabru"),
    ).fetchone()[0]

    vehicle_id = conn.execute(
        "INSERT INTO vehicles (domain, license_plate, number_of_seats) "
        "VALUES (%s, %s, %s) RETURNING id",
        (DOMAIN, "AB12345", 50),
    ).fetchone()[0]

    customer_id = conn.execute(
        "INSERT INTO customers (domain, name, email) "
        "VALUES (%s, %s, %s) RETURNING id",
        (DOMAIN, "Nordby skole", "post@nordbyskole.example"),
    ).fetchone()[0]

    driver_id = conn.execute(
        "INSERT INTO employees (domain, first_name, last_name, email, active) "
        "VALUES (%s, %s, %s, %s, %s) RETURNING id",
        (DOMAIN, "Mari", "Hansen", "mari.hansen@fjordbuss.example", True),
    ).fetchone()[0]

    request_id = conn.execute(
        "INSERT INTO requests (domain, customer_id, pax, departure_date, departure_time) "
        "VALUES (%s, %s, %s, %s, %s) RETURNING id",
        (DOMAIN, customer_id, 45, "2027-03-15", "08:00"),
    ).fetchone()[0]

    order_id = conn.execute(
        "INSERT INTO orders (domain, request_id, customer_id, status) "
        "VALUES (%s, %s, %s, %s) RETURNING id",
        (DOMAIN, request_id, customer_id, "Active order"),
    ).fetchone()[0]

    conn.execute(
        "INSERT INTO trips (domain, order_id, garage_id, vehicle_id, driver_id, "
        "start_at, end_at, pax, price) "
        "VALUES (%s, %s, %s, %s, %s, %s, %s, %s, %s)",
        (
            DOMAIN, order_id, garage_id, vehicle_id, driver_id,
            "2027-03-15 08:00+01:00", "2027-03-15 12:00+01:00", 45, 8500,
        ),
    )

    second_driver_id = conn.execute(
        "INSERT INTO employees (domain, first_name, last_name, email, active) "
        "VALUES (%s, %s, %s, %s, %s) RETURNING id",
        (DOMAIN, "Jonas", "Berg", "jonas.berg@fjordbuss.example", True),
    ).fetchone()[0]

        # Feil 1: bussen er allerede på tur kl. 08-12.

    conn.execute(

        "INSERT INTO trips (domain, order_id, garage_id, vehicle_id, driver_id, "
        "start_at, end_at, pax, price) "
        "VALUES (%s, %s, %s, %s, %s, %s, %s, %s, %s)",
        (
            DOMAIN, order_id, garage_id, vehicle_id, second_driver_id,
            "2027-03-15 10:00+01:00", "2027-03-15 14:00+01:00", 45, 8500,
        ),
    )