-- HomeBudget
-- Incremental receipts ETL
--
-- Purpose:
-- Insert new receipts from staging into the target table.
-- Existing receipts are not modified.
--
-- Prerequisites:
-- 1. Staging data has been refreshed.
-- 2. Source data validation has passed.
-- 3. All store names exist in public.stores.
--
-- Idempotency:
-- NOT EXISTS excludes previously imported receipts.
-- ON CONFLICT protects against duplicate receipt codes.
--
-- Transaction management:
-- COMMIT or ROLLBACK must be performed manually
-- after post-insert validation.

INSERT INTO public.receipts (
    receipt_code,
    receipt_date,
    store_id,
    total_cents,
    expense_group,
    expense_type,
    source_file,
    notes
)
SELECT
    sr.receipt_code,
    CAST(sr.receipt_date AS DATE),
    s.id,
    CAST(
        CAST(REPLACE(sr.total_eur, ',', '.') AS NUMERIC)
        * 100 AS INTEGER
    ),
    sr.expense_group,
    sr.expense_type,
    NULLIF(sr.source_file, ''),
    NULLIF(sr.notes, '')
FROM staging.receipts_raw AS sr
INNER JOIN public.stores AS s
    ON sr.store_name = s.name
WHERE NULLIF(TRIM(sr.receipt_code), '') IS NOT NULL
    AND NOT EXISTS (
        SELECT 1
        FROM public.receipts AS r
        WHERE r.receipt_code = sr.receipt_code
    )
ON CONFLICT (receipt_code) DO NOTHING
RETURNING
    id,
    receipt_code,
    receipt_date,
    store_id,
    total_cents / 100.0 AS total_eur;