-- Normalize existing usernames
update public.profiles
set username = lower(trim(username));

-- Prevent usernames differing only by case
create unique index profiles_username_lower_unique
on public.profiles (lower(username));
