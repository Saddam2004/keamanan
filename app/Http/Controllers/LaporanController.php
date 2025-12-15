<?php

namespace App\Http\Controllers;

use Carbon\Carbon;
use App\Models\Laporan;
use Illuminate\Http\Request;
use Barryvdh\DomPDF\Facade\Pdf;
use Illuminate\Support\Facades\Auth;

class LaporanController extends Controller
{
    public function index()
    {
        // Hanya Owner atau Admin yang bisa mengakses laporan (pengelolaan)
        if (!Auth::check() || !in_array(Auth::user()->peran->name, ['owner', 'admin'])) {
            abort(403, 'Anda tidak memiliki akses ke halaman ini.');
        }
        $laporan = Laporan::all();
        return view('/laporan', ['lapor' => $laporan]);
    }

    public function store(Request $request)
{
    // Validasi data
    $request->validate([
        'daftarpesanan' => 'required|string',
        'total' => 'required|numeric',
        'namapemesan' => 'required|string',
    ]);

    // Hanya Owner atau Admin yang boleh menyimpan laporan
    if (!Auth::check() || !in_array(Auth::user()->peran->name, ['owner', 'admin'])) {
        abort(403, 'Anda tidak memiliki akses ke halaman ini.');
    }

    // Simpan data ke tabel laporan
    Laporan::create([
        'daftarpesanan' => $request->daftarpesanan,
        'total' => $request->total,
        'namapemesan' => $request->namapemesan,
        'tanggal_laporan' => Carbon::now(), // Simpan tanggal laporan
    ]);

    return redirect()->route('laporan.store')->with('success', 'Pesanan berhasil dikonfirmasi!');
}


    public function exportPdf() {
        // Hanya Owner atau Admin yang bisa export laporan
        if (!Auth::check() || !in_array(Auth::user()->peran->name, ['owner', 'admin'])) {
            abort(403, 'Anda tidak memiliki akses ke halaman ini.');
        }

        $data = Laporan::all();
        $pdf = Pdf::loadView('pdf.export-laporan', ['export' => $data]);
        return $pdf->download('export-laporan-' . Carbon::now()->timestamp . '.pdf');
    }
}

