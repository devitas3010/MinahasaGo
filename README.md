📘 README.md – Project MinahasaGo (FINAL)
📌 1. Tujuan README ini

Dokumen ini dibuat agar anggota tim (terutama di Minahasa) dapat:

Menjalankan backend Serverpod

Menjalankan aplikasi Flutter

Menggunakan fitur login, peta, destinasi, dan realtime group

Tanpa error versi dependency

📂 2. Struktur Project (WAJIB dipertahankan)
minahasago/
│
├── minahasago_server/        # Backend Serverpod
├── minahasago_client/        # Client generated Serverpod
├── minahasago_flutter/       # Aplikasi Flutter
└── README.md                 # ⬅️ FILE INI


❗ Jangan mengubah nama folder

🧰 3. Prasyarat (Install Sekali)
A. Tools Wajib

Flutter SDK (stable)

Dart SDK (ikut Flutter)

Docker Desktop

PostgreSQL via Docker

Git

Android Studio + Emulator

Cek:

flutter doctor
docker --version

B. Serverpod CLI (WAJIB versi sama)
dart pub global activate serverpod_cli 3.2.2
serverpod --version


Pastikan:

Serverpod CLI version 3.2.2

🗄️ 4. Setup Database (PostgreSQL via Docker)

Masuk folder server:

cd minahasago_server


Jalankan database:

docker compose up -d


Cek:

docker ps


Harus ada container postgres RUNNING.

🚀 5. Menjalankan Backend (Serverpod)
cd minahasago_server
dart pub get
serverpod run start


Jika sukses, akan muncul:

SERVERPOD initialized
Listening on http://localhost:8080


⚠️ Jangan tutup terminal ini saat testing

📦 6. Setup Client (Generated Code)
cd ../minahasago_client
dart pub get


❗ Jangan edit file di folder ini manual

📱 7. Menjalankan Aplikasi Flutter
cd ../minahasago_flutter
flutter pub get
flutter run


Gunakan Android Emulator.

🔐 8. Login & OTP

Signup → OTP akan muncul di terminal server

Copy OTP → Verify di aplikasi

Jika berhasil → langsung masuk Home (Map)

🗺️ 9. Fitur Utama yang Aktif

✅ Login Email + OTP

✅ Peta OpenStreetMap

✅ 120+ destinasi wisata dari database

✅ Marker clustering

✅ Realtime lokasi anggota group

✅ Routing OSRM (mode produksi)

✅ Auto-login (session tersimpan)

🧪 10. Testing Realtime Group

Gunakan 2 emulator:

Login akun A → buat group

Login akun B → join group

Aktifkan GPS

Marker akan muncul realtime

⚠️ 11. Aturan Tim (PENTING)
❌ JANGAN lakukan:
flutter pub upgrade
dart pub upgrade

✅ BOLEH:
flutter pub get
dart pub get

📌 Pubspec.lock

WAJIB ada

Jangan dihapus

Menjamin versi dependency sama

🧹 12. Jika Terjadi Error

Coba urutan ini:

flutter clean
flutter pub get
flutter run


Untuk server:

CTRL + C
serverpod run start

👥 13. Catatan Kolaborasi

Project ini sudah LOCK versi (Serverpod 3.2.2)

Aman dikirim via ZIP / Google Drive / Git

Semua anggota tim harus mengikuti README ini