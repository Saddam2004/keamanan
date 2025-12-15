<?php

namespace App\Http\Middleware;

use Closure;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Auth;
use Carbon\Carbon;

class WorkingHours
{
    /**
     * Handle an incoming request.
     */
    public function handle(Request $request, Closure $next)
    {
        // Ambil jam kerja dari config (format HH:MM)
        $startTime = config('working_hours.start', '09:00');
        $endTime = config('working_hours.end', '17:00');
        $start = Carbon::createFromTimeString($startTime);
        $end = Carbon::createFromTimeString($endTime);

        // If user is authenticated and role is kasir or pelanggan, enforce hours
        if (Auth::check()) {
            $role = optional(Auth::user()->peran)->name;
            if (in_array($role, ['kasir', 'pelanggan'])) {
                $now = Carbon::now();
                // allow if now between start and end (inclusive)
                if (! $now->betweenIncluded($start, $end)) {
                    // Auto-logout jika diluar jam kerja
                    Auth::logout();
                    $request->session()->invalidate();
                    $request->session()->regenerateToken();
                    
                    return redirect('/login')->with('error', "Jam kerja sudah berakhir ({$endTime}). Anda telah logout otomatis.");
                }
            }
        }

        return $next($request);
    }
}
