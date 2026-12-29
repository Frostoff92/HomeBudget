CREATE TABLE public.receipt_items (
    id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    item_code TEXT NOT NULL UNIQUE
        CHECK (TRIM(item_code) <> ''),
    receipt_id INTEGER NOT NULL,
    product_id INTEGER,
    unit_id INTEGER NOT NULL,
    raw_name TEXT NOT NULL
        CHECK (TRIM(raw_name) <> ''),
    quantity NUMERIC(12,3) NOT NULL
        CHECK (quantity > 0),
    unit_price NUMERIC(14,6) NOT NULL
        CHECK (unit_price >= 0),
    line_total_cents INTEGER NOT NULL
        CHECK (line_total_cents >= 0),
    notes TEXT,

    UNIQUE (id, receipt_id),

    FOREIGN KEY (receipt_id)
        REFERENCES public.receipts(id)
        ON DELETE RESTRICT,

    FOREIGN KEY (product_id)
        REFERENCES public.products(id)
        ON DELETE RESTRICT,

    FOREIGN KEY (unit_id)
        REFERENCES public.units(id)
        ON DELETE RESTRICT
);
