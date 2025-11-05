@extends('layouts.master')

@section('title', 'Akses Ditolak')

@section('content')
<style>
@keyframes fadeIn {
    from { opacity: 0; transform: translateY(20px); }
    to { opacity: 1; transform: translateY(0); }
}

@keyframes pulseGlow {
    0% { box-shadow: 0 0 10px rgba(255, 0, 0, 0.3); }
    50% { box-shadow: 0 0 25px rgba(255, 0, 0, 0.6); }
    100% { box-shadow: 0 0 10px rgba(255, 0, 0, 0.3); }
}

.antirusuh-card {
    animation: fadeIn 0.6s ease, pulseGlow 3s infinite ease-in-out;
    background: rgba(30, 30, 30, 0.9);
    border: 1px solid rgba(255, 0, 0, 0.3);
    border-radius: 12px;
    padding: 2.5rem;
    max-width: 480px;
    backdrop-filter: blur(6px);
    transition: all 0.3s ease;
}

.antirusuh-card:hover {
    transform: scale(1.02);
    border-color: rgba(255, 0, 0, 0.6);
}

.antirusuh-icon {
    filter: drop-shadow(0 0 8px rgba(255, 0, 0, 0.5));
    transition: transform 0.3s ease;
}

.antirusuh-icon:hover {
    transform: rotate(10deg) scale(1.1);
}

.antirusuh-link {
    color: #4ea6ff;
    text-decoration: none;
    transition: color 0.2s ease;
}

.antirusuh-link:hover {
    color: #81c7ff;
}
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
