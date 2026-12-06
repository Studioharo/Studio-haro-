-- ملاحظة: السكربت ده اتنفذ بالفعل على مشروع Supabase (gcqewpmcgrtocelnrmay).
-- محتاج تنفذه بس لو هتعمل مشروع Supabase جديد. غيّر الإيميل في سطر settings.
create table settings(k text primary key,v text);
alter table settings enable row level security;
insert into settings values('owner','studio.haro.eg.1.1@gmail.com');

create table anime(id text primary key,title text not null,cat text default 'anime',descr text,seasons jsonb default '[]',ts bigint);
create table comments(id text primary key,a text,u uuid default auth.uid(),n text,t text check(char_length(t)<=500),ts bigint);
create table apps(id text primary key,r text,n text,c text,l text,m text,u uuid default auth.uid(),ts bigint);
create table admins(email text primary key);
create table config(id text primary key,ad jsonb);

create function is_owner() returns boolean language sql stable security definer set search_path=public as
$$select lower(coalesce(auth.jwt()->>'email',''))=(select lower(v) from settings where k='owner')$$;
create function is_admin() returns boolean language sql stable security definer set search_path=public as
$$select is_owner() or exists(select 1 from admins where email=lower(auth.jwt()->>'email'))$$;

alter table anime enable row level security;
alter table comments enable row level security;
alter table apps enable row level security;
alter table admins enable row level security;
alter table config enable row level security;

create policy "anime read" on anime for select using(true);
create policy "anime admin" on anime for all using(is_admin()) with check(is_admin());
create policy "cm read" on comments for select using(true);
create policy "cm add" on comments for insert with check(auth.uid() is not null and u=auth.uid());
create policy "cm del" on comments for delete using(is_admin() or u=auth.uid());
create policy "apps add" on apps for insert with check(auth.uid() is not null and u=auth.uid());
create policy "apps read" on apps for select using(is_admin());
create policy "apps del" on apps for delete using(is_admin());
create policy "admins owner" on admins for all using(is_owner()) with check(is_owner());
create policy "admins self" on admins for select using(email=lower(auth.jwt()->>'email'));
create policy "cfg read" on config for select using(true);
create policy "cfg owner" on config for all using(is_owner()) with check(is_owner());

grant usage on schema public to anon, authenticated;
grant select on anime, comments, config to anon, authenticated;
grant select on apps, admins to authenticated;
grant insert, update, delete on anime, comments, apps, admins, config to authenticated;
