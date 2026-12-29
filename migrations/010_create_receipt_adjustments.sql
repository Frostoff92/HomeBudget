CREATE TABLE public.receipt_adjustments (
    id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    adjustment_code TEXT NOT NULL UNIQUE
        CHECK (TRIM(adjustment_code) <> ''),
    receipt_id INTEGER NOT NULL,
    adjustment_type TEXT NOT NULL
        CHECK (TRIM(adjustment_type) <> ''),
    description TEXT NOT NULL
        CHECK (TRIM(description) <> ''),
    amount_cents INTEGER NOT NULL
        CHECK (amount_cents <> 0),
    status TEXT NOT NULL DEFAULT 'review'
        CHECK (status IN ('review', 'verified')),
    notes TEXT,

    UNIQUE (id, receipt_id),

    FOREIGN KEY (receipt_id)
        REFERENCES public.receipts(id)
        ON DELETE RESTRICT
);
