create table public.clients (
  user_id uuid not null default auth.uid() references auth.users(id) on delete cascade,
  id text not null check (id ~ '^[a-z0-9]{6,40}$'),
  data jsonb not null check (jsonb_typeof(data) = 'object' and octet_length(data::text) < 2000000),
  rev integer not null default 1,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now(),
  primary key (user_id, id)
);
alter table public.clients enable row level security;
revoke all on public.clients from anon, authenticated;
grant select, insert, update, delete on public.clients to authenticated;
create policy "read own clients" on public.clients for select to authenticated using ((select auth.uid()) = user_id);
create policy "add own clients" on public.clients for insert to authenticated with check ((select auth.uid()) = user_id);
create policy "change own clients" on public.clients for update to authenticated using ((select auth.uid()) = user_id) with check ((select auth.uid()) = user_id);
create policy "delete own clients" on public.clients for delete to authenticated using ((select auth.uid()) = user_id);
create function public.touch_client() returns trigger language plpgsql set search_path = '' as $$
begin new.updated_at := now(); new.rev := old.rev + 1; return new; end $$;
revoke execute on function public.touch_client() from public, anon, authenticated;
create trigger touch before update on public.clients for each row execute function public.touch_client();
