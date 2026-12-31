# Erkezköy Plise Perde — Gelir/Gider Takip (Bulut Senkronlu)

Sipariş, ödeme, gider, kâr ve raporlama takibi yapan; tek dosyada çalışan
web uygulaması. Veriler artık **Supabase PostgreSQL** veritabanında saklanır ve
cihazlar arasında senkronize olur. Çevrimdışı çalışma ve yerel yedekleme korunur.

## Canlı Adresler

| Platform | Adres | Not |
|---|---|---|
| **Vercel (ana adres)** | https://panel-takip.vercel.app/ | Önerilen kısa/adı gizli adres |
| Vercel (eski ad) | https://erkezkoy-plise-perde.vercel.app/ | Aynı güncel sürüm |
| GitHub Pages | https://mklkrbck.github.io/Erkezkoy-Plise-Perde/ | GitHub'dan otomatik yayın |

- Uygulama girişi: **`admin` / `1234`**
- Kullanıcı adı/şifre uygulama içinden **Ayarlar → Yönetici Hesabı** ile değiştirilebilir.

## Veriler Nerede Saklanıyor?

Uygulama iki katmanlı çalışır:

1. **Yerel önbellek (localStorage):** Açılış ve geçici çevrimdışı kullanım için.
2. **Bulut ana kopya (Supabase):** `public.app_data` tablosunda, tek yönetici
   hesabına ait tek JSON satırı. Her değişiklik kısa bir gecikmeyle buluta yazılır.

- Farklı bir cihazdan/telefondan aynı adres açıldığında buluttaki kayıtlar otomatik çekilir.
- Tarayıcı verileri temizlense bile kayıtlar bulutta kalır.
- **Ayarlar → Bulut Senkronizasyonu** bölümünden:
  - **Şimdi Buluta Kaydet** ile manuel gönderim,
  - **Buluttan Veriyi Çek** ile bulutu bu cihaza indirme
  yapılabilir.
- İki cihazda birden değişiklik yapılırsa açılışta çakışma diyaloğu çıkar:
  **Tamam** bulutu, **İptal** bu cihazı önceler. Emin değilseniz önce JSON yedeği alın.
- **Ayarlar → Yedekleme** ile JSON / Excel yedeği almayı sürdürün.

### Tarayıcı anahtarları

- `gelirGiderData_v2` — sipariş/ödeme/gider/ay verileri
- `gelirGiderHistory_v2` — anlık görüntü geçmişi (son 40)
- `gelirGiderAuth_v1`, `gelirGiderSession_v1` — uygulama girişi
- `gelirGiderCloudMeta_v1` — bulut satır kimliği ve senkron imzası

## Güvenlik Modeli (Önemli Not)

Bu uygulama tek kişilik bir işletme paneli olduğu için şu model uygulanır:

- Uygulama girişi (`admin/1234`) arayüz kilididir; kullanıcı adı/şifre
  tarayıcıda (base64) saklanır.
- Bulut erişimi için Supabase Auth üzerinde **tek bir servis hesabı** vardır;
  bu hesabın e-posta/şifresi istemci koduna gömülüdür (`index.html` içindeki
  `CLOUD` nesnesi).
- Veritabanında Row Level Security (RLS) açıktır ve politikalar yalnızca
  `auth.uid() = user_id` olan satıra izin verir; servis hesabı yalnızca kendi
  satırını okuyup yazabilir. Anonim anahtar (`sb_publishable_...`) herkese
  açık olacak şekilde tasarlanmıştır; asıl koruma RLS politikalarıdır.
- Bu yapı, verilerin cihazlar arası taşınması ve yedeklenmesi için uygundur;
  ancak gömülü kimlik bilgisi nedeniyle **çok kullanıcılı / kamuya açık**
  güçlü bir yetkilendirme sağlamaz. İleride gerçek kullanıcı hesapları
  istenirse: uygulama girişini Supabase Auth e-posta/şifre akışına bağlamak,
  servis hesabını kaldırmak ve RLS'yi kullanıcı bazlı sürdürmek yeterlidir.

## Dosyalar

- `index.html` — Uygulamanın tamamı (arayüz + iş mantığı + bulut modülü).
  Harici yerel dosya gerektirmez; logo base64 olarak gömülüdür.
- `config.js` — Supabase URL ve publishable anahtar referansı (uygulama
  şu an değerleri `index.html` içindeki `CLOUD` nesnesinden kullanır).
- `vercel.json` — Vercel statik site yapılandırması.
- `supabase/schema.sql` — `app_data` tablosu, `updated_at` tetikleyicisi ve
  RLS politikaları.
- `.github/workflows/deploy.yml` — `main` dalına her push'ta Vercel'e
  otomatik dağıtım (Vercel API + `VERCEL_TOKEN` GitHub secret).
- `dist/index.html` — Tek dosyalık dağıtım kopyası.

## Yayın / Güncelleme

### GitHub Pages

Depo → Settings → Pages → Source: `main` / `/ (root)`. `main` dalındaki
`index.html` değişince site otomatik güncellenir.

### Vercel (GitHub Actions ile)

- `.github/workflows/deploy.yml`, `main` dalına push sonrası Vercel Deployment
  API'sine payload gönderir.
- Gerekli GitHub secret: `VERCEL_TOKEN` (Vercel → Account Settings → Tokens).
- Vercel proje adı: `panel-takip`; üretim adresi `panel-takip.vercel.app`.

### Vercel'e manuel tek dosya yükleme (API)

`index.html` dosyasını `/index.html` yoluyla Vercel v13 deployments API'sine
gönderin; `target=production`, `name=panel-takip`, team kimliği ve Bearer token
gerekir. (Bu projede dağıtımlar bu yöntemle de doğrulanmıştır.)

## Supabase Kurulumu (Yeniden Gerekirse)

1. Bir Supabase projesi açın (bu proje: `mjipmlhejonmevnutiev`, eu-west-1).
2. SQL Editor'da `supabase/schema.sql` içeriğini çalıştırın.
3. Authentication → Users → Add user ile servis hesabını oluşturun
   (Auto Confirm açık).
4. Project Settings → API Keys bölümünden publishable/anon anahtarı alın.
5. `index.html` içindeki `CLOUD` nesnesini (url, anon, email, pass) güncelleyin.

## Yedekleme

- Düzenli olarak **Ayarlar → Yedekleme → Şimdi Yedek Al** ile JSON indirin.
- Excel'e aktarma ve JSON'dan geri yükleme desteklenir.
- Bulut verisi Supabase tarafından yedeklenir; ancak kritik dönemlerde yerel
  JSON/Excel kopyası da saklayın.

---

Son güncelleme: 31 Aralık 2026
