import os
import requests
import psycopg2
from psycopg2.extras import execute_values
from dotenv import load_dotenv

load_dotenv()

EIA_API_KEY = os.getenv("EIA_API_KEY")
if not EIA_API_KEY:
    raise SystemExit("Missing EIA_API_KEY in .env")

DB_HOST = os.getenv("DB_HOST", "localhost")
DB_PORT = int(os.getenv("DB_PORT", "5432"))
DB_NAME = os.getenv("DB_NAME", "energy")
DB_USER = os.getenv("DB_USER", "energy_user")
DB_PASSWORD = os.getenv("DB_PASSWORD")

BASE_URL = "https://api.eia.gov/v2/electricity/retail-sales/data"

def fetch_page(offset: int, length: int = 5000):
    # Pull ALL states/sectors for monthly price; page through with offset/length
    params = {
        "api_key": EIA_API_KEY,
        "frequency": "monthly",
        "data[]": "price",
        "start": "2010-01",
        # Keep results deterministic
        "sort[0][column]": "period",
        "sort[0][direction]": "asc",
        "offset": offset,
        "length": length,
    }
    r = requests.get(BASE_URL, params=params, timeout=60)
    r.raise_for_status()
    payload = r.json()
    return payload

def upsert_rows(conn, rows):
    # rows: list of tuples (period, stateid, sectorid, price)
    sql = """
        INSERT INTO staging.eia_retail_sales_monthly
            (period, stateid, sectorid, price_cents_per_kwh)
        VALUES %s
        ON CONFLICT (period, stateid, sectorid)
        DO UPDATE SET
            price_cents_per_kwh = EXCLUDED.price_cents_per_kwh,
            updated_at = NOW();
    """
    with conn.cursor() as cur:
        execute_values(cur, sql, rows, page_size=5000)

def main():
    conn = psycopg2.connect(
        host=DB_HOST, port=DB_PORT, dbname=DB_NAME, user=DB_USER, password=DB_PASSWORD
    )
    conn.autocommit = False

    offset = 0
    length = 5000
    total = None

    try:
        while True:
            payload = fetch_page(offset=offset, length=length)
            response = payload.get("response", {})
            data = response.get("data", [])
            if total is None:
                total_raw = response.get("total")
                total = int(total_raw) if total_raw is not None else None
                print(f"Total rows available: {total}")

            if not data:
                print("No more data returned; stopping.")
                break

            rows = []
            for row in data:
                # EIA returns keys like: period, stateid, sectorid, price
                period = row.get("period")
                stateid = row.get("stateid")
                sectorid = row.get("sectorid")
                price = row.get("price")
                if period and stateid and sectorid:
                    rows.append((period, stateid, sectorid, price))

            upsert_rows(conn, rows)
            conn.commit()

            offset += length
            print(f"Loaded rows up to offset {offset} (last batch size {len(rows)})")

            if total is not None and offset >= total:
                print("Reached total; done.")
                break

    finally:
        conn.close()

if __name__ == "__main__":
    main()
