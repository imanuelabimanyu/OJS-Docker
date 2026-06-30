; =========================================================
; CONFIG.INC.PHP - Konfigurasi utama Open Journal Systems
; File ini di-mount ke container agar OJS langsung "siap pakai"
; tanpa perlu mengisi form instalasi web setiap kali container dibuat ulang
;
; CATATAN PENTING:
; - Jika ini adalah instalasi PERTAMA KALI, biarkan installed = Off
;   lalu jalankan wizard instalasi via browser (http://localhost:8080)
; - Setelah instalasi berhasil, OJS akan menimpa file ini secara otomatis
;   dengan nilai installed = On dan kredensial database yang benar
; =========================================================

[general]
installed = Off
base_url = "http://localhost:8080"
enable_path_info = On
restful_urls = On

[database]
driver = mysqli
host = db
username = ojs_user
password = ojspassword123
name = ojs_db
port =
persistent = Off
charset = utf8mb4

[files]
files_dir = /var/www/files
public_files_dir = public

[email]
smtp = Off

[security]
force_ssl = Off
force_login_ssl = Off
encryption = sha1

[i18n]
locale = id_ID
client_charset = utf-8
connection_charset = utf-8
database_charset = utf8mb4
