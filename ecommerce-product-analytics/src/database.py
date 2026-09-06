import os
from pathlib import Path

from dotenv import load_dotenv
from sqlalchemy import create_engine, text
from sqlalchemy.engine import URL

BASE_DIR = Path(__file__).resolve().parents[1]
ENV_PATH = BASE_DIR / ".env"

load_dotenv(ENV_PATH)

DATABASE_URL = URL.create(
    drivername="postgresql+psycopg",
    username=os.getenv("DB_USER"),
    password=os.getenv("DB_PASSWORD"),
    host=os.getenv("DB_HOST"),
    port=int(os.getenv("DB_PORT", "5432")),
    database=os.getenv("DB_NAME"),
)

engine = create_engine(DATABASE_URL)

def test_connection():
    try:
        with engine.connect() as connection:
            result = connection.execute(
                text(
                    """ SELECT 
                            current_database() AS database_name,
                            current_user AS user_name;
                         
                    """
                )
            )

            row = result.fetchone()
            print("PostgreSQL connection successful!")
            print(f"Database: {row.database_name}")
            print(f"User: {row.user_name}")

    except Exception as error:
        print("PostgreSQL connection failed.")
        print(f"Error: {error}")

if __name__== "__main__":
    test_connection()