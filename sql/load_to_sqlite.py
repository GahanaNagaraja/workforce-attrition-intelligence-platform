"""
load_to_sqlite.py
-----------------
Loads the IBM HR processed CSV into a local SQLite database
so you can run all SQL queries directly in DB Browser for SQLite,
DBeaver, or any SQL client.

Run: python load_to_sqlite.py
"""

import pandas as pd
import sqlite3
import os

# ── Paths ──────────────────────────────────────────────────────────────────
CSV_PATH = os.path.join(os.path.dirname(__file__), '..', 'data', 'ibm_hr_processed.csv')
DB_PATH  = os.path.join(os.path.dirname(__file__), '..', 'data', 'hr_analytics.db')

# ── Load CSV ────────────────────────────────────────────────────────────────
print(f'Loading: {CSV_PATH}')
df = pd.read_csv(CSV_PATH)
print(f'Rows: {df.shape[0]} | Columns: {df.shape[1]}')

# ── Write to SQLite ─────────────────────────────────────────────────────────
conn = sqlite3.connect(DB_PATH)
df.to_sql('hr_employees', conn, if_exists='replace', index=False)
conn.close()

print(f'\n✅ Database created: {DB_PATH}')
print('   Table: hr_employees')
