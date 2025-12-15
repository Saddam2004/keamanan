<?php

namespace App\Http\Controllers;

use App\Models\LoginLog;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Auth;

class LoginLogController extends Controller
{
    /**
     * Tampilkan halaman Info Login User
     */
    public function index(Request $request)
    {
        // Hanya Owner dan Admin yang bisa melihat login logs
        if (!in_array(Auth::user()->peran->name ?? null, ['owner', 'admin'])) {
            abort(403, 'Anda tidak memiliki akses ke halaman ini.');
        }

        $query = LoginLog::with('user')->latest('login_at');

        // Filter berdasarkan user
        if ($request->filled('user_id')) {
            $query->where('user_id', $request->user_id);
        }

        // Filter berdasarkan status (success/failed)
        if ($request->filled('status')) {
            $query->where('status', $request->status);
        }

        // Filter berdasarkan tanggal
        if ($request->filled('start_date')) {
            $query->whereDate('login_at', '>=', $request->start_date);
        }

        if ($request->filled('end_date')) {
            $query->whereDate('login_at', '<=', $request->end_date);
        }

        $logs = $query->paginate(20);

        // Dapatkan list user untuk filter dropdown (dari user table, sorted by nama)
        $users = \App\Models\User::select('id', 'nama', 'username')
            ->orderBy('nama', 'asc')
            ->get();

        return view('login-logs.index', compact('logs', 'users'));
    }

    /**
     * Tampilkan detail sesi login
     */
    public function show(LoginLog $log)
    {
        // Hanya Owner dan Admin yang bisa melihat
        if (!in_array(Auth::user()->peran->name ?? null, ['owner', 'admin'])) {
            abort(403, 'Anda tidak memiliki akses ke halaman ini.');
        }

        return view('login-logs.show', compact('log'));
    }

    /**
     * Export logs ke CSV
     */
    public function export(Request $request)
    {
        // Hanya Owner dan Admin
        if (!in_array(Auth::user()->peran->name ?? null, ['owner', 'admin'])) {
            abort(403, 'Anda tidak memiliki akses.');
        }

        $query = LoginLog::with('user');

        if ($request->filled('user_id')) {
            $query->where('user_id', $request->user_id);
        }

        if ($request->filled('status')) {
            $query->where('status', $request->status);
        }

        $logs = $query->get();

        $filename = 'login-logs-' . now()->format('Y-m-d-His') . '.csv';
        $headers = [
            'Content-Type' => 'text/csv; charset=utf-8',
            'Content-Disposition' => "attachment; filename=\"$filename\"",
        ];

        $callback = function () use ($logs) {
            $file = fopen('php://output', 'w');
            fputcsv($file, ['Tanggal Login', 'User', 'Username', 'Status', 'IP Address', 'Durasi', 'Logout']);

            foreach ($logs as $log) {
                fputcsv($file, [
                    $log->login_at?->format('Y-m-d H:i:s') ?? '-',
                    $log->user?->nama ?? 'Unknown',
                    $log->username,
                    ucfirst($log->status),
                    $log->ip_address ?? '-',
                    $log->formatted_duration ?? '-',
                    $log->logout_at?->format('Y-m-d H:i:s') ?? 'Masih aktif',
                ]);
            }

            fclose($file);
        };

        return response()->stream($callback, 200, $headers);
    }

    /**
     * Statistik login/logout
     */
    public function statistics()
    {
        // Hanya Owner dan Admin
        if (!in_array(Auth::user()->peran->name ?? null, ['owner', 'admin'])) {
            abort(403, 'Anda tidak memiliki akses.');
        }

        // Login hari ini
        $todayLogins = LoginLog::whereDate('login_at', today())
            ->where('status', 'success')
            ->count();

        // Failed logins hari ini
        $failedLogins = LoginLog::whereDate('login_at', today())
            ->where('status', 'failed')
            ->count();

        // User yang sedang aktif
        $activeUsers = LoginLog::where('status', 'success')
            ->whereNull('logout_at')
            ->with('user')
            ->get();

        // Login per jam (hari ini)
        $loginsByHour = LoginLog::selectRaw('HOUR(login_at) as hour, COUNT(*) as count')
            ->whereDate('login_at', today())
            ->where('status', 'success')
            ->groupBy('hour')
            ->get();

        return view('login-logs.statistics', compact('todayLogins', 'failedLogins', 'activeUsers', 'loginsByHour'));
    }
}
