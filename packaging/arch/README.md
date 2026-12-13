# Arch Linux paketi

Bu dizin, Ply Launcher'ı Arch Linux için `pacman` paketi olarak derlemek üzere
hazırlanmıştır.

## Gereksinimler

```bash
sudo pacman -S --needed base-devel rust nodejs npm webkit2gtk-4.1 \
  libappindicator-gtk3 librsvg patchelf
```

## Derleme

```bash
chmod +x make-source.sh
./make-source.sh
makepkg -si
```

`make-source.sh`, proje kökünden yerel bir kaynak arşivi oluşturur. `PKGBUILD`
Tauri'nin `.deb` çıktısını üretir ve içeriğini Arch paketine aktarır.

`makepkg` root olarak çalıştırılmamalıdır. Paket adı `ply-launcher` olur.

## Notlar

- Oyun verileri `~/.local/share/PlyLauncher` altında tutulur.
- Java 21 sistemde yoksa launcher Temurin JRE 21'i indirir.
- Paketle kurulan sürümlerde otomatik güncelleme kapalıdır; güncelleme
  `sudo pacman -Syu` veya AUR paketi üzerinden yapılır.
- AppImage tercih ediliyorsa proje kökünde `./build-linux.sh` çalıştırılabilir.
