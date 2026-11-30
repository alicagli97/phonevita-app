# Mağaza açıklamaları (12 dil)

## Metni düzenlemek
1. `store/src/<dil>.json` dosyasını düzenle (ör. `tr.json`).
2. `python store/build_listings.py` çalıştır.
   - Karakter sınırı aşılırsa veya kural ihlali varsa hata verir, hiçbir dosya yazmaz.
   - Başarılı olursa aşağıdaki klasörleri günceller.

## Üretilen dosyalar

| Mağaza | Klasör | Alanlar |
|---|---|---|
| Google Play | `android/fastlane/metadata/android/<locale>/` | `title.txt` (30), `short_description.txt` (80), `full_description.txt` (4000), `changelogs/1.txt` |
| App Store | `ios/fastlane/metadata/<locale>/` | `name.txt` (30), `subtitle.txt` (30), `promotional_text.txt` (170), `description.txt` (4000), `keywords.txt` (100) |

Parantez içindeki sayılar mağazanın karakter sınırıdır.

Diller: en, tr, de, es, fr, it, pt-BR, ru, ar, id, hi, ja

## Yükleme
- **Elle:** Play Console > Mağaza girişi > Çeviriler ve App Store Connect > Uygulama Bilgileri bölümlerine ilgili `.txt` dosyalarını kopyala.
- **Otomatik (fastlane):** `fastlane supply` (Android) ve `fastlane deliver` (iOS) bu klasör yapısını doğrudan okur.

## Uyulan mağaza kuralları
- App Store metninde "Android", Play metninde "iPhone/iOS/jailbreak" geçmez (betik bunu kontrol eder).
- Root kontrolü yalnızca Android'de var. iOS sürümünde bu araç yok: App Store metinlerinde 10 araç anlatılır, "root/jailbreak" geçmez (betik kontrol eder). iOS'a özel metin gerekirse dil dosyasına `"ios": {"intro": ..., "promo": ...}` eklenir.
- "Tamir eder / garanti" gibi abartılı iddialar yok; temizleme araçları "yardımcı olur" diye anlatılır ve sonda "fiziksel hasarı onaramaz" notu bulunur.
- App Store anahtar kelimeleri virgülle ayrılır, virgülden sonra boşluk yoktur.
