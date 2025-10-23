from __future__ import annotations
import os
from sqlalchemy import create_engine, text

def get_engine():
    url = os.getenv("DATABASE_URL", "postgresql+psycopg://ds:ds@localhost:5432/dsdb")
    return create_engine(url, future=True)

def ping_db() -> bool:
    try:
        with get_engine().connect() as conn:
            conn.execute(text("SELECT 1;"))
        return True
    except Exception:
        return False
