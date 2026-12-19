-- 요양원 근무표 메이커 v2: Supabase SQL Editor에서 한 번 실행하세요.
create table if not exists public.roster_data (
  user_id uuid primary key references auth.users(id) on delete cascade,
  payload jsonb not null default '{}'::jsonb,
  updated_at timestamptz not null default now()
);

alter table public.roster_data enable row level security;

-- 로그인한 사용자는 본인 데이터만 조회할 수 있습니다.
drop policy if exists "Users can read own roster" on public.roster_data;
create policy "Users can read own roster"
  on public.roster_data for select
  to authenticated
  using (auth.uid() = user_id);

-- 로그인한 사용자는 본인 데이터만 추가할 수 있습니다.
drop policy if exists "Users can insert own roster" on public.roster_data;
create policy "Users can insert own roster"
  on public.roster_data for insert
  to authenticated
  with check (auth.uid() = user_id);

-- 로그인한 사용자는 본인 데이터만 수정할 수 있습니다.
drop policy if exists "Users can update own roster" on public.roster_data;
create policy "Users can update own roster"
  on public.roster_data for update
  to authenticated
  using (auth.uid() = user_id)
  with check (auth.uid() = user_id);
