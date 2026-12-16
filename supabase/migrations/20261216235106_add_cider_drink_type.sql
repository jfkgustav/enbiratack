alter table public.drinks
drop constraint drinks_type_check;

alter table public.drinks
add constraint drinks_type_check
check (type in ('beer', 'wine', 'cocktail', 'shot', 'soda', 'cider'));
