create table public.receipts (
	id integer generated always as identity primary key,
	store_id integer not null,
	receipt_code TEXT not null unique,
	receipt_date DATE not null,
	total_cents integer not null,
	expense_group TEXT not null,
	expense_type TEXT not null,
	source_file TEXT,
	notes TEXT,
	
	foreign key(store_id) 
		references public.stores(id)
		on delete RESTRICT
);