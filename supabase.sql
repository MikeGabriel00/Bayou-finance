create table public.bayou_members(couple_id uuid not null,user_id uuid not null references auth.users(id),primary key(couple_id,user_id));
create table public.bayou_state(couple_id uuid primary key,payload jsonb not null,revision integer not null default 0);
alter table public.bayou_members enable row level security;
alter table public.bayou_state enable row level security;
create policy own_membership on public.bayou_members for select to authenticated using(user_id=auth.uid());
create policy read_state on public.bayou_state for select to authenticated using(exists(select 1 from public.bayou_members m where m.couple_id=bayou_state.couple_id and m.user_id=auth.uid()));
create policy update_state on public.bayou_state for update to authenticated using(exists(select 1 from public.bayou_members m where m.couple_id=bayou_state.couple_id and m.user_id=auth.uid())) with check(exists(select 1 from public.bayou_members m where m.couple_id=bayou_state.couple_id and m.user_id=auth.uid()));
-- Após criar os dois usuários em Authentication, substitua os UUIDs e execute separadamente:
-- insert into public.bayou_members values ('UUID-CASAL','UUID-USUARIO-1'),('UUID-CASAL','UUID-USUARIO-2');
-- insert into public.bayou_state(couple_id,payload) values ('UUID-CASAL','{"cats":["Moradia","Alimentação","Salário","Outros"],"accounts":[],"tx":[],"budgets":[],"goals":[],"cards":[]}');
