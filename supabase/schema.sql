-- Supabase schema for landing page premium Barbearia Prime Ponta Grossa agen
create extension if not exists pgcrypto;

create table if not exists public.landing_page_premium_barbearia_prime_ponta_gross_workspaces (
  id uuid primary key default gen_random_uuid(),
  owner_id uuid,
  name text not null,
  status text not null default 'active',
  created_at timestamptz not null default now()
);

create table if not exists public.landing_page_premium_barbearia_prime_ponta_gross_items (
  id uuid primary key default gen_random_uuid(),
  workspace_id uuid references public.landing_page_premium_barbearia_prime_ponta_gross_workspaces(id) on delete cascade,
  title text not null,
  description text,
  status text not null default 'todo',
  amount numeric,
  metadata jsonb not null default '{}'::jsonb,
  created_at timestamptz not null default now()
);

create table if not exists public.landing_page_premium_barbearia_prime_ponta_gross_activity (
  id uuid primary key default gen_random_uuid(),
  workspace_id uuid references public.landing_page_premium_barbearia_prime_ponta_gross_workspaces(id) on delete cascade,
  actor text not null default 'Agent Nexus',
  event text not null,
  created_at timestamptz not null default now()
);

alter table public.landing_page_premium_barbearia_prime_ponta_gross_workspaces enable row level security;
alter table public.landing_page_premium_barbearia_prime_ponta_gross_items enable row level security;
alter table public.landing_page_premium_barbearia_prime_ponta_gross_activity enable row level security;

create policy "landing_page_premium_barbearia_prime_ponta_gross_workspaces_read" on public.landing_page_premium_barbearia_prime_ponta_gross_workspaces for select using (true);
create policy "landing_page_premium_barbearia_prime_ponta_gross_items_read" on public.landing_page_premium_barbearia_prime_ponta_gross_items for select using (true);
create policy "landing_page_premium_barbearia_prime_ponta_gross_activity_read" on public.landing_page_premium_barbearia_prime_ponta_gross_activity for select using (true);
