#!/bin/sh
# Start API Server (background - untuk halaman QR code)
node --enable-source-maps artifacts/api-server/dist/index.mjs &

# Start Lani WhatsApp Bot (foreground - agar deployment tetap hidup)
cd artifacts/whatsapp-bot && node setup.js && exec node index.js
