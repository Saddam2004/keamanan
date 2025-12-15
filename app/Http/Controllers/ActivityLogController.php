<?php

namespace App\Http\Controllers;

use App\Models\ActivityLog;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Auth;

class ActivityLogController extends Controller
{
    /**
     * Tampilkan halaman Log Perubahan Database
     */
    public function index(Request $request)
    {
        // Hanya Owner dan Admin yang bisa melihat activity logs
        if (!in_array(Auth::user()->peran->name ?? null, ['owner', 'admin'])) {
            abort(403, 'Anda tidak memiliki akses ke halaman ini.');
        }

        // Filter berdasarkan model (Menu, Kategori, User, etc)
        $query = ActivityLog::with('user')->latest();

        if ($request->filled('model')) {
            $query->where('model', $request->model);
        }

        if ($request->filled('action')) {
            $query->where('action', $request->action);
        }

        if ($request->filled('user_id')) {
            $query->where('user_id', $request->user_id);
        }

        // Pencarian berdasarkan tanggal
        if ($request->filled('start_date')) {
            $query->whereDate('created_at', '>=', $request->start_date);
        }

        if ($request->filled('end_date')) {
            $query->whereDate('created_at', '<=', $request->end_date);
        }

        $logs = $query->paginate(20);

        // Dapatkan list unique models dan users untuk filter dropdown
        $models = ActivityLog::select('model')->distinct()->pluck('model')->sort();
        $users = \App\Models\User::select('id', 'nama', 'username')
            ->whereIn('id', ActivityLog::select('user_id')->distinct()->pluck('user_id'))
            ->orderBy('nama', 'asc')
            ->get();

        return view('activity-logs.index', compact('logs', 'models', 'users'));
    }

    /**
     * Tampilkan detail perubahan untuk satu entry
     */
    public function show(ActivityLog $log)
    {
        // Hanya Owner dan Admin yang bisa melihat
        if (!in_array(Auth::user()->peran->name ?? null, ['owner', 'admin'])) {
            abort(403, 'Anda tidak memiliki akses ke halaman ini.');
        }

        return view('activity-logs.show', compact('log'));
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

        $query = ActivityLog::with('user');

        if ($request->filled('model')) {
            $query->where('model', $request->model);
        }

        $logs = $query->get();

        $filename = 'activity-logs-' . now()->format('Y-m-d-His') . '.csv';
        $headers = [
            'Content-Type' => 'text/csv; charset=utf-8',
            'Content-Disposition' => "attachment; filename=\"$filename\"",
        ];

        $callback = function () use ($logs) {
            $file = fopen('php://output', 'w');
            fputcsv($file, ['Tanggal', 'User', 'Aksi', 'Model', 'ID', 'IP Address']);

            foreach ($logs as $log) {
                fputcsv($file, [
                    $log->created_at->format('Y-m-d H:i:s'),
                    $log->user?->nama ?? 'Unknown',
                    ucfirst($log->action),
                    $log->model,
                    $log->model_id,
                    $log->ip_address,
                ]);
            }

            fclose($file);
        };

        return response()->stream($callback, 200, $headers);
    }
}
