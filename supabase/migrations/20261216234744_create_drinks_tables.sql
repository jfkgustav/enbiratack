-- General drink catalogue
create table public.drinks (
    id uuid primary key default gen_random_uuid(),
    name text not null,
    type text not null
        check (type in ('beer', 'wine', 'cocktail', 'shot', 'soda')),
    image_url text,
    created_at timestamptz not null default now()
);

-- Drinks offered at individual venues
create table public.venue_drinks (
    id uuid primary key default gen_random_uuid(),
    venue_id uuid not null
        references public.venues(id) on delete cascade,
    drink_id uuid not null
        references public.drinks(id) on delete cascade,
    price numeric(10, 2) not null
        check (price >= 0),
    size_cl integer
        check (size_cl is null or size_cl > 0),
    created_at timestamptz not null default now()
);

-- Indexes for lookups
create index venue_drinks_venue_id_idx
    on public.venue_drinks(venue_id);

create index venue_drinks_drink_id_idx
    on public.venue_drinks(drink_id);

-- Enable RLS
alter table public.drinks enable row level security;
alter table public.venue_drinks enable row level security;

-- Public read access
create policy "Anyone can view drinks"
on public.drinks
for select
to anon, authenticated
using (true);

create policy "Anyone can view venue drinks"
on public.venue_drinks
for select
to anon, authenticated
using (true);

-- Authenticated users can add drinks and venue listings
create policy "Authenticated users can create drinks"
on public.drinks
for insert
to authenticated
with check (true);

create policy "Authenticated users can create venue drinks"
on public.venue_drinks
for insert
to authenticated
with check (true);
