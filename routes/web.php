<?php

use App\Models\Auth;
use App\Models\Menu;
use App\Models\Pesanan;
use App\Models\Kategori;
use Illuminate\Support\Facades\Route;
use App\Http\Controllers\AuthController;
use App\Http\Controllers\MenuController;
use App\Http\Middleware\SecurityHeaders;
use App\Http\Middleware\RemoveXPoweredBy;
use Carbon\Carbon;
use App\Http\Controllers\LaporanController;
use App\Http\Controllers\PesananController;
use App\Http\Controllers\KategoriController;

use App\Http\Controllers\ActivityLogController;
use App\Http\Controllers\LoginLogController;

Route::get('/', function () {
    return view('home');
})->middleware('auth');



// login
Route::get('/login', [AuthController::class, 'login'])->name('login')->middleware('guest');
Route::post('/login', [AuthController::class, 'autentic'])->middleware('guest');

// debug: tampilkan waktu server + info working hours (auth only)
Route::get('/debug/time', function () {
    $now = Carbon::now();
    $timezone = config('app.timezone');
    $working = config('working_hours');
    $start = Carbon::createFromTimeString($working['start']);
    $end = Carbon::createFromTimeString($working['end']);
    $inHours = $now->betweenIncluded($start, $end);

    $user = auth()->user();
    $userRole = optional($user)->peran->name ?? null;
    $allowedByHours = true;
    if ($user && in_array($userRole, ['kasir', 'pelanggan'])) {
        $allowedByHours = $inHours;
    }

    $lockedUntil = optional($user)->locked_until;
    $remainingLockSeconds = 0;
    if ($lockedUntil && Carbon::now()->lessThan($lockedUntil)) {
        $remainingLockSeconds = Carbon::now()->diffInSeconds($lockedUntil);
    }

    return view('debug.time', compact('now', 'timezone', 'working', 'inHours', 'userRole', 'allowedByHours', 'lockedUntil', 'remainingLockSeconds'));
})->middleware('auth');

// protected routes (require auth + working hours check for kasir/pelanggan)
Route::middleware(['auth', \App\Http\Middleware\WorkingHours::class])->group(function () {
    // halaman
    Route::get('/pengelolaan', [KategoriController::class, 'index'])->name('pengelolaan');
    Route::get('/menu', [MenuController::class, 'index']);
    Route::get('/pesanan', [PesananController::class, 'index'])->name('pesanan.index');
    Route::get('/laporan', [LaporanController::class, 'index'])->name('laporan.index');
    Route::get('/aktivitas', [AuthController::class, 'aktivitas']);

    // tambah
    Route::get('/tambahkat', [KategoriController::class, 'create']);
    Route::get('/tambahakun', [AuthController::class, 'create']);
    Route::get('/tambahmenu', [MenuController::class, 'create']);
    Route::get('/pemesan', [PesananController::class, 'create']);

    // simpan data tambah
    Route::post('/tambahkat',[KategoriController::class, 'store']);
    Route::post('/tambahmenu',[MenuController::class, 'store']);
    Route::post('/tambahakun',[AuthController::class, 'store']);
    Route::post('/pesanan',[PesananController::class, 'store']);
    Route::post('/laporan', [LaporanController::class, 'store'])->name('laporan.store');

    //konfirmasi
    Route::post('/pesanan/konfirmasi/{id}', [PesananController::class, 'konfirmasi'])->name('pesanan.konfirmasi');

    // hapus
    Route::delete('/kathap/{id}', [KategoriController::class, 'delete']);
    Route::delete('/menhap/{id}', [MenuController::class, 'delete']);
    Route::delete('/pesanan/{id}', [PesananController::class, 'delete']);
    Route::delete('/akun/{id}', [AuthController::class, 'delete']);

    // edit
    Route::get('/katup/{id}', [KategoriController::class, 'edit']);
    Route::get('/menup/{id}', [MenuController::class, 'edit']);

    // update
    Route::put('/katedit/{id}', [KategoriController::class, 'update']);
    Route::put('/menuedit/{id}', [MenuController::class, 'update']);

    // logout
    Route::get('/logout', [AuthController::class, 'logout']);

    // export
    Route::get('/export-pdf', [LaporanController::class, 'exportPdf']);

    // activity logs
    Route::get('/activity-logs', [ActivityLogController::class, 'index'])->name('activity-logs.index');
    Route::get('/activity-logs/{log}', [ActivityLogController::class, 'show'])->name('activity-logs.show');
    Route::get('/activity-logs/export', [ActivityLogController::class, 'export'])->name('activity-logs.export');

    // login logs
    Route::get('/login-logs', [LoginLogController::class, 'index'])->name('login-logs.index');
    Route::get('/login-logs/{log}', [LoginLogController::class, 'show'])->name('login-logs.show');
    Route::get('/login-logs/export', [LoginLogController::class, 'export'])->name('login-logs.export');
    Route::get('/login-logs-statistics', [LoginLogController::class, 'statistics'])->name('login-logs.statistics');
});