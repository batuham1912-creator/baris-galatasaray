# Barış — Sarı Kırmızı Bir Ömür

Galatasaray sevgisini on iki tam ekran ve etkileşimli bölümle anlatan bağımsız taraftar sunumu. Bir kulüp resmî sitesi değildir.

## V2 — Ultra deneyim

12 sahne, 7 geçiş seçeneği, eşzamanlı giriş/çıkış animasyonu, parallax, ışıklar, parçacıklar, isteğe bağlı sentetik efekt sesi ve otomatik oynatma.

Etkileşimler: tribün enerji sayacı, üç atışlık penaltı, üç soruluk test, forma stüdyosu, kupa kutlaması, kişisel taraftar kartı. Bölümler menüsü ile doğrudan sahneye geçilir.

## Demo

- `index.html` dosyasını indirip çift tıklayarak aç; kurulum veya bağımlılık gerekmez.
- Fare tekerleği, yön tuşları, Page Up/Down, Space, Home/End, mobil kaydırma ve ekrandaki düğmelerle ilerle.
- **Yönetim paneli** üzerinden her bölümün başlığı, açıklaması, simgesi, arka plan/vurgu renkleri, geçiş türü ve süresi, isteğe bağlı HTTPS arka plan görseli ve hareket yoğunluğu değişebilir.
- Kaydet ile değişiklikler bu tarayıcıdaki localStorage alanına yazılır. JSON içe/dışa aktarma ve varsayılana dönme bulunur.
- Sistem hareket azaltma tercihine uyulur.

## GitHub Pages ile yayınlama

GitHub deposunda Settings → Pages bölümünden kaynak olarak Deploy from a branch, main ve / (root) seçip kaydet. GitHub yayın tamamlandığında oluşan adresi Pages ekranında gösterir. Pages etkinleştirilmediyse depo linki web sitesi olarak çalışmaz.

## Veritabanı ve gerçek yönetici girişi

Bu sürüm **demo**; veritabanı veya gerçek oturum açma içermez. Yapılan kişisel düzenlemeler başka ziyaretçilere yansımaz. Üretimde yönetici girişi, sunucu tarafından doğrulanan yetki ve ortak veritabanı gerekir.

### Önerilen altyapı

Supabase (PostgreSQL + Auth), GitHub Pages üzerinde statik ön yüz:

1. Supabase hesabında bir proje oluştur.
2. Authentication kullanıcı yönetiminden yalnızca kendi yönetici hesabını oluştur. Ziyaretçiler için kayıt gerekmiyor.
3. Yeni bir proje için SQL editöründe `database/schema.sql` dosyasını çalıştır. Daha önce V1 şemasını kurduysan onun yerine yalnızca `database/migrate-v2.sql` dosyasını çalıştır.
4. Oluşturduğun yöneticinin Auth kullanıcı UUID'sini bul. SQL dosyasındaki yorumda anlatıldığı gibi `site_admins` tablosuna ekle.
5. Project URL ve publishable (ya da legacy anon) anahtarını edin. **Service role, secret anahtar veya veritabanı şifresini paylaşma ve GitHub'a koyma.**
6. Sonraki geliştirme aşamasında istemci bağlantısını, e-posta/şifre ile giriş formunu ve bölüm verilerinin okunup kaydedilmesini ekleyeceğiz. SQL şeması anonim ziyaretçiye yalnızca okuma, yetkili yöneticiye güncelleme izni verir.
7. Supabase bağlantısı tamamlandığında yerel demo düzenleme modu yerine gerçek oturum/izin kontrolü kullanılacak.

Kılavuz: https://supabase.com/docs

## Dosyalar

- `index.html`: Web sitesi ve demo yönetim paneli.
- `database/schema.sql`: Supabase için başlangıç tablo şeması ve RLS politikaları; henüz çalıştırılmadı.
- `database/migrate-v2.sql`: Önceden kurulmuş V1 veritabanını 12 bölüme genişletir.
