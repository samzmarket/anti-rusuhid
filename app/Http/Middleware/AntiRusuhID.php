<?php

namespace Pterodactyl\Http\Middleware;

use Closure;
use Illuminate\Http\Request;

class AntiRusuhID
{
    public function handle(Request $request, Closure $next)
    {
        // ID pemilik utama (kamu)
        $ownerId = 1;

        // Jika bukan kamu (id != 1)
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

            // Blok juga jika user coba hapus user/server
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
