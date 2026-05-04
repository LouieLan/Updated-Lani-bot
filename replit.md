# WhatsApp Bot (Baileys)

Bot WhatsApp berbasis perintah yang berjalan 24 jam di Replit menggunakan library Baileys.

## Struktur Project

```
artifacts/api-server/
  src/
    index.ts          — Entry point, menjalankan Express + WhatsApp bot
    app.ts            — Express setup
    lib/
      whatsapp.ts     — Manajemen koneksi Baileys (QR, reconnect, session)
      commands.ts     — Handler perintah bot
      logger.ts       — Logger (pino)
    routes/
      whatsapp.ts     — API: GET /api/wa/qr, GET /api/wa/status
      health.ts       — Health check
      index.ts        — Router utama
  wa-auth/            — Folder session WhatsApp (jangan dihapus setelah login)
```

## Cara Login

1. Buka halaman **`/api/wa/qr`** di preview
2. Scan QR code dengan WhatsApp (Perangkat Tertaut → Tautkan Perangkat)
3. Bot akan otomatis terhubung dan session tersimpan di folder `wa-auth/`
4. Setelah login, tidak perlu scan ulang meski server di-restart

## API Endpoints

| Endpoint         | Keterangan                        |
|-----------------|-----------------------------------|
| `GET /api/wa/qr`     | Halaman QR code (HTML / JSON)     |
| `GET /api/wa/status` | Status koneksi bot                |

## Perintah Bot

| Perintah   | Fungsi                              |
|-----------|-------------------------------------|
| `!ping`   | Tes bot aktif                       |
| `!help`   | Daftar semua perintah               |
| `!info`   | Info bot & uptime                   |
| `!owner`  | Tampilkan nomor owner (dari env)    |
| `!sticker`| Panduan membuat stiker              |

## Konfigurasi

- `OWNER_NUMBER` — (opsional) Nomor HP owner, set di Secrets/Environment Variables

## Menambah Perintah Baru

Edit `artifacts/api-server/src/lib/commands.ts` dan tambahkan:

```ts
registerCommand("namaPerintah", async (sock, msg, args) => {
  const jid = msg.key.remoteJid!;
  await sock.sendMessage(jid, { text: "Balasan bot" });
});
```

## Dependensi Utama

- `@whiskeysockets/baileys` — Library WhatsApp Web
- `qrcode` — Generate QR code sebagai gambar
- `express` — HTTP server
- `pino` — Logger
