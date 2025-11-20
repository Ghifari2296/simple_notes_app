# Simple Notes App – Assessment II Pemrograman Mobile  
**Universitas Ary Ginanjar | Semester Ganjil 2025/2026**

---

## 🧑‍💻 Anggota Tim
- **Ghifari Alif Auladi** (NIM: 2310130006)  
  *Solo Developer*

---

## 🌿 Tema Aplikasi  
**Simple Notes App**  
Aplikasi untuk mencatat ide, tugas, atau hal penting dalam bentuk catatan singkat — dikembangkan dari **Assessment I**, dengan penambahan fitur lanjutan sesuai Assessment II.

---

## ✨ Deskripsi Fitur  
Aplikasi ini memenuhi semua kriteria Assessment II dengan:

| Kelompok Fitur | Implementasi |
|----------------|--------------|
| **🔐 Login Page** | Autentikasi pengguna sederhana dengan validasi email & password |
| **🌓 Light/Dark Mode** | Toggle tema real-time, disimpan persisten |
| **🗃️ CRUD Data** | Operasi tambah, tampil, hapus, dan undo menggunakan `List<Note>` in-memory |
| **💾 SharedPreferences** | Menyimpan: status login, preferensi tema, dan *last input* (judul & deskripsi terakhir) |
| **🎨 UI & Widget Dasar** | Menggunakan `Scaffold`, `AppBar`, `Card`, `ListView`, `AlertDialog`, `FloatingActionButton`, `SnackBar`, dll |

---

## 👤 Pembagian Tugas  
- **Ghifari Alif Auladi (2310130006)**:  
  - Perancangan UI/UX & wireframe  
  - Implementasi logika CRUD menggunakan `List`  
  - Integrasi `SharedPreferences` untuk persistensi preferensi  
  - Pengembangan fitur Login & Light/Dark Mode  
  - Pembuatan dokumentasi (`README.md`) dan pengujian  
  - Manajemen proyek & submission ke GitHub  

---

## 📝 Penjelasan Fitur

### 🔐 Fitur Login Page  
- Pengguna memasukkan **email** (`user@example.com`) dan **password** (`password123`)  
- Validasi:  
  - Email wajib format `xxx@xxx.xxx`  
  - Password minimal 6 karakter  
- Jika login berhasil:  
  - Status login (`is_logged_in = true`) disimpan ke `SharedPreferences`  
  - Aplikasi langsung beralih ke halaman utama  
- Jika gagal:  
  - Tampilkan `SnackBar` error: *“❌ Email/Password salah”*

---

### 🌓 Light/Dark Mode  
- Toggle tersedia di `AppBar` (ikon ☀️/🌙)  
- Saat di-klik:  
  - Tema langsung berubah (light ↔ dark)  
  - Preferensi (`theme_mode = 'dark'` / `'light'`) disimpan ke `SharedPreferences`  
  - Tampilan Snackbar konfirmasi: *“Tema beralih ke Dark Mode”*  
- Konsistensi UI:  
  - Warna utama tetap **teal**, namun background & teks menyesuaikan kontras  
  - Semua komponen (Card, TextField, FAB) responsif terhadap mode

---

### 💾 Implementasi SharedPreferences & List

#### 📦 Data Persisten (`SharedPreferences`)
| Key | Isi | Tujuan |
|-----|-----|--------|
| `is_logged_in` | `bool` | Simpan status login antar-sesi |
| `theme_mode` | `'light'` / `'dark'` | Simpan preferensi tema |
| `last_title` | `String` | Simpan judul catatan terakhir |
| `last_desc` | `String` | Simpan deskripsi catatan terakhir |

#### 🗃️ Data Sementara (`List<Note>`)
- Disimpan dalam variabel `_notes = []` di `_NotesPageState`  
- Hanya bertahan selama sesi aplikasi berjalan (**in-memory**)  
- Operasi CRUD dilakukan langsung pada `List`:  
  - **Tambah**: `notes.insert(0, Note(...))`  
  - **Hapus**: `notes.removeAt(index)`  
  - **Undo**: `notes.insert(index, deletedNote)`  
- Setiap operasi diikuti `setState()` agar UI otomatis ter-update

> ✅ **Sesuai Assessment I & II**:  
> - *“Data tidak perlu disimpan ke database — cukup tersimpan sementara dalam memori”*  
> - *“Aplikasi menggunakan List untuk menampilkan, menyimpan, menambah, dan menghapus data”*

---

## 📸 Screenshot (5 Halaman)

| No | Deskripsi | File |
|----|-----------|------|
| 1 | **Login Page** – Form masuk pengguna | `screenshots/login_page.png` |
| 2 | **Home Page (Light Mode)** – Daftar catatan | `screenshots/home_light.png` |
| 3 | **Add Note Dialog** – Input judul & deskripsi | `screenshots/add_note_dialog.png` |
| 4 | **Home Page (Dark Mode)** – Tampilan gelap | `screenshots/home_dark.png` |
| 5 | **Snackbar Konfirmasi** – Setelah ubah tema | `screenshots/theme_changed_snackbar.png` |

📁 *Semua screenshot tersedia di folder `screenshots/`*

---

## 🔄 Alur Penyimpanan Data  
1. **Aplikasi dibuka**  
   → Baca `SharedPreferences`: status login & tema  
   → Jika login: tampilkan halaman utama  
   → Jika tidak: arahkan ke `LoginPage`  

2. **Login berhasil**  
   → Simpan `is_logged_in = true`  
   → Navigasi ke `NotesPage`  

3. **Tambah catatan**  
   → Data disimpan ke `List<Note>` (in-memory)  
   → `last_title` & `last_desc` disimpan ke `SharedPreferences` *(opsional)*  

4. **Ganti tema**  
   → Simpan `theme_mode` ke `SharedPreferences`  

5. **Restart aplikasi**  
   → Login & tema tetap sesuai preferensi sebelumnya  
   → Catatan **tidak tersimpan** (sesuai Assessment I: hanya di memori)

---

## 📁 Struktur Proyek
simple_notes_app/
├── lib/
│ ├── main.dart
│ ├── login_page.dart
│ ├── notes_page.dart
│ ├── models/note.dart
│ ├── services/
│ │ ├── auth_service.dart
│ │ ├── theme_service.dart
│ │ └── database_helper.dart (opsional)
│ └── utils/preference_keys.dart
├── pubspec.yaml
├── README.md
└── screenshots/
├── login_page.png
├── home_light.png
├── home_dark.png
├── add_note_dialog.png
└── theme_changed_snackbar.png

---

> 💚 Dibuat dengan:  
> `Flutter 3.24.0` • `Dart 3.5.0` • `shared_preferences ^2.3.2` • `google_fonts ^6.2.1`  
>  
> *“Integrity is doing the right thing, even when no one is watching.”* — Charles Marshall  
> **Assessment II | KBPR303 – Pemrograman Mobile | Universitas Ary Ginanjar**