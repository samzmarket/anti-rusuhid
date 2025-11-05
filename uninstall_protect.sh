#!/bin/bash
# ===============================================
#  Samz Market | AntiRusuhID Uninstaller v1.3
#  Menghapus proteksi panel dengan aman
# ===============================================

set -e

PT_PATH="/var/www/pterodactyl"

echo "🔍 Mengecek folder panel..."
if [ ! -d "$PT_PATH" ]; then
    echo "❌ Tidak menemukan folder $PT_PATH"
    exit 1
fi

cd $PT_PATH
echo "✅ Panel ditemukan di: $PT_PATH"

# 1️⃣ Hapus file middleware
if [ -f app/Http/Middleware/AntiRusuhID.php ]; then
    echo "🗑️ Menghapus middleware AntiRusuhID..."
    rm -f app/Http/Middleware/AntiRusuhID.php
fi

# 2️⃣ Hapus baris middleware dari Kernel.php
if grep -q "anti.rusuhid" app/Http/Kernel.php; then
    echo "⚙️ Membersihkan Kernel.php..."
    sed -i "/anti\.rusuhid/d" app/Http/Kernel.php
fi

# 3️⃣ Hapus middleware dari routes/admin.php
if grep -q "anti.rusuhid" routes/admin.php; then
    echo "⚙️ Menghapus middleware dari routes/admin.php..."
    sed -i "s/,'anti.rusuhid'//g" routes/admin.php
    sed -i "s/'anti.rusuhid',//g" routes/admin.php
fi

# 4️⃣ Hapus halaman error antirusuh
if [ -f resources/views/errors/antirusuh.blade.php ]; then
    echo "🗑️ Menghapus tampilan error antirusuh..."
    rm -f resources/views/errors/antirusuh.blade.php
fi

# 5️⃣ Bersihkan cache
echo "🧹 Membersihkan cache..."
php artisan view:clear
php artisan route:clear
php artisan config:clear

# 6️⃣ Reload PHP-FPM
if systemctl is-active --quiet php8.3-fpm; then
    sudo systemctl reload php8.3-fpm
elif systemctl is-active --quiet php8.2-fpm; then
    sudo systemctl reload php8.2-fpm
elif systemctl is-active --quiet php8.1-fpm; then
    sudo systemctl reload php8.1-fpm
fi

echo ""
echo "✅ Uninstall selesai!"
echo "🧩 AntiRusuhID Full Protect berhasil dihapus dari panel."
echo "💬 Panel kembali ke pengaturan semula tanpa proteksi."
echo ""
echo "By: Samz Market | t.me/samznotfamous"
