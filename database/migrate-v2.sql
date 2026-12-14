-- Yalnızca V1 (5 bölümlü) şema daha önce kurulduysa bir kez çalıştır.
-- Eski 1–4. bölüm ve finaldeki kişisel düzenlemeleri korur.
begin;
alter table public.story_slides drop constraint story_slides_id_check;
alter table public.story_slides add constraint story_slides_id_check check (id between 1 and 12);
alter table public.story_slides drop constraint story_slides_effect_check;
alter table public.story_slides add constraint story_slides_effect_check check (effect in ('rise','fade','zoom','left','wipe','flip','none'));
alter table public.story_slides add column image text not null default '' check (char_length(image) <= 2000 and (image = '' or image ~ '^https://'));
update public.story_slides set id = 12 where id = 5;
insert into public.story_slides values
(5,'05 / Tribünü ateşle','SESİNİ','YÜKSELT!','Alkış düğmesine bas, tribünün enerjisini yükselt ve konfeti yağmurunu başlat.','#250b18','#ffbd45','!','left',0.9,''),
(6,'06 / Penaltı meydan okuması','VURUŞ','SIRASI SENDE.','Üç köşeden birini seç. Üç penaltıda kaç gol atabileceksin?','#10241c','#ffcf55','⚽','zoom',1,''),
(7,'07 / Taraftar testi','NE KADAR','ASLANSIN?','Üç kısa soruyla sarı kırmızı hikâyeyi ne kadar iyi tanıdığını keşfet.','#231022','#ffd057','?','wipe',0.9,''),
(8,'08 / Forma stüdyosu','RENGİNİ','SEÇ.','Hayalindeki taraftar formasını seç. Her seçimde tasarım ve ışıklar değişsin.','#2b1217','#ffcb56','B','flip',1,''),
(9,'09 / Hayalini kur','O AN','BURADA.','Kalabalığın içindeki heyecanı, maç sonundaki gururu ve birlikte yaşanan anıları düşün.','#18142a','#ffc76a','✦','fade',1.3,''),
(10,'10 / Kupa gecesi','ZAFER','HİSSİ.','Birlikte kutlamak, her mücadelede yeniden inanmak. Kupanı kaldır ve gecenin ışıklarını yak!','#24150a','#ffcf62','★','zoom',1,''),
(11,'11 / Taraftar imzası','BİR İZ','BIRAK.','Bu hikâyeye kendi mesajını ekle. Taraftar kartında adın ve sözün yer alsın.','#300b17','#ffbe50','B','left',1,'');
commit;
