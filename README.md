# Erkezköy Plise Perde — Bulut Gelir/Gider Yönetimi

## Canlı Site

- **Vercel:** https://erkezkoy-plise-perde.vercel.app/
- **GitHub Pages:** https://mklkrbck.github.io/Erkezkoy-Plise-Perde/
- Giriş: `admin / 1234` (Ayarlar → Yönetici Hesabı'ndan değiştirilir)
- Veriler tarayıcının localStorage'ında tutulur; cihazlar arasında senkronizasyon için Supabase entegrasyonu aşağıda anlatılmıştır.

## Güncelleme (Yeniden Yayın)

- Kaynak dosyaları GitHub `main` dalına itin: GitHub Pages otomatik güncellenir.
- Vercel için: `dist/index.html` dosyasını Vercel'e yeniden yükleyin (API veya panelden).

## Neler değişti?

- Eski `admin / 1234` yerel giriş kaldırıldı.
- Giriş, Supabase Auth e-posta/şifre doğrulamasıyla yapılacak.
- Sipariş, ödeme, gider ve ayar verileri `app_data` tablosunda kullanıcı hesabına bağlanacak.
- Row Level Security (RLS) politikalar her hesabın kendi verilerini görmesini sağlayacak.
- Eski uygulamanın yerel kayıtları web alan adı olmadan `file://` üzerinden açılamaz; JSON dışa aktarma ile aktarılacak.
- Excel içe aktarma, Excel dışa aktarma, JSON yedekleme ve rapor özellikleri korunur.

## Yayın için gerekenler

- Supabase projesi oluşturulmalı, `supabase/schema.sql` uygulanmalı.
- `config.js` dosyası `SUPABASE_URL` ve `SUPABASE_ANON_KEY` değerleriyle doldurulmalı.
- Yönetici hesabı oluşturulmalı (Supabase Auth → Users → Add user); herkese kayıt açılmayacak.

## Dosyalar

- `index.html` — uygulamanın arayüzü ve işlevleri
- `config.js` — Supabase bağlantı ayarları (yayın sonrası doldurulmalı)
- `vercel.json` — Vercel için statik site yapılandırması
- `supabase/schema.sql` — tablo ve RLS güvenlik politikaları

## İlk giriş ve veri aktarımı

- Yeni kurulumda yönetici e-postası ve şifresiyle giriş yapılır.
- Eski program için Ayarlar → Yedekleme → JSON yedeğini indirin.
- Yeni web uygulamasına giriş yaptıktan sonra Ayarlar → Yedekten Dön (import) ile JSON dosyası seçilir; onay verilirse kayıtlar buluta aktarılır.
- İlk girişten sonra kayıtlar tüm cihazlarda aynı Supabase hesabıyla görünür.
- Supabase ve hosting hesapları tek seferde kurulumla etkinleştirmeniz gerekir.
- Düzenli olarak uygulamanın JSON/Excel yedeğini indirin.

## Güvenlik notları

- Bu uygulama yönetici panelidir; herkese açık müşteri kayıt ekranı da eklenmeli.
- Her kullanıcı hesabı yalnızca kendi `app_data` satırlarını okuyup yazabilir.
- Yönetici hesabının e-posta ve şifresi Ayarlar bölümünden Supabase Auth üzerinden değiştirilebilir.
- Supabase ve hosting hesapları tek seferde kurulumla etkinleştirmeniz gerekir.
