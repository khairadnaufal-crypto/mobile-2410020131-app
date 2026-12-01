# Aplikasi Mobile CRUD Data Mekanik (`mobile-2410020131-app`)

**Nama:** Muhammad Naufal Khairad  
**NPM:** 2410020131  
**Program Studi:** Sistem Informasi — Fakultas Teknologi Informasi, UNISKA Banjarmasin  

## Deskripsi Proyek
Aplikasi mobile berbasis **Flutter** dengan *State Management* **GetX** yang terintegrasi dengan layanan **REST API Laravel** (`mobile-2410020131-api`) dan basis data **MySQL** (`mobile_2410020131`).

## Fitur Utama (CRUD)
- **Read (`GET /api/mekanik`):** Menampilkan daftar seluruh data mekanik beserta indikator status pekerjaan (`Ready` / `Busy`) dan dukungan *pull-to-refresh*.
- **Create (`POST /api/mekanik`):** Menambahkan data mekanik baru dengan kode kunci utama `Id_mecanic` kustom (non-auto-increment).
- **Update (`PUT /api/mekanik/{id}`):** Memperbarui biodata serta status mekanik dengan kolom `Id_mecanic` terkunci (*read-only*).
- **Delete (`DELETE /api/mekanik/{id}`):** Menghapus data mekanik melalui kotak dialog konfirmasi (`Get.defaultDialog`).

## Konfigurasi Lingkungan (macOS)
- **Frontend:** Flutter (GetX, `http`) — endpoint Android Emulator mengarah ke `http://10.0.2.2:8000/api/mekanik`.
- **Backend & Database:** Laravel REST API (`php artisan serve` / Laravel Herd) dan MySQL via XAMPP / phpMyAdmin.
