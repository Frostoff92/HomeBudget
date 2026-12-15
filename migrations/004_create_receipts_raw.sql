CREATE TABLE staging.receipts_raw (
    raw_id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    receipt_code TEXT,
    receipt_date TEXT,
    store_name TEXT,
    total_eur TEXT,
    expense_group TEXT,
    expense_type TEXT,
    source_file TEXT,
    notes TEXT
);
