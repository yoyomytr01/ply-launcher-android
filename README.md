<div align="center">

<img src="amethyst-decompiled/res/mipmap-xxxhdpi/ic_launcher.png" width="112" alt="Ply Launcher ikonu" />

# Ply Launcher

**Amethyst tabanlı Android Minecraft launcher — gömülü modpack, yerel hesap desteği ve Microsoft girişsiz oyun deneyimi.**

[![Version](https://img.shields.io/github/v/release/yoyomytr01/ply-launcher-android?style=flat-square)](https://github.com/yoyomytr01/ply-launcher-android/releases)
[![Downloads](https://img.shields.io/github/downloads/yoyomytr01/ply-launcher-android/total?style=flat-square)](https://github.com/yoyomytr01/ply-launcher-android/releases)
![Android](https://img.shields.io/badge/Android-5.0%2B%20(API%2021%2B)-3DDC84?style=flat-square&logo=android&logoColor=white)
![APK](https://img.shields.io/badge/APK-%7E233%20MB-blue?style=flat-square)

**Diğer Platformlar:** [Windows](https://github.com/yoyomytr01/ply-launcher) • [Linux / Arch](https://github.com/yoyomytr01/ply-launcher-linux)

</div>

> **Ply Launcher**, Amethyst 1.1.7 üzerine inşa edilmiş, **Create: Fly High** modpack'i gömülü gelen bir Android Minecraft launcher'ıdır. Microsoft / premium hesaba gerek duymadan yerel (offline) hesapla oynayabilirsiniz.

---

## ✨ Özellikler

- 🎮 **Gömülü modpack** — Create: Fly High, ilk açılışta arka planda otomatik import edilir (ana ekran donmaz)
- 👤 **Yerel hesap desteği** — Kullanıcı adı belirleyip offline hesaba saniyeler içinde sahip olun; premium hesap gerekmez
- 🚫 **Microsoft girişi kaldırıldı** — Microsoft butonu, OAuth akışı ve token yenileme yolları tamamen devre dışı
- ⬇️ **Yerel hesapla sürüm indirilebilir** — Minecraft sürümleri yerel profille de indirilir
- 🛡️ **Crash düzeltmeleri** — `VerifyError` ile açılışta çökme sorunu giderildi; import işlemi worker thread'de çalışır
- 💾 **Veri korumalı güncelleme** — Aynı imza anahtarıyla `adb install -r` ile dünyalarınız ve modpack'iniz silinmeden güncellenir

## 🆕 v2.0.0 Yenilikleri

- Yerel hesap akışı düzeltildi: hesap dosyasının doğrudan kaydedilmesi (önceki premium kapıları yerel girişi tamamen blokluyordu)
- Tüm "Microsoft hesabı gerekli" kapıları kaldırıldı; profil oluşturma, modpack oluşturma ve sürüm seçimi yerel hesapla çalışıyor
- Microsoft butonu gizlendi ve tıklaması Yerel Giriş ekranına yönlendirildi
- Sürüm indirme motoru yerel profil + çevrimiçi durumunda gerçek indirme yapıyor

Tüm sürüm notları: **[Releases](https://github.com/yoyomytr01/ply-launcher-android/releases)**

## 📥 İndirme ve Kurulum

1. En güncel APK'yı indirin: **[Ply-Launcher-Android-v2.0.0.apk](https://github.com/yoyomytr01/ply-launcher-android/releases/latest/download/Ply-Launcher-Android-v2.0.0.apk)**
2. Cihazınızda kurulumu başlatın veya ADB ile kurun:

   ```bash
   adb install -r Ply-Launcher-Android-v2.0.0.apk
   ```

   > ℹ️ Güncelleme, aynı imza anahtarıyla yapıldığı için **dünyalarınız, modpack'iniz ve hesaplarınız korunur**.
   > Farklı bir anahtarla imzalanmış bir sürümden geçiş yapıyorsanız önce uygulamayı kaldırmanız gerekir.

### Sistem Gereksinimleri

| Gereksinim | Minimum |
| --- | --- |
| Android | 5.0 (API 21) ve üzeri |
| Mimari | ARM64 (`arm64-v8a`) |
| Depolama | APK ~233 MB; modpack ve oyun dosyaları için ek alan |

## 🎮 Kullanım

### Yerel hesap oluşturma

1. Ana menüde hesap seçicideki **"Hesap Ekle"** alanına dokunun
2. Giriş yöntemi ekranında **LOCAL ACCOUNT** butonuna dokunun (artık tek seçenek budur)
3. Kullanıcı adınızı girin ve **GİRİŞ YAP**'a basın
4. Hesabınız oluşturulur, ana menüde seçili hale gelir — **OYNA**'ya basıp oyuna başlayabilirsiniz

> 📝 **Kullanıcı adı kuralları:** 3–16 karakter; harf, rakam ve alt çizgi (`_`) kullanılabilir.
>
> ℹ️ Yerel hesap; tek oyunculu oyun ve `offline-mode: true` ayarlı sunucularda çalışır. Premium zorunluluğu olan sunucular yerel hesapla giriş kabul etmez.
>
> ⚠️ İlk oyuna giriş denemesinde **"Sodium detected"** uyarısı çıkarsa, modpack içindeki Sodium sürümünün launcher sürümüyle uyumsuz olduğu anlamına gelir. Devam etmek için **DELETE SODIUM AND LAUNCH** butonuna basmanız, modpack'inizden Sodium'u kaldıracağı için karar size aittir.

## 🛠️ Kaynaktan Derleme

### Ön koşullar

- **Java JDK** (apktool ve apksigner için)
- **apktool** — `apktool.jar` (v3.0.3) bu repo ile birlikte gelir
- **Android build-tools** — `zipalign` ve `apksigner` için

### Adımlar

```bash
git clone https://github.com/yoyomytr01/ply-launcher-android.git
cd ply-launcher-android
```

Yamalar `amethyst-decompiled/` içindeki smali dosyalarına zaten uygulanmış durumdadır. Temiz bir decompile üzerinden yamaları yeniden uygulamak isterseniz fix script'lerini şu sırayla çalıştırın (scriptlerdeki proje yolunu kendi dizininizle değiştirin):

```powershell
.\fix_launcheractivity.ps1      # 1) VerifyError düzeltmesi
.\fix2_launcheractivity.ps1     # 2) Arka plan thread'de modpack import
.\fix3_local_account.ps1        # 3) Yerel hesap + Microsoft kaldırma
.\fix3b_local_account.ps1       # 3b) Aynı yamaların kalan adımları
```

Derleme, hizalama ve imzalama:

```bash
# 1) APK'yi derle
java -jar apktool.jar b amethyst-decompiled -o Ply-Launcher-unsigned.apk

# 2) Hizala (Android 15+ / 16K sayfa hizası için -P 16 önerilir)
zipalign -P 16 -f 4 Ply-Launcher-unsigned.apk Ply-Launcher-aligned.apk

# 3) Kendi keystore'unuzla imzala (v1+v2+v3)
apksigner sign --ks <keystore-yolu> --ks-key-alias <alias> \
  --out Ply-Launcher-signed.apk Ply-Launcher-aligned.apk

# 4) Cihaza kur
adb install -r Ply-Launcher-signed.apk
```

> 🔐 **İmza anahtarınız özeldir:** keystore dosyanızı ve parolanızı kesinlikle repo'ya yüklemeyin. Güncellemelerin veri kaybı olmadan kurulabilmesi için aynı anahtarı saklayın.

## 📁 Proje Yapısı

```text
ply-launcher-android/
├── amethyst-decompiled/          # apktool projesi (yamalı smali + kaynaklar)
│   ├── smali/                    #   Java katmanı (LauncherActivity, Tools, fragment'lar…)
│   ├── res/                      #   Arayüz kaynakları ve ikonlar
│   └── assets/                   #   Gömülü modpack ve launcher varlıkları
├── apktool.jar                   # apktool 3.0.3
├── fix_launcheractivity.ps1      # VerifyError düzeltme script'i
├── fix2_launcheractivity.ps1     # Arka plan import düzeltmesi
├── fix3_local_account.ps1        # Yerel hesap yamaları
├── fix3b_local_account.ps1       # Yerel hesap yamaları (devamı)
└── make-android-icons.ps1        # İkon üretim script'i
```

## 📌 Notlar ve Krediler

- Ply Launcher, **Amethyst** (PojavLauncher tabanlı) üzerine geliştirilmiştir; üst projenin tüm emek ve katkıda bulunanlarına teşekkürler.
- Gömülü içerik: **Create: Fly High** modpack'i.
- Bu proje bir hayran yapımıdır; **Mojang, Microsoft veya Amethyst ekipleriyle bağlantılı değildir**. Minecraft, Mojang AB'nin ticari markasıdır.
- Bu repo bir lisans dosyası içermez; kullanımda üst projelerin (Amethyst / PojavLauncher) lisans koşulları geçerlidir.

## 🐛 Sorun Bildirimi

Bir hata ile karşılaşırsanız lütfen **[Issues](https://github.com/yoyomytr01/ply-launcher-android/issues)** üzerinden bildirin. Mümkünse cihaz modelinizi, Android sürümünüzü ve varsa crash log'unuzu (`latestcrash.txt`) ekleyin.

---

<div align="center">
  <sub>Ply Launcher • Android • v2.0.0</sub>
</div>
