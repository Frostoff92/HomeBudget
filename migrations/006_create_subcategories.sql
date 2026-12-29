CREATE TABLE public.subcategories (
    id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    category_id INTEGER NOT NULL,
    name TEXT NOT NULL
        CHECK (TRIM(name) <> ''),
    description TEXT,
    active BOOLEAN NOT NULL DEFAULT TRUE,

    UNIQUE (category_id, name),

    FOREIGN KEY (category_id)
        REFERENCES public.categories(id)
        ON DELETE RESTRICT
);
