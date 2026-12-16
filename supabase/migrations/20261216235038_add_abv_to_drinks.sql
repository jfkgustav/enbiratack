alter table public.drinks
add column abv numeric(5,2)
check (abv is null or abv between 0 and 100);
