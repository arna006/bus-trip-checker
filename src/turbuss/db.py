"""Kobler programmet til databasen."""

import os                               # leser miljøvariabler
from importlib.resources import files   # finner filer inne i pakken vår

import psycopg                          # snakker med PostgreSQL

# Adressen til databasen fra compose.yaml:
# postgresql://bruker:passord@maskin:port/database
DEFAULT_URL = "postgresql://turbuss:turbuss@localhost:5432/turbuss"


def connect():
    """Åpner en tilkobling til databasen."""
    # Bruk DATABASE_URL hvis den er satt, ellers adressen over.
    url = os.environ.get("DATABASE_URL", DEFAULT_URL)
    return psycopg.connect(url)


def create_schema(conn):
    """Lager alle tabellene fra schema.sql."""
    # Les hele SQL-filen inn som tekst.
    sql = files("turbuss").joinpath("schema.sql").read_text(encoding="utf-8")
    # Send teksten til databasen, som kjører den.
    conn.execute(sql)