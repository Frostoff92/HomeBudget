CREATE TABLE public.adjustment_items (
    adjustment_id INTEGER NOT NULL,
    item_id INTEGER NOT NULL,
    receipt_id INTEGER NOT NULL,

    PRIMARY KEY (adjustment_id, item_id),

    FOREIGN KEY (adjustment_id, receipt_id)
        REFERENCES public.receipt_adjustments(id, receipt_id)
        ON DELETE RESTRICT,

    FOREIGN KEY (item_id, receipt_id)
        REFERENCES public.receipt_items(id, receipt_id)
        ON DELETE RESTRICT
);
