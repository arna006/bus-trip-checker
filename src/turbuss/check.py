"""Finner feil i dataene."""


def find_double_booked_vehicles(conn):
    """Finner busser som står på to turer samtidig."""
    return conn.execute("""
        SELECT vehicles.license_plate, a.id, b.id
        FROM trips AS a
        JOIN trips AS b
          ON a.vehicle_id = b.vehicle_id
         AND a.id < b.id
        JOIN vehicles ON vehicles.id = a.vehicle_id
        WHERE a.start_at < b.end_at
          AND b.start_at < a.end_at
    """).fetchall()


def check(conn):
    """Skriver ut en rapport over feilene."""
    for license_plate, first_trip, second_trip in find_double_booked_vehicles(conn):
        print(f"Buss {license_plate} er dobbeltbooket: tur {first_trip} og tur {second_trip}")