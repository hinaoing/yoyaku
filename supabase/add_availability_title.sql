alter table public.date_availability
  add column if not exists title text;

alter table public.date_availability
  drop constraint if exists date_availability_title_length_check;

alter table public.date_availability
  add constraint date_availability_title_length_check
  check (char_length(coalesce(title, '')) <= 50);
