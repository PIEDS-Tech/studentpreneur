-- Leads from the "Register interest" form.
-- Run this once in the Supabase SQL editor (or with `supabase db push`).

create table if not exists public.interest_submissions (
  id           uuid primary key default gen_random_uuid(),
  created_at   timestamptz not null default now(),
  name         text not null,
  role         text not null,
  school       text not null,
  city         text not null,
  email        text not null,
  phone        text,
  students     text not null,
  timing       text,
  message      text
);

create index if not exists interest_submissions_created_at_idx
  on public.interest_submissions (created_at desc);

-- RLS on with no policies: the public anon/publishable key can neither read
-- nor write. The site writes from the server with the secret key, which
-- bypasses RLS.
alter table public.interest_submissions enable row level security;
