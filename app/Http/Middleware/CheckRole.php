<?php

namespace App\Http\Middleware;

use Closure;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Auth;

class CheckRole
{
    public function handle(Request $request, Closure $next)
    {
        // Owner bisa mengakses semua
        if (Auth::check() && Auth::user()->peran->name === 'owner') {
            return $next($request);
        }
        // Kasir tidak bisa mengakses halaman pengelolaan
        if (Auth::check() && Auth::user()->peran->name === 'kasir') {
            return redirect('/')->with('error', 'Kasir tidak memiliki akses ke halaman pengelolaan.');
        }
        // Role lain (misal admin) bisa lanjut
        return $next($request);
    }
}
