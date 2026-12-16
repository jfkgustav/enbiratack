create table public.venues (
    id uuid primary key default gen_random_uuid(),

    name text not null,
    slug text not null unique,
    description text,

    address text,
    latitude double precision,
    longitude double precision,

    created_by uuid references auth.users(id)
        on delete set null,

    created_at timestamptz not null default now(),
    updated_at timestamptz not null default now(),

    constraint valid_latitude
        check (latitude is null or latitude between -90 and 90),

    constraint valid_longitude
        check (longitude is null or longitude between -180 and 180)
);

alter table public.venues enable row level security;

create policy "Anyone can view venues"
on public.venues
for select
to anon, authenticated
using (true);

create policy "Authenticated users can create venues"
on public.venues
for insert
to authenticated
with check (auth.uid() = created_by);
