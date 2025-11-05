#!/bin/bash
# ===============================================
#  Samz Market | Pterodactyl Full Protect v1.2
#  Anti RusuhID System by @samznotfamous
# ===============================================

set -e

PT_PATH="/var/www/pterodactyl"
OWNER_ID=1

echo "🔍 Mendeteksi panel Pterodactyl..."
if [ ! -d "$PT_PATH" ]; then
    echo "❌ Tidak menemukan folder $PT_PATH"
    exit 1
fi

echo "✅ Panel ditemukan di: $PT_PATH"
cd $PT_PATH

# 1️⃣ Buat middleware
echo "📦 Membuat middleware AntiRusuhID..."
cat > app/Http/Middleware/AntiRusuhID.php <<'EOF'
<?php

namespace Pterodactyl\Http\Middleware;

use Closure;
use Illuminate\Http\Request;

class AntiRusuhID
{
    public function handle(Request $request, Closure $next)
    {
        $ownerId = 1; // ID kamu

        if (auth()->check() && auth()->user()->id !== $ownerId) {

            $restrictedRoutes = [
                'admin.nodes',
                'admin.locations',
                'admin.nests',
                'admin.eggs',
                'admin.users',
                'admin.servers',
                'admin.settings',
                'admin.api',
                'admin.allocations',
                'admin.mounts',
                'admin.databases',
                'admin.packs',
            ];

            foreach ($restrictedRoutes as $r) {
                if ($request->is($r . '*')) {
                    return response()->view('errors.antirusuh');
                }
            }

            if (
                $request->is('admin/users/*/delete') ||
                $request->is('admin/servers/*/delete') ||
                $request->is('admin/users/*/update') ||
                $request->is('admin/servers/*/update')
            ) {
                return response()->view('errors.antirusuh');
            }
        }

        return $next($request);
    }
}
EOF

# 2️⃣ Tambahkan middleware ke Kernel.php jika belum ada
if ! grep -q "anti.rusuhid" app/Http/Kernel.php; then
    echo "⚙️ Menambahkan middleware ke Kernel.php..."
    sed -i "/protected \$routeMiddleware = \[/a\ \ \ \ 'anti.rusuhid' => \Pterodactyl\\\Http\\\Middleware\\\AntiRusuhID::class," app/Http/Kernel.php
fi

# 3️⃣ Tambahkan middleware di routes admin.php
if ! grep -q "anti.rusuhid" routes/admin.php; then
    echo "🛠️ Menambahkan middleware ke routes/admin.php..."
    sed -i "s/\['prefix' => 'admin', 'middleware' => \['auth', 'admin'\]\]/['prefix' => 'admin', 'middleware' => ['auth', 'admin', 'anti.rusuhid']]/" routes/admin.php
fi

# 4️⃣ Buat halaman error
mkdir -p resources/views/errors
cat > resources/views/errors/antirusuh.blade.php <<'EOF'
@extends('layouts.master')

@section('title', 'Akses Ditolak')

@section('content')
<style>
@keyframes fadeIn { from {opacity:0; transform:translateY(20px);} to {opacity:1; transform:translateY(0);} }
@keyframes pulseGlow {
    0% { box-shadow: 0 0 10px rgba(255,0,0,0.3); }
    50% { box-shadow: 0 0 25px rgba(255,0,0,0.6); }
    100% { box-shadow: 0 0 10px rgba(255,0,0,0.3); }
}
.antirusuh-card {
    animation: fadeIn 0.6s ease, pulseGlow 3s infinite ease-in-out;
    background: rgba(30,30,30,0.9);
    border: 1px solid rgba(255,0,0,0.3);
    border-radius: 12px;
    padding: 2.5rem;
    max-width: 480px;
    backdrop-filter: blur(6px);
    transition: all 0.3s ease;
}
.antirusuh-card:hover { transform: scale(1.02); border-color: rgba(255,0,0,0.6); }
.antirusuh-icon { filter: drop-shadow(0 0 8px rgba(255,0,0,0.5)); transition: transform 0.3s ease; }
.antirusuh-icon:hover { transform: rotate(10deg) scale(1.1); }
.antirusuh-link { color: #4ea6ff; text-decoration: none; transition: color 0.2s ease; }
.antirusuh-link:hover { color: #81c7ff; }
</style>

<div class="flex flex-col justify-center items-center text-center h-full mt-24">
    <div class="antirusuh-card shadow-lg">
        <img src="https://cdn-icons-png.flaticon.com/512/463/463612.png"
             width="100"
             alt="Protection Active"
             class="antirusuh-icon mx-auto mb-4">

        <h1 class="text-3xl font-bold text-red-500 mb-3 uppercase tracking-wide">
            Akses Ditolak
        </h1>

        <p class="text-gray-300 leading-relaxed mb-2">
            <b>Protection aktif oleh SAMZ MARKET</b><br>
            Fitur ini dikunci untuk menjaga keamanan panel Anda.
        </p>

        <div class="text-sm text-gray-400 mt-3">
            Jasa pasang protect panel 💢<br>
            <a href="https://t.me/samznotfamous"
               target="_blank"
               class="antirusuh-link font-semibold">@samznotfamous</a>
        </div>

        <p class="text-gray-500 mt-5 text-xs">
            Anda tidak memiliki izin untuk mengakses halaman ini.<br>
            Jika ini kesalahan, hubungi pemilik panel.
        </p>
    </div>
</div>
@endsection
EOF

# 5️⃣ Clear cache & reload PHP
echo "🧹 Membersihkan cache..."
php artisan view:clear
php artisan route:clear
php artisan config:clear

if systemctl is-active --quiet php8.3-fpm; then
    sudo systemctl reload php8.3-fpm
elif systemctl is-active --quiet php8.2-fpm; then
    sudo systemctl reload php8.2-fpm
fi

echo ""
echo "✅ Pemasangan selesai!"
echo "🛡️ Anti RusuhID aktif — hanya user dengan ID=1 bisa akses semua menu admin."
echo "💬 Pesan tampilan: 'Akses ditolak, protection aktif by samz market'"
echo ""
echo "Cek: https://t.me/samznotfamous untuk info update protect!"
