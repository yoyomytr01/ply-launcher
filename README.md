<div align="center">

<img src="src-tauri/icons/icon.png" width="112" alt="Ply Launcher ikonu" />

# Ply Launcher (Windows)

**Windows için Tauri 2 + Rust + TypeScript tabanlı, gömülü modpack destekli Minecraft NeoForge başlatıcısı.**

[![Version](https://img.shields.io/github/v/release/yoyomytr01/ply-launcher?label=S%C3%BCr%C3%BCm&color=2ea44f)](https://github.com/yoyomytr01/ply-launcher/releases/latest)
[![Downloads](https://img.shields.io/github/downloads/yoyomytr01/ply-launcher/total?label=%C4%B0ndirme&color=0969da)](https://github.com/yoyomytr01/ply-launcher/releases)
![Platform](https://img.shields.io/badge/Platform-Windows%2010%2F11%20(x64)-0078D6)
![Stack](https://img.shields.io/badge/Altyap%C4%B1-Tauri%202%20%E2%80%A2%20Rust%20%E2%80%A2%20TS-DEA584)
![Minecraft](https://img.shields.io/badge/Minecraft-1.21.1%20%2B%20NeoForge-55A630)

**Diğer Platformlar:** [Linux / Arch](https://github.com/yoyomytr01/ply-launcher-linux) • [Android](https://github.com/yoyomytr01/ply-launcher-android)

</div>

---

> **Ply Launcher**, `acted-tumor.tun.ply.gg` sunucusu ve **Create: Fly High 4.0.0** modpack'i için özel olarak geliştirilmiş, kurulum gerektirmeyen veya tek tıkla kurulabilen hafif ve modern Windows başlatıcısıdır. İlk açılışta **Java 21**, **Minecraft 1.21.1**, **NeoForge 21.1.243** ve tüm modları otomatik hazırlar.

---

## ✨ Özellikler

- **📦 Gömülü Modpack (Create: Fly High 4.0.0):** `create-fly-high-4.0.0.mrpack` doğrudan uygulamaya gömülüdür; ilk oyunda ~200 mod dosyası (~508 MB) otomatik indirilir ve **SHA1 doğrulaması** ile kontrol edilir.
- **⚡ Otomatik Kurulum:** Java 21 (**Eclipse Temurin JRE 21**), Minecraft 1.21.1 ve NeoForge 21.1.243 tek tıkla indirilir ve kurulur; kullanıcının elle Java veya NeoForge kurması gerekmez.
- **🌐 Tek Tıkla Sunucu Bağlantısı:** `--quickPlayMultiplayer` desteğiyle oyuna doğrudan `acted-tumor.tun.ply.gg` sunucusuna bağlı olarak başlanabilir.
- **👤 Çift Giriş Modu:** **Offline (yerel kullanıcı adı)** ve **Microsoft (Device Code OAuth)** giriş yöntemlerini destekler.
- **🔄 Otomatik Güncelleme & Haber Akışı:** Uzak JSON üzerinden haber duyuruları ve yeni sürümlerde NSIS `/S` ile sessiz otomatik güncelleme desteği (`update.example.json`).
- **🛠️ Özelleştirilebilir Ayarlar:** RAM miktarı (varsayılan/önerilen `6144 MB`), JVM argümanları, pencere çözünürlüğü, sunucu adresi ve özel `.mrpack` / manifest URL'si.

---

## 📥 İndirme ve Kurulum

En güncel sürümü [**Releases**](https://github.com/yoyomytr01/ply-launcher/releases/latest) sayfasından indirebilirsiniz:

| Paket | Dosya | Boyut | Açıklama |
| --- | --- | --- | --- |
| **Kurulum (Önerilen)** | `Ply-Launcher_0.1.0_x64-setup.exe` | ~72 MB | NSIS yükleyici, Başlat Menüsü kısayolu ve otomatik güncelleme desteği |
| **Taşınabilir (Portable)** | `Ply-Launcher_0.1.0_x64-portable.exe` | ~5 MB | Kurulum gerektirmez, doğrudan çalıştırılır (Windows WebView2 gerektirir) |

### Kurulum Adımları

1. `Ply-Launcher_0.1.0_x64-setup.exe` dosyasını indirin ve çalıştırın.
2. Windows SmartScreen uyarısı çıkarsa **Ek bilgi → Yine de çalıştır** seçeneğini kullanın.
3. Başlatıcıyı açın, **Offline** kullanıcı adınızı girin (veya Microsoft hesabınızla giriş yapın) ve **Oyna** butonuna basın.
4. İlk kurulumda Java 21, NeoForge ve Create: Fly High modları otomatik indirilip doğrulanacaktır.

---

## 💻 Sistem Gereksinimleri

| Bileşen | Minimum / Önerilen |
| --- | --- |
| **İşletim Sistemi** | Windows 10 / Windows 11 (64-bit) |
| **WebView** | Microsoft Edge WebView2 Runtime *(Windows 11'de hazır gelir)* |
| **RAM** | En az 8 GB sistem belleği *(oyun için 6144 MB ayrılması önerilir)* |
| **Depolama** | Kurulum + modpack + oyun verileri için ~4 GB boş alan |
| **Ağ** | İlk modpack/runtime kurulumu ve sunucu bağlantısı için internet |

---

## ⚙️ Yapılandırma ve Veri Klasörleri

Tüm launcher verileri varsayılan olarak şu dizinde saklanır:

```text
%APPDATA%\PlyLauncher\
├── config.json      # RAM, JVM, hesap, sunucu ve manifest ayarları
├── runtime\         # Otomatik indirilen Temurin JRE 21
└── minecraft\       # Minecraft 1.21.1, NeoForge, mods, saves, config
```

### Uzak Manifest, Haber ve Güncelleme Yapısı

Launcher; modpack kurulumu, haber kartları ve otomatik güncelleme için örnek şablonları içerir:

- **`modpack.example.json`** — Gömülü `.mrpack` dışında harici `.mrpack` veya eski JSON mod manifest URL'si tanımlama
- **`news.example.json`** — Başlatıcı ana ekranında gösterilecek duyuru ve yama notları
- **`update.example.json`** — Sürüm kontrolü ve sessiz NSIS yükleyici (`/S`) güncelleme tanımı
- **`config.example.json`** — `ramMb` (`6144`), `serverHost`, `manifestUrl`, `newsUrl`, `updateUrl` varsayılanları

### Microsoft Girişi (İsteğe Bağlı Azure Yapılandırması)

Device Code akışını kendi Azure uygulamanızla kullanmak için:

1. [Azure Portal → App registrations](https://portal.azure.com/#view/Microsoft_AAD_RegisteredApps/ApplicationsListBlade) üzerinden yeni bir uygulama oluşturun.
2. **Supported account types:** *Personal Microsoft accounts only* seçin.
3. **Authentication → Advanced settings → Allow public client flows:** **Yes** yapın.
4. Oluşan **Application (client) ID** değerini launcher ayarlarındaki **Microsoft Client ID** alanına girin.

---

## 🛠️ Kaynaktan Derleme

Projeyi yerel ortamınızda derlemek için **Node.js**, **Rust (MSVC toolchain)** ve **WebView2** kurulu olmalıdır:

```powershell
# Bağımlılıkları yükle
npm.cmd install

# Geliştirme modunda çalıştır
npm.cmd run tauri dev

# Yalnızca arayüzü (Vite) geliştir
npm.cmd run dev

# Üretim derlemesi ve NSIS kurulum paketi üret
npm.cmd run tauri build
```

Derleme çıktıları şu konumlarda oluşturulur:
- Çalıştırılabilir dosya: `src-tauri\target\release\ply-launcher.exe`
- Kurulum paketi: `src-tauri\target\release\bundle\nsis\Ply Launcher_0.1.0_x64-setup.exe`

---

## 📁 Proje Yapısı

```text
ply-launcher/
├── README.md
├── index.html                  # Tauri uygulama giriş HTML'i
├── package.json                # Vite + Tauri CLI betikleri
├── tsconfig.json               # TypeScript yapılandırması
├── vite.config.ts              # Vite derleme yapılandırması
├── make-icon.ps1               # İkon dönüştürme betiği
├── config.example.json         # Örnek kullanıcı yapılandırması
├── modpack.example.json        # Örnek modpack manifesti
├── news.example.json           # Örnek haber akışı
├── update.example.json         # Örnek otomatik güncelleme manifesti
├── public/                     # Statik arayüz varlıkları
├── src/
│   ├── main.ts                 # Arayüz mantığı ve Tauri IPC çağrıları
│   └── styles.css              # Başlatıcı arayüz stilleri
└── src-tauri/
    ├── Cargo.toml              # Rust bağımlılıkları
    ├── tauri.conf.json         # Tauri pencere, bundle ve kaynak ayarları
    ├── capabilities/           # Tauri v2 izin tanımları
    ├── icons/                  # Uygulama ikonları (.ico, .png)
    ├── resources/
    │   └── create-fly-high-4.0.0.mrpack
    └── src/                    # Rust backend (indirme, SHA1, Java/NeoForge, launch)
```

---

## 📌 Notlar ve Krediler

- **Altyapı:** [Tauri 2](https://tauri.app/) + Rust + TypeScript
- **Java Runtime:** [Eclipse Temurin JRE 21](https://adoptium.net/)
- **Mod Yükleyici:** [NeoForge](https://neoforged.net/) (Minecraft `1.21.1`)
- **Gömülü Modpack:** Create: Fly High `4.0.0`

---

## 🐛 Sorun Bildirimi

Hata karşılaşırsanız [Issues](https://github.com/yoyomytr01/ply-launcher/issues) üzerinden işletim sistemi sürümünüzü, hata mesajını ve varsa `%APPDATA%\PlyLauncher\` altındaki log detaylarını paylaşabilirsiniz.

---

<div align="center">

**Ply Launcher** • *Windows (x64) için hazırlandı*

</div>
