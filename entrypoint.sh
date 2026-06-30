version: "3.8"

# =========================================================
#  DOCKER COMPOSE - OPEN JOURNAL SYSTEMS (OJS) 3.3
#  Studi Kasus: Sistem Pengelolaan Jurnal Ilmiah
# =========================================================
#  Service yang dijalankan:
#  1. ojs        -> Aplikasi OJS (PHP + Apache), custom image
#  2. db         -> MySQL 8.0 sebagai database OJS
#  3. phpmyadmin -> Tools GUI untuk inspeksi database (opsional, untuk demo)
# =========================================================

services:
  # -----------------------------------------------------
  # 1. SERVICE DATABASE (MySQL)
  # -----------------------------------------------------
  db:
    image: mysql:8.0
    container_name: ojs_db
    restart: unless-stopped
    command: --default-authentication-plugin=mysql_native_password
    environment:
      MYSQL_ROOT_PASSWORD: ${MYSQL_ROOT_PASSWORD}
      MYSQL_DATABASE: ${MYSQL_DATABASE}
      MYSQL_USER: ${MYSQL_USER}
      MYSQL_PASSWORD: ${MYSQL_PASSWORD}
    volumes:
      - ojs_db_data:/var/lib/mysql
    networks:
      - ojs_network
    healthcheck:
      test: ["CMD", "mysqladmin", "ping", "-h", "localhost", "-u", "root", "-p${MYSQL_ROOT_PASSWORD}"]
      interval: 10s
      timeout: 5s
      retries: 5

  # -----------------------------------------------------
  # 2. SERVICE APLIKASI OJS (custom build)
  # -----------------------------------------------------
  ojs:
    build:
      context: .
      dockerfile: Dockerfile
    container_name: ojs_app
    restart: unless-stopped
    depends_on:
      db:
        condition: service_healthy
    environment:
      OJS_DB_HOST: db
      OJS_DB_NAME: ${MYSQL_DATABASE}
      OJS_DB_USER: ${MYSQL_USER}
      OJS_DB_PASSWORD: ${MYSQL_PASSWORD}
    ports:
      - "8080:80"
    volumes:
      - ojs_files:/var/www/files          # Folder penyimpanan file submission jurnal
      - ojs_public:/var/www/html/public   # Folder cover, gambar issue, dsb
      - ./config/config.inc.php:/var/www/html/config.inc.php  # Override config jika sudah pernah install
    networks:
      - ojs_network

  # -----------------------------------------------------
  # 3. SERVICE PHPMYADMIN (opsional, untuk monitoring/demo)
  # -----------------------------------------------------
  phpmyadmin:
    image: phpmyadmin:5.2
    container_name: ojs_phpmyadmin
    restart: unless-stopped
    depends_on:
      - db
    environment:
      PMA_HOST: db
      PMA_USER: root
      PMA_PASSWORD: ${MYSQL_ROOT_PASSWORD}
    ports:
      - "8081:80"
    networks:
      - ojs_network

# -----------------------------------------------------
# VOLUMES: agar data tidak hilang saat container dihapus
# -----------------------------------------------------
volumes:
  ojs_db_data:
  ojs_files:
  ojs_public:

# -----------------------------------------------------
# NETWORK: agar antar container bisa saling komunikasi
# secara terisolasi dari container lain di luar project
# -----------------------------------------------------
networks:
  ojs_network:
    driver: bridge
