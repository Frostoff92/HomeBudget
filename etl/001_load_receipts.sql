select 
	count(*) as total_receipts,
	count(distinct r.receipt_code) as unique_receipts,
	SUM(r.total_cents) as sum_cents,
	SUM(r.total_cents) / 100.0 as sum_eur
from public.receipts r;


INSERT INTO public.receipts (
    store_id,
    receipt_code,
    receipt_date,
    total_cents,
    expense_group,
    expense_type,
    source_file,
    notes
)
SELECT
    s.id,
    rr.receipt_code,
    CAST(rr.receipt_date AS DATE),
    CAST(
        CAST(
            REPLACE(rr.total_eur, ',', '.') AS NUMERIC
        ) * 100 AS INTEGER
    ),
    rr.expense_group,
    rr.expense_type,
    rr.source_file,
    rr.notes
FROM staging.receipts_raw AS rr
INNER JOIN public.stores AS s
    ON rr.store_name = s.name
WHERE rr.receipt_code IS NOT NULL
ORDER BY rr.raw_id;


SELECT
    rr.receipt_code,
    r.id AS target_id
FROM staging.receipts_raw AS rr
LEFT JOIN public.receipts AS r
    ON rr.receipt_code = r.receipt_code
LEFT JOIN public.stores AS s
    ON rr.store_name = s.name
WHERE rr.receipt_code IS NOT NULL
    AND (
        r.id IS NULL
        OR r.store_id IS DISTINCT FROM s.id
        OR r.receipt_date IS DISTINCT FROM
            CAST(rr.receipt_date AS DATE)
        OR r.total_cents IS DISTINCT FROM
            CAST(
                CAST(
                    REPLACE(rr.total_eur, ',', '.')
                    AS NUMERIC
                ) * 100 AS INTEGER
            )
        OR r.expense_group IS DISTINCT FROM rr.expense_group
        OR r.expense_type IS DISTINCT FROM rr.expense_type
        OR r.source_file IS DISTINCT FROM rr.source_file
        OR r.notes IS DISTINCT FROM rr.notes
    );