create table public.wallet_backups (user_id uuid primary key references auth.users(id) on delete cascade, payload jsonb not null, updated_at timestamptz not null default now());
alter table public.wallet_backups enable row level security;
create policy own_wallet on public.wallet_backups for all to authenticated using (auth.uid() = user_id) with check (auth.uid() = user_id);
grant select,insert,update,delete on public.wallet_backups to authenticated;
create or replace function public.delete_wallet_account() returns void language sql security definer set search_path = '' as $$ delete from auth.users where id = auth.uid(); $$;
revoke all on function public.delete_wallet_account() from public;
grant execute on function public.delete_wallet_account() to authenticated;