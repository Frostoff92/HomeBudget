CREATE TABLE public.products (
    id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    product_code TEXT NOT NULL UNIQUE
        CHECK (TRIM(product_code) <> ''),
    name TEXT NOT NULL
        CHECK (TRIM(name) <> ''),
    subcategory_id INTEGER NOT NULL,
    default_unit_id INTEGER NOT NULL,
    active BOOLEAN NOT NULL DEFAULT TRUE,
    notes TEXT,

    FOREIGN KEY (subcategory_id)
        REFERENCES public.subcategories(id)
        ON DELETE RESTRICT,

    FOREIGN KEY (default_unit_id)
        REFERENCES public.units(id)
        ON DELETE RESTRICT
);
