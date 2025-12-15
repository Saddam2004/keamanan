<?php

namespace App\Http\Controllers;

use App\Models\Roles;
use App\Models\User;
use App\Models\LoginLog;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Auth;
use Illuminate\Support\Facades\Request as ReqHelper;

class AuthController extends Controller
{
    public function login()
    {
        return view('login');
    }

    public function autentic(Request $request)
    {
        // Validasi input
        $credentials = $request->validate([
            'username' => ['required', 'string', 'max:255'],
            'password' => ['required', 'string'],
        ]);

        // Cari user berdasarkan username untuk tracking lockout
        $user = User::where('username', $credentials['username'])->first();

        // Cek apakah akun dalam keadaan terkunci
        if ($user && $user->locked_until && $user->locked_until->isFuture()) {
            $now = now();
            $seconds = $now->diffInSeconds($user->locked_until);
            $minutes = intdiv($seconds, 60);
            $secs = $seconds % 60;
            $msg = $minutes > 0
                ? "Akun terkunci. Coba lagi dalam {$minutes} menit {$secs} detik."
                : "Akun terkunci. Coba lagi dalam {$secs} detik.";
            return redirect()->back()->withErrors([
                'username' => $msg,
            ])->withInput();
        }

        // Cek apakah user role kasir/pelanggan login di luar jam kerja
        if ($user) {
            $userRole = optional($user->peran)->name;
            if (in_array($userRole, ['kasir', 'pelanggan'])) {
                $working = config('working_hours');
                $now = now();
                $start = \Carbon\Carbon::createFromTimeString($working['start']);
                $end = \Carbon\Carbon::createFromTimeString($working['end']);
                if (! $now->betweenIncluded($start, $end)) {
                    return redirect()->back()->withErrors([
                        'username' => "Login hanya diizinkan pada jam kerja ({$working['start']} - {$working['end']}).",
                    ])->withInput();
                }
            }
        }

        // Cek kredensial dan login
        if (Auth::attempt($credentials)) {
            $request->session()->regenerate();
            // reset counters on successful login
            if ($user) {
                $user->failed_attempts = 0;
                $user->locked_until = null;
                $user->save();

                // Log successful login
                LoginLog::create([
                    'user_id' => $user->id,
                    'username' => $user->username,
                    'ip_address' => $request->ip(),
                    'user_agent' => $request->userAgent(),
                    'status' => 'success',
                    'login_at' => now(),
                ]);
            }
            return redirect()->intended('/')->with('success', 'Login berhasil! Selamat datang.');
        }

        // Log failed login attempt
        if ($user) {
            LoginLog::create([
                'user_id' => $user->id,
                'username' => $credentials['username'],
                'ip_address' => $request->ip(),
                'user_agent' => $request->userAgent(),
                'status' => 'failed',
                'reason' => 'Password salah',
                'login_at' => now(),
            ]);
        }

        // Jika login gagal, tingkatkan failed_attempts dan mungkin kunci akun
        if ($user) {
            $user->failed_attempts = ($user->failed_attempts ?? 0) + 1;
            if ($user->failed_attempts >= 3) {
                // kunci selama 5 menit
                $user->locked_until = now()->addMinutes(5);
                $user->failed_attempts = 0; // reset counter setelah kunci
            }
            $user->save();
        }

        // Jika login gagal, redirect kembali ke halaman login dengan pesan kesalahan
        return redirect()->back()->withErrors([
            'username' => 'Username atau password salah.',
        ])->withInput();
    }

    public function logout(Request $request)
    {
        if (Auth::check()) {
            $user = Auth::user();
            
            // Update login log dengan logout time dan duration
            $loginLog = LoginLog::where('user_id', $user->id)
                ->where('status', 'success')
                ->whereNull('logout_at')
                ->latest('login_at')
                ->first();
            
            if ($loginLog) {
                $duration = $loginLog->login_at->diffInSeconds(now());
                $loginLog->logout_at = now();
                $loginLog->duration_seconds = $duration;
                $loginLog->save();
            }

            $user->last_seen = now(); // Simpan waktu terakhir terlihat
            $user->last_activity = null; // Reset aktivitas saat logout
            $user->save();
        }

        Auth::logout();

        $request->session()->invalidate();
        $request->session()->regenerateToken();

        return redirect('/login')->with('success', 'Logout berhasil.');
    }


    public function create()
    {
        $role = Roles::select('id', 'name')->get();
        $akun = User::all();
        return view('tambahakun', ['tamakun' => $akun, 'role' => $role]);
    }

    public function store(Request $request)
    {
        // Validasi request
        $request->validate([
            'username' => 'required|string|max:255|unique:user,username', // Validasi unik
            'password' => 'required|string|min:2',
            'validasiPassword' => 'required|string|min:2|same:password',
            'role_id' => 'required|integer',
        ]);
    
        // Buat pengguna
        User::create([
            'username' => $request->input('username'),
            'password' => $request->input('password'), // Enkripsi password
            'validasiPassword' => $request-> input('validasiPassword'),
            'role_id' => $request->input('role_id'),
        ]);
        return redirect('/tambahakun')->with('success', 'Akun berhasil dibuat.');
    }

    public function delete(Request $request, $id)
    {
        $kathap = User::findOrFail($id);
        $kathap->delete();
        session()->flash('success', 'Akun berhasil dihapus');
        return redirect('/tambahakun');
    }

    public function aktivitas()
    {
        // Pastikan pengguna sudah login
        if (Auth::check()) {
            // Perbarui kolom last_activity
            $user = Auth::user();
            $user->last_activity = now();
            $user->save();
        }
    
        // Data yang akan dikirim ke view
        $aktiv = User::all();
    
        return view('aktivitas', ['aktiv' => $aktiv]);
    }

}
