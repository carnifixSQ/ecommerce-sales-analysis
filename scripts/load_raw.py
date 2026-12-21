"""Load the UCI Online Retail Excel file into PostgreSQL.

The source file is .xlsx, so the load goes through pandas and COPY.
Connection settings come from environment variables:

    PGHOST      default: 127.0.0.1
    PGPORT      default: 5432
    PGDATABASE  default: ecommerce
    PGUSER      default: postgres
    PGPASSWORD  required
"""

from __future__ import annotations

import os
from io import StringIO
from pathlib import Path

import pandas as pd
import psycopg2

ROOT = Path(__file__).resolve().parents[1]
EXCEL_PATH = ROOT / "data" / "Online Retail.xlsx"
SCHEMA_PATH = ROOT / "sql" / "00_schema.sql"

COLUMN_MAP = {
    "InvoiceNo": "invoice_no",
    "StockCode": "stock_code",
    "Description": "description",
    "Quantity": "quantity",
    "InvoiceDate": "invoice_date",
    "UnitPrice": "unit_price",
    "CustomerID": "customer_id",
    "Country": "country",
}


def connect():
    password = os.environ.get("PGPASSWORD")
    if not password:
        raise SystemExit("Set PGPASSWORD before loading the data.")

    return psycopg2.connect(
        host=os.environ.get("PGHOST", "127.0.0.1"),
        port=os.environ.get("PGPORT", "5432"),
        dbname=os.environ.get("PGDATABASE", "ecommerce"),
        user=os.environ.get("PGUSER", "postgres"),
        password=password,
    )


def read_excel() -> pd.DataFrame:
    df = pd.read_excel(
        EXCEL_PATH,
        dtype={"InvoiceNo": str, "StockCode": str, "Country": str},
    )
    df = df.rename(columns=COLUMN_MAP)
    df["invoice_no"] = df["invoice_no"].astype(str)
    df["stock_code"] = df["stock_code"].astype(str)
    df["customer_id"] = df["customer_id"].astype("Int64")
    return df[list(COLUMN_MAP.values())]


def copy_frame(cur, table: str, df: pd.DataFrame) -> None:
    buffer = StringIO()
    df.to_csv(buffer, index=False, header=False, na_rep="\\N")
    buffer.seek(0)
    cur.copy_expert(
        f"COPY public.{table} FROM STDIN WITH (FORMAT CSV, NULL '\\N')",
        buffer,
    )


def main() -> None:
    if not EXCEL_PATH.exists():
        raise SystemExit(f"Excel file not found: {EXCEL_PATH}")

    print(f"Reading {EXCEL_PATH.name} ...")
    df = read_excel()
    print(f"Excel rows: {len(df):,}")

    schema_sql = SCHEMA_PATH.read_text(encoding="utf-8")

    with connect() as conn:
        with conn.cursor() as cur:
            cur.execute(schema_sql)
            cur.execute("TRUNCATE public.online_retail;")
            copy_frame(cur, "online_retail", df)
            cur.execute("SELECT COUNT(*) FROM public.online_retail;")
            loaded = cur.fetchone()[0]
        conn.commit()

    print(f"Loaded public.online_retail: {loaded:,} rows")
    if loaded != len(df):
        raise SystemExit("Row count after COPY does not match the Excel file.")


if __name__ == "__main__":
    main()
