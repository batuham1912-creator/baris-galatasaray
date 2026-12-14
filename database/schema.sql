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
  id integer primary key check (id between 1 and 12),
  label text not null check (char_length(label) <= 54),
  heading text not null check (char_length(heading) <= 40),
  highlight text not null check (char_length(highlight) <= 35),
  description text not null check (char_length(description) <= 300),
  bg text not null check (bg ~ '^#[0-9a-fA-F]{6}$'),
  accent text not null check (accent ~ '^#[0-9a-fA-F]{6}$'),
  symbol text not null check (char_length(symbol) <= 8),
  effect text not null check (effect in ('rise','fade','zoom','left','wipe','flip','none')),
  duration numeric not null check (duration between 0.2 and 2),
  image text not null default '' check (char_length(image) <= 2000 and (image = '' or image ~ '^https://'))
);
alter table public.story_slides enable row level security;
revoke all on public.story_slides from anon, authenticated;
grant select on public.story_slides to anon, authenticated;
grant update on public.story_slides to authenticated;
create policy "Public story read" on public.story_slides for select to anon, authenticated using (true);
create policy "Admin update" on public.story_slides for update to authenticated
using (public.is_site_admin()) with check (public.is_site_admin());
insert into public.story_slides values
(1,'01 / Bir ömürlük sevda','BİR RENK','DEĞİL.','Barış için Galatasaray, bir takımın çok ötesinde. Kalbin en derininde yaşayan, her maçta yeniden başlayan bir hikâye.','#18090e','#ffc550','GS','rise',1,''),
(2,'02 / İki renk, tek kalp','SARI','KIRMIZI.','Sarı: umut. Kırmızı: tutku. İki renk, tek kalp; bu sevdanın her anında birlikte.','#3c0b13','#ffbb38','♥','wipe',1,''),
(3,'03 / Miras','BİR ASIR','BİR DESTAN.','1905’ten bugüne uzanan bir ruh. Geçmişin gururu ve yarının hayali.','#211409','#ffce69','1905','zoom',1,''),
(4,'04 / Tribün ruhu','90 DAKİKA','BİR ÖMÜR.','Sanki tribündesin: stadyum ışıkları, yüzlerce ses ve bitmeyen heyecan.','#280910','#ffbe40','90′','flip',1,''),
(5,'05 / Tribünü ateşle','SESİNİ','YÜKSELT!','Alkış düğmesine bas, tribünün enerjisini yükselt ve konfeti yağmurunu başlat.','#250b18','#ffbd45','!','left',0.9,''),
(6,'06 / Penaltı meydan okuması','VURUŞ','SIRASI SENDE.','Üç köşeden birini seç. Üç penaltıda kaç gol atabileceksin?','#10241c','#ffcf55','⚽','zoom',1,''),
(7,'07 / Taraftar testi','NE KADAR','ASLANSIN?','Üç kısa soruyla sarı kırmızı hikâyeyi ne kadar iyi tanıdığını keşfet.','#231022','#ffd057','?','wipe',0.9,''),
(8,'08 / Forma stüdyosu','RENGİNİ','SEÇ.','Hayalindeki taraftar formasını seç. Her seçimde tasarım ve ışıklar değişsin.','#2b1217','#ffcb56','B','flip',1,''),
(9,'09 / Hayalini kur','O AN','BURADA.','Kalabalığın içindeki heyecanı, maç sonundaki gururu ve birlikte yaşanan anıları düşün.','#18142a','#ffc76a','✦','fade',1.3,''),
(10,'10 / Kupa gecesi','ZAFER','HİSSİ.','Birlikte kutlamak, her mücadelede yeniden inanmak. Kupanı kaldır ve gecenin ışıklarını yak!','#24150a','#ffcf62','★','zoom',1,''),
(11,'11 / Taraftar imzası','BİR İZ','BIRAK.','Bu hikâyeye kendi mesajını ekle. Taraftar kartında adın ve sözün yer alsın.','#300b17','#ffbe50','B','left',1,''),
(12,'12 / Sözümüz','İYİ Kİ','GALATASARAY.','Barış’ın hikâyesinde renkler solmaz. Her zaman, her yerde… Kalbim sarı kırmızı.','#11090c','#ffc64b','∞','fade',1.2,'');
commit;
-- Ardından sadece kendi Auth kullanıcı UUID'nle çalıştır:
-- insert into public.site_admins(user_id) values ('KENDI-UUID-DEGERIN');
