# Sineklik İmalathanesi — Tezgah & Raf İmalatı

Gerçek proje kapsamı: **3 tezgah + 1 alüminyum raf**, tek profil tipi **40×40×2 mm kutu profil**.

## Proje yapısı

| Klasör / Dosya | İçerik |
|---|---|
| `sineklik-atolye/pafta/` | Duvar/tezgah paftaları (ölçü kaynağı: 631 cm duvar, kolon 52, petek 240×15×11) |
| `sineklik-atolye/imalat/uret.ps1` | Hesap motoru: kesim listesi, 1D optimizasyon, 5 SVG pafta, CSV, HTML rapor |
| `sineklik-atolye/imalat/cevir.ps1` | SVG → PDF/PNG (A3) dönüşümü |
| `sineklik-atolye/imalat/01…05*` | Üretilen paftalar (SVG/PDF/PNG/HTML) |
| `sineklik-atolye/imalat/kesim-listesi.csv` | Parça listesi + çubuk bazlı kesim planı |
| `sineklik-atolye/imalat/rapor.html` | Tüm hesapların tek sayfa özeti |
| `sineklik-atolye/notlar.md` | Girdiler, kesim listesi, fire, özet |

## Üretilen sonuçlar (güncel)

- **96 parça** (A 40 + B 16 + C 16 + D 24)
- **119,8 m profil** → **21 × 6000 mm çubuk**
- **Fire 6.200 mm = %4,92 · verim %95,08**
- Levha: **25,74 m²** (30 mm: 12,10 m² · 18 mm: 13,64 m²)

Tezgahlar: **A** kesim 655×106×100 cm (55 cm testere boşluğu, 16 dikme) · **B** tül kesim 320×90×90 cm · **C** toplama 300×150×90 cm · **D** alüminyum raf 102×42×265 cm.

## Yeniden üretim

```powershell
powershell -ExecutionPolicy Bypass -File sineklik-atolye/imalat/uret.ps1    # SVG + CSV + rapor
powershell -ExecutionPolicy Bypass -File sineklik-atolye/imalat/cevir.ps1   # PDF + PNG
```

Ölçüleri `uret.ps1` başındaki `$items` / `$parcalar` bloğunda değiştirin; paftalar, kesim planı ve rapor birlikte yenilenir.

## Varsayımlı eski dosyalar (dikkat)

Kökteki `tezgah-hesaplari.md`, `yerlesim-plani.md`, `malzeme-listesi.csv` ve `tezgah-hesaplayici.html` dosyaları, gerçek kapsam öğrenilmeden önceki **başka bir senaryoyla** (4 tezgah, 40×40×1,5 mm, 84 m² örnek yerleşim) hesaplanmıştır. Sayılar gerçek imalatla **uymaz**; güncel ve doğru hesaplar yukarıdaki `sineklik-atolye/` çıktılarıdır. `malzeme-listesi.csv` gerçek kapsamla güncellenmiştir.

## Henüz netleşmeyenler

1. Atölyenin gerçek ölçüleri (kapı/pencere/kolon konumları) — yalnızca duvar paftasından okunabildi.
2. Usta sayısı / vardiya sayısı (işgücü ve süre hesabı için).
3. Fiyatların güncel bayi değerleriyle güncellenmesi.
