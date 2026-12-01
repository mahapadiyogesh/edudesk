-- Apply only to a separate staging Supabase project, never production.
create table if not exists public.edudesk_user_state (
 user_id uuid primary key references auth.users(id) on delete cascade,
 data jsonb not null default '{}'::jsonb,
 updated_at timestamptz not null default now()
);
alter table public.edudesk_user_state enable row level security;
revoke all on public.edudesk_user_state from anon;
grant select,insert,update on public.edudesk_user_state to authenticated;
create policy edudesk_state_select_owner on public.edudesk_user_state for select to authenticated using ((select auth.uid()) = user_id);
create policy edudesk_state_insert_owner on public.edudesk_user_state for insert to authenticated with check ((select auth.uid()) = user_id);
create policy edudesk_state_update_owner on public.edudesk_user_state for update to authenticated using ((select auth.uid()) = user_id) with check ((select auth.uid()) = user_id);
