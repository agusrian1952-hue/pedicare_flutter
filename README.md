# PediCare Flutter (Full App)

Aplikasi Flutter **beneran** (bisa di-build jadi **APK Android** & **iOS**) dengan isi topik pertolongan pertama anak (3–5 tahun), Alat P3K, Video, dan Settings.

## Fitur
- Beranda (menu: **Kategori**, **Alat P3K**, **Video Edukasi**, **Setting**)
- **Kategori** + pencarian + filter kategori; halaman **Detail Topik** lengkap gejala & langkah.
- **Alat P3K**: daftar lengkap kotak P3K.
- **Video**: link ke pencarian YouTube per topik.
- **Settings**: **Dark mode** (persist via `shared_preferences`) & email profil (opsional).

## Cara build APK (Android)
1. Install **Flutter SDK** & **Android Studio** (dengan Android SDK).
2. Buat proyek:
   ```bash
   flutter create pedicare_app
   cd pedicare_app
   ```
3. **Salin isi paket ini** ke proyek:
   - Ganti folder `lib/` dengan `lib/` dari paket ini.
   - Timpa `pubspec.yaml` dengan yang di paket ini.
   - Tambahkan folder `assets/` (gambar banner).
4. Jalankan:
   ```bash
   flutter pub get
   flutter run
   ```
5. Build release APK:
   ```bash
   flutter build apk --release
   ```
   Hasil: `build/app/outputs/flutter-apk/app-release.apk`

## Build iOS
- Perlu **macOS + Xcode**.
- Jalankan `flutter pub get` → `flutter build ios --release`.
- Buka `ios/` di Xcode untuk signing & distribusi TestFlight/App Store.

## Catatan keselamatan
Aplikasi edukasi; bukan pengganti nasihat medis. Darurat: 112/119.
