-- Supabase SQL Editor için başlangıç şeması. Yeni projede bir kez çalıştır.
begin;
create table public.site_admins (
  user_id uuid primary key references auth.users(id) on delete cascade
);
alter table public.site_admins enable row level security;
revoke all on public.site_admins from anon, authenticated;

create or replace function public.is_site_admin()
returns boolean language sql stable security definer set search_path = ''
as $$ select exists(select 1 from public.site_admins where user_id = auth.uid()) $$;
revoke all on function public.is_site_admin() from public;
grant execute on function public.is_site_admin() to authenticated;

create table public.story_slides (
  id integer primary key check (id between 1 and 5),
  label text not null check (char_length(label) <= 54),
  heading text not null check (char_length(heading) <= 40),
  highlight text not null check (char_length(highlight) <= 35),
  description text not null check (char_length(description) <= 300),
  bg text not null check (bg ~ '^#[0-9a-fA-F]{6}$'),
  accent text not null check (accent ~ '^#[0-9a-fA-F]{6}$'),
  symbol text not null check (char_length(symbol) <= 8),
  effect text not null check (effect in ('rise','fade','zoom','left','none')),
  duration numeric not null check (duration between 0.2 and 2)
);
alter table public.story_slides enable row level security;
revoke all on public.story_slides from anon, authenticated;
grant select on public.story_slides to anon, authenticated;
grant update on public.story_slides to authenticated;
create policy "Public story read" on public.story_slides for select to anon, authenticated using (true);
create policy "Admin update" on public.story_slides for update to authenticated
using (public.is_site_admin()) with check (public.is_site_admin());
insert into public.story_slides values
(1,'01 / Bir ömürlük sevda','BİR RENK','DEĞİL.','Barış için Galatasaray, bir takımın çok ötesinde. Çocukluktan bugüne taşınan, kalbin en derininde yaşayan bir aidiyet.','#18090e','#ffc550','GS','rise',0.9),
(2,'02 / İki renk, tek kalp','SARI','KIRMIZI.','Sarı: umut. Kırmızı: tutku. Yan yana geldiklerinde kelimelere sığmayan bir his, her maç günü yeniden doğan bir heyecan.','#3c0b13','#ffbb38','♥','left',0.85),
(3,'03 / Miras','BİR ASIR','BİR DESTAN.','1905’ten bu yana nesilden nesile aktarılan bir ruh. Geçmişin gururu, yarının hayali ve hiç sönmeyen bir inanç.','#211409','#ffce69','1905','zoom',0.95),
(4,'04 / Tribün ruhu','90 DAKİKA','BİR ÖMÜR.','İlk düdükten son saniyeye kadar aynı heyecan. Binlerce ses, tek bir ritim. Kazansak da kaybetsek de o sevda yerinde kalır.','#280910','#ffbe40','90′','rise',0.9),
(5,'05 / Sözümüz','İYİ Kİ','GALATASARAY.','Barış’ın hikâyesinde forma değişmez, renkler solmaz. Her zaman, her yerde… Kalbim sarı kırmızı.','#11090c','#ffc64b','∞','fade',1.1);
commit;
-- Ardından sadece kendi Auth kullanıcı UUID'nle çalıştır:
-- insert into public.site_admins(user_id) values ('KENDI-UUID-DEGERIN');
