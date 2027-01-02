"""Tester at reglene i databasen virker."""

import psycopg
import pytest

from turbuss.db import connect, create_schema


@pytest.fixture
def conn():
    """Gir hver test tomme tabeller, og rydder opp etterpå."""
    conn = connect()
    # Eget område, så testen ikke rører de vanlige tabellene dine.
    conn.execute("CREATE SCHEMA test_turbuss")
    conn.execute("SET search_path TO test_turbuss")
    create_schema(conn)
    yield conn
    conn.rollback()
    conn.close()


def test_same_email_is_rejected(conn):
    """Store og små bokstaver skal ikke lure regelen."""
    # Første kunde: skal gå bra.
    conn.execute(
        "INSERT INTO customers (domain, name, email) "
        "VALUES ('fjordbuss', 'Ola', 'ola@skole.no')"
    )
    # Andre kunde: testen består bare hvis databasen avviser den.
    with pytest.raises(psycopg.errors.UniqueViolation):
        conn.execute(
            "INSERT INTO customers (domain, name, email) "
            "VALUES ('fjordbuss', 'Ola', 'Ola@skole.no')"
        )

