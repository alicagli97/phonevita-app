# PhoneVita – Mağaza giriş rehberi

Bu rehber, Google Play Console ve App Store Connect'teki her formda ne seçmen gerektiğini anlatır.
Cevaplar uygulamanın **şu anki** haline göredir: hesap yok, reklam yok, analiz yok, internet bağlantısı yok.
iOS sürümünde root/jailbreak kontrolü **yoktur** (10 araç); Android sürümünde 11 araç vardır.
Reklam (AdMob vb.) veya analiz (Firebase vb.) eklersen "Veri güvenliği" ve "App Privacy" cevapları değişir.

---

## 0. Başlamadan önce (bir kez)

| Ne | Durum | Yapılacak |
|---|---|---|
| Paket adı (bundle ID) | `com.phonevita.app` | Belirlendi. **Yüklendikten sonra değiştirilemez.** |
| `store/config.json` | Örnek değerler | Geliştirici adı, destek e-postası ve site adresini yaz, sonra `python store/build_site.py` çalıştır |
| Destek + gizlilik sitesi | `docs/` klasöründe hazır | GitHub Pages / Netlify ile yayınla (aşağıda) |
| Android imzalama anahtarı | Yok | Yükleme anahtarı (upload keystore) oluşturulacak |
| iOS derlemesi | Mac yok | Mac veya bulut derleme (Codemagic vb.) gerekli |

### Siteyi yayınlama (ücretsiz, GitHub Pages)
1. Projeyi bir GitHub deposuna yükle.
2. Depo > Settings > Pages > Source: **Deploy from a branch**, Branch: `main`, Klasör: **/docs**.
3. Çıkan adresi (ör. `https://kullanici.github.io/phonevita`) `store/config.json` içindeki `site_base_url` alanına yaz ve `python store/build_site.py` çalıştırıp tekrar yükle.

Kullanılacak adresler:
- **Gizlilik politikası:** `<site>/privacy.html` (ziyaretçinin diline göre otomatik yönlenir)
- **Destek:** `<site>/` (dile göre yönlenir) veya dile özel `<site>/tr/`

---

## 1. Google Play Console

### 1.1 Uygulama oluştur
- **Uygulama adı:** `PhoneVita: Phone Test & Care`
- **Varsayılan dil:** English (United States) – en-US. Diğer 11 dil çeviri olarak eklenir.
- **Uygulama mı oyun mu:** Uygulama
- **Ücretsiz mi ücretli mi:** Ücretsiz

### 1.2 Mağaza girişi (Ana mağaza girişi)
Her dil için `android/fastlane/metadata/android/<dil>/` klasöründen kopyala:

| Alan | Dosya |
|---|---|
| Uygulama adı | `title.txt` |
| Kısa açıklama | `short_description.txt` |
| Tam açıklama | `full_description.txt` |
| Uygulama simgesi (512×512) | `images/icon.png` |
| Öne çıkan grafik (1024×500) | `images/featureGraphic.png` |
| Telefon ekran görüntüleri (6 adet) | `images/phoneScreenshots/01..06.png` |

Diller: en-US, tr-TR, de-DE, es-ES, fr-FR, it-IT, pt-BR, ru-RU, ar, id, hi-IN, ja-JP

### 1.3 Mağaza ayarları
- **Kategori:** Araçlar (Tools)
- **Etiketler:** Araçlar, Cihaz bakımı (sunulan listeden en yakınlarını seç)
- **E-posta:** destek e-postan (zorunlu)
- **Web sitesi:** `<site>/` (isteğe bağlı)

### 1.4 Uygulama içeriği (App content)
| Form | Cevap |
|---|---|
| **Gizlilik politikası** | `<site>/privacy.html` |
| **Reklamlar** | Hayır, uygulamam reklam içermiyor |
| **Uygulama erişimi** | Tüm işlevler özel erişim gerektirmeden kullanılabilir |
| **İçerik derecelendirmesi** | Kategori: *Yardımcı program, Verimlilik, İletişim veya Diğer*. Şiddet, cinsellik, küfür, uyuşturucu, kumar: **Hayır**. Kullanıcılar etkileşime giriyor / içerik paylaşıyor mu: **Hayır**. Konum paylaşımı: **Hayır**. Dijital satın alma: **Hayır**. Beklenen sonuç: **Herkes / PEGI 3** |
| **Hedef kitle** | **13+** grupları (13-15, 16-17, 18+). 13 yaş altını seçmek "Aileler" politikasını devreye sokar ve ek inceleme getirir. |
| **Veri güvenliği** | "Uygulamanız gerekli kullanıcı verisi türlerinden herhangi birini topluyor veya paylaşıyor mu?" → **Hayır**. (Kamera, mikrofon ve cihaz bilgileri yalnızca cihazda işleniyor ve hiçbir yere gönderilmiyor; Google'ın tanımında bu "toplama" sayılmaz.) |
| **Reklam kimliği (Advertising ID)** | Hayır, kullanmıyor |
| **Devlet uygulaması** | Hayır |
| **Finansal özellikler** | Hiçbiri |
| **Sağlık uygulaması** | Hayır (sağlık uygulaması değil) |
| **Haber uygulaması** | Hayır |

### 1.5 Yayın
- Google Play **Android App Bundle (.aab)** ister, APK değil: `flutter build appbundle --release`
- İmzalama için bir **yükleme anahtarı** gerekir (henüz oluşturulmadı).
- **Önemli:** 13 Kasım 2023'ten sonra açılmış **kişisel** geliştirici hesaplarında, üretime (herkese açık) çıkmadan önce **en az 12 test kullanıcısıyla 14 gün kapalı test** zorunludur. Kurumsal hesaplarda bu şart yoktur.
- Sürüm notu: `changelogs/1.txt`

---

## 2. App Store Connect

### 2.1 Hazırlık (developer.apple.com)
- Certificates, Identifiers & Profiles > Identifiers > **+** > App IDs: kalıcı bundle ID'yi kaydet.
- Capabilities: ekstra bir şey gerekmez (Face ID izni Info.plist'te tanımlı).

### 2.2 Yeni uygulama
- **Platform:** iOS
- **Ad:** `PhoneVita: Phone Test & Care` (App Store'da benzersiz olmalı; alınmışsa `PhoneVita - Phone Care` gibi bir varyasyon)
- **Birincil dil:** English (U.S.)
- **Bundle ID:** 2.1'de kaydettiğin
- **SKU:** `phonevita-ios-001` (sana özel herhangi bir kod)

### 2.3 Uygulama bilgileri
| Alan | Değer |
|---|---|
| Alt başlık | `ios/fastlane/metadata/<dil>/subtitle.txt` |
| Kategori | Birincil: **Utilities (Araçlar)**, İkincil: boş veya Productivity |
| İçerik hakları | Üçüncü taraf içerik **yok** |
| Yaş derecelendirmesi | Tüm sorular **Yok / Hayır** → **4+** |
| Gizlilik politikası URL'si | `ios/fastlane/metadata/<dil>/privacy_url.txt` |

### 2.4 App Privacy (Uygulama gizliliği)
- "Bu uygulamadan veri topluyor musunuz?" → **Hayır** → sonuç: **"Veri Toplanmıyor" (Data Not Collected)**

### 2.5 Fiyat ve bulunabilirlik
- Fiyat: **Ücretsiz**, tüm ülkeler

### 2.6 Sürüm sayfası (1.0) – her dil için
| Alan | Dosya |
|---|---|
| Tanıtım metni | `promotional_text.txt` |
| Açıklama | `description.txt` |
| Anahtar kelimeler | `keywords.txt` |
| Destek URL'si | `support_url.txt` |
| Ekran görüntüleri (iPhone 6.9"/6.7", 1290×2796) | `ios/fastlane/screenshots/<dil>/01..06_*.png` |
| Telif hakkı | `2026 <geliştirici adın>` |

iPad: Uygulama yalnızca iPhone olarak ayarlandı, iPad ekran görüntüsü gerekmez.

**Not:** App Store görselleri Android emülatöründe, uygulamanın iOS görünüm modunda çekildi. Uygulama iOS'ta aynı arayüzle çalışır. Yine de ilk iOS derlemesi alındığında gerçek iPhone/simülatör görüntüleriyle değiştirmen önerilir.

### 2.7 App Review bilgileri
- **Giriş gerekli mi:** Hayır
- **İletişim:** ad, telefon, e-posta
- **İnceleme notu (örnek, İngilizce):**
  > PhoneVita is a device test and care utility. No login is required. The Speaker Cleaner plays a low-frequency tone (165 Hz) for 30 seconds. The Pixel Fixer shows flashing colors only after a photosensitivity warning. Camera, microphone and Face ID are used only for on-device tests; no data leaves the device.
- **Şifreleme (Export Compliance):** Info.plist'te `ITSAppUsesNonExemptEncryption = NO` tanımlı, bu soru otomatik geçilir.

### 2.8 Derleme yükleme
- Xcode (Mac) veya Codemagic ile `flutter build ipa` → Transporter / App Store Connect.

---

## 3. Dosya haritası

```
store/
  src/<dil>.json            mağaza metinleri kaynağı        -> python store/build_listings.py
  site/<dil>.json           site, gizlilik, görsel başlıkları -> python store/build_site.py
  config.json               geliştirici adı, e-posta, site adresi
  capture_screenshots.py    emülatörden ham görüntü çekimi
  compose_screenshots.py    başlıklı mağaza görselleri
docs/                       destek + gizlilik sitesi (12 dil)
android/fastlane/metadata/android/<dil>/   Play metinleri + görseller
ios/fastlane/metadata/<dil>/               App Store metinleri + URL'ler
ios/fastlane/screenshots/<dil>/            App Store görselleri
```
