# 🖥️ Disk Monitor Bot

Bot Telegram untuk monitoring storage server Linux secara otomatis. Kirim notifikasi ketika storage tersisa ≤ 10GB (atau sesuai konfigurasi).

## ✨ Fitur

- ✅ Monitor disk usage secara otomatis via cron job
- ✅ Notifikasi Telegram ketika storage kritis
- ✅ Konfigurasi via file `.env` (token aman, tidak hardcode)
- ✅ Menampilkan info lengkap: total, used, available, persentase
- ✅ Zero dependency — hanya butuh `bash` dan `curl`

## 📋 Kebutuhan

- Linux (Ubuntu/Debian)
- `curl` terinstall
- Bot Telegram (buat via [@BotFather](https://t.me/BotFather))
- Chat ID Telegram (cek via [@userinfobot](https://t.me/userinfobot))

## 🚀 Instalasi

### 1. Clone repo

```bash
git clone https://github.com/Ahmadfadli36/disk-monitor-bot.git
cd disk-monitor-bot
```

### 2. Setup konfigurasi

```bash
cp .env.example .env
nano .env
```

Isi nilai berikut di file `.env`:

```env
TELEGRAM_TOKEN=your_bot_token_here
TELEGRAM_CHAT_ID=your_chat_id_here
DISK_THRESHOLD=10
MOUNT_POINT=/
SERVER_NAME=dev-server
```

### 3. Copy script ke sistem

```bash
sudo cp disk-monitor.sh /usr/local/bin/disk-monitor.sh
sudo cp .env /usr/local/bin/.env
sudo chmod +x /usr/local/bin/disk-monitor.sh
```

### 4. Test manual

```bash
bash /usr/local/bin/disk-monitor.sh
```

### 5. Setup cron job (tiap hari jam 09:00 WIB)

```bash
crontab -e
```

Tambahkan:

```
0 2 * * * /usr/local/bin/disk-monitor.sh >> /var/log/disk-monitor.log 2>&1
```

> **Catatan:** Server menggunakan timezone UTC, jam 09:00 WIB = 02:00 UTC

## 📱 Contoh Notifikasi

```
⚠️ PERINGATAN STORAGE SERVER

🖥 Server: dev-server
💾 Filesystem: /
📦 Total: 100GB
🔴 Used: 91GB (91%)
🟢 Available: 9GB

⚡ Segera lakukan pembersihan atau penambahan storage!
```

## ⚙️ Konfigurasi

| Variable | Default | Keterangan |
|----------|---------|------------|
| `TELEGRAM_TOKEN` | - | Token bot dari @BotFather |
| `TELEGRAM_CHAT_ID` | - | Chat ID dari @userinfobot |
| `DISK_THRESHOLD` | `10` | Batas minimum storage (GB) |
| `MOUNT_POINT` | `/` | Filesystem yang dimonitor |
| `SERVER_NAME` | hostname | Nama server di notifikasi |

## 🔒 Keamanan

- **Jangan pernah** commit file `.env` ke GitHub
- File `.env` sudah ada di `.gitignore`
- Revoke token lama jika tidak sengaja ter-expose

## 👤 Author

**Ahmad Fadli** — System Administrator @ Universitas Sains Indonesia  
GitHub: [@Ahmadfadli36](https://github.com/Ahmadfadli36)
