# 🎓 SIMADA – Sistem Manajemen Data Mahasiswa

> UJK Junior Web Programmer  
> Tema: **Sistem Manajemen Data Mahasiswa**

---

## 👤 Identitas Mahasiswa

| Field         | Isi                  |
| ------------- | -------------------- |
| Nama          | _Adnan Hanafi_       |
| NIM           | _220103111_          |
| Kelas         | _TI22A4_             |
| Program Studi | _Teknik Informatika_ |
| Universitas   | _UDB Surakarta_      |

---

## 📋 Penjelasan Tema Kasus

Aplikasi **SIMADA** adalah sistem berbasis web untuk mengelola data mahasiswa pada sebuah perguruan tinggi. Sistem ini memungkinkan admin untuk melihat, menambah, mengubah, dan menghapus data mahasiswa secara efisien.

### Fitur Utama

- 🔐 **Autentikasi Login** – Halaman login dengan enkripsi password bcrypt
- 📊 **Dashboard** – Statistik ringkasan: total mahasiswa, status aktif/cuti/lulus, rata-rata IPK, serta grafik distribusi jurusan dan status
- 🎓 **CRUD Mahasiswa** – Tambah, tampilkan, ubah, dan hapus data mahasiswa
- 🔍 **Pencarian** – Filter data berdasarkan NIM, nama, atau jurusan

---

## 🗄️ Struktur Database

```
db_mahasiswa
├── users       (autentikasi – 1 akun admin)
└── mahasiswa   (tabel bisnis utama)
```

### Tabel `users`

| Kolom        | Tipe         | Keterangan          |
| ------------ | ------------ | ------------------- |
| id           | INT (PK, AI) | Primary key         |
| username     | VARCHAR(50)  | Unique, untuk login |
| password     | VARCHAR(255) | Bcrypt hashed       |
| nama_lengkap | VARCHAR(100) | Nama tampilan       |
| created_at   | TIMESTAMP    | Waktu dibuat        |

### Tabel `mahasiswa`

| Kolom      | Tipe         | Keterangan                |
| ---------- | ------------ | ------------------------- |
| id         | INT (PK, AI) | Primary key               |
| nim        | VARCHAR(20)  | Nomor Induk Mahasiswa     |
| nama       | VARCHAR(100) | Nama lengkap              |
| email      | VARCHAR(100) | Email unik                |
| no_hp      | VARCHAR(15)  | Nomor HP                  |
| jurusan    | ENUM         | Pilihan jurusan           |
| angkatan   | YEAR         | Tahun angkatan            |
| ipk        | DECIMAL(3,2) | Indeks Prestasi Kumulatif |
| status     | ENUM         | Aktif/Cuti/Lulus/DO       |
| created_at | TIMESTAMP    | Waktu dibuat              |
| updated_at | TIMESTAMP    | Waktu diperbarui          |

---

## 🛠️ Teknologi

| Layer    | Teknologi            |
| -------- | -------------------- |
| Frontend | Streamlit (Python)   |
| Backend  | Python 3.11+         |
| Database | MySQL via phpMyAdmin |
| Auth     | Session + bcrypt     |

---

## 🚀 Cara Menjalankan

### 1. Import Database

1. Buka **phpMyAdmin** → http://localhost/phpmyadmin
2. Klik **Import** → pilih file `database.sql`
3. Klik **Go**

### 2. Install Dependencies

```bash
pip install -r requirements.txt
```

### 3. Konfigurasi Database

Edit file `config/db.py`:

```python
DB_CONFIG = {
    "host":     "localhost",
    "user":     "root",
    "password": "",          # sesuaikan
    "database": "db_mahasiswa",
}
```

### 4. Jalankan Aplikasi

```bash
streamlit run app.py
```

Akses di browser: **http://localhost:8501**

### 5. Login

```
Username : admin
Password : admin123
```

---

## 📁 Struktur Folder

```
simada/
├── app.py                    # Entry point Streamlit
├── requirements.txt          # Dependencies Python
├── generate_hash.py          # Helper generate bcrypt hash
├── database.sql              # Export database MySQL
├── README.md
├── config/
│   ├── __init__.py
│   └── db.py                 # Konfigurasi koneksi MySQL
├── utils/
│   ├── __init__.py
│   ├── auth.py               # Login, logout, session guard
│   └── mahasiswa_crud.py     # Operasi CRUD tabel mahasiswa
└── pages_app/
    ├── __init__.py
    ├── login_page.py         # Halaman login
    ├── dashboard_page.py     # Dashboard statistik
    └── mahasiswa_page.py     # Halaman CRUD mahasiswa
```
