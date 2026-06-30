# Implementasi Docker untuk Sistem Pengelolaan Jurnal (OJS)

Proyek ini berisi implementasi containerization menggunakan Docker untuk
menjalankan **Open Journal Systems (OJS) 3.3.0** — perangkat lunak open
source untuk pengelolaan jurnal ilmiah (submission, review, publikasi).

## Struktur Proyek

```
ojs-docker/
├── docker-compose.yml      # Orkestrasi 3 service: ojs, db, phpmyadmin
├── Dockerfile              # Custom image OJS (PHP 7.4 + Apache)
├── entrypoint.sh           # Script inisialisasi container saat start
├── .env.example            # Contoh environment variables
└── config/
    ├── php-custom.ini      # Konfigurasi PHP (upload size, memory, dll)
    └── config.inc.php      # Konfigurasi aplikasi OJS
```

## Cara Menjalankan

```bash
# 1. Copy file environment
cp .env.example .env

# 2. (Opsional) Sesuaikan password di .env

# 3. Build & jalankan seluruh stack
docker compose up -d --build

# 4. Cek status container
docker compose ps

# 5. Akses aplikasi
# OJS         -> http://localhost:8080
# phpMyAdmin  -> http://localhost:8081
```

Pada akses pertama kali, OJS akan menampilkan **wizard instalasi** berbasis
web. Isi sesuai kredensial database pada file `.env`, dengan **Database
Host = `db`** (nama service, bukan `localhost`).

## Menghentikan & Membersihkan

```bash
docker compose down          # Stop container, volume tetap ada
docker compose down -v       # Stop container DAN hapus semua volume/data
```

## Catatan

- Data jurnal (submission, file, database) disimpan di Docker volume
  (`ojs_db_data`, `ojs_files`, `ojs_public`) sehingga tetap ada walau
  container dihapus dan dibuat ulang.
- Untuk demo/presentasi, phpMyAdmin disediakan agar struktur tabel database
  OJS bisa diperlihatkan secara visual.
