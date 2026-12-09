-- Nexos 3D · Precificação — estrutura do banco
create table if not exists public.filamentos  (id text primary key, data jsonb not null, updated_at timestamptz not null default now(), updated_by uuid default auth.uid());
create table if not exists public.impressoras (id text primary key, data jsonb not null, updated_at timestamptz not null default now(), updated_by uuid default auth.uid());
create table if not exists public.embalagens  (id text primary key, data jsonb not null, updated_at timestamptz not null default now(), updated_by uuid default auth.uid());
create table if not exists public.pecas       (id text primary key, data jsonb not null, updated_at timestamptz not null default now(), updated_by uuid default auth.uid());
create table if not exists public.config      (id text primary key, data jsonb not null, updated_at timestamptz not null default now(), updated_by uuid default auth.uid());

do $$
declare t text;
begin
  foreach t in array array['filamentos','impressoras','embalagens','pecas','config'] loop
    execute format('alter table public.%I enable row level security', t);
    execute format('drop policy if exists "equipe nexos" on public.%I', t);
    execute format('create policy "equipe nexos" on public.%I for all to authenticated using (true) with check (true)', t);
    execute format('revoke all on public.%I from anon', t);
    execute format('grant select, insert, update, delete on public.%I to authenticated', t);
  end loop;
end $$;

-- 09/12/2026: login removido a pedido; acesso público (anon) liberado
do $$
declare t text;
begin
  foreach t in array array['filamentos','impressoras','embalagens','pecas','config'] loop
    execute format('drop policy if exists "equipe nexos" on public.%I', t);
    execute format('drop policy if exists "acesso publico" on public.%I', t);
    execute format('create policy "acesso publico" on public.%I for all to anon, authenticated using (true) with check (true)', t);
    execute format('grant select, insert, update, delete on public.%I to anon, authenticated', t);
  end loop;
end $$;
