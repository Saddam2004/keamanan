<?php

namespace App\Http\Controllers;

use App\Models\Menu;
use App\Models\Kategori;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Auth;

class MenuController extends Controller
{
    public function index()
    {
        $menu = Menu::all();
        return view('/menu', ['menu' => $menu]);
    }

    public function create()
    {
        // Hanya Owner atau Admin yang boleh mengelola menu (pengelolaan)
        if (!Auth::check() || !in_array(Auth::user()->peran->name, ['owner', 'admin'])) {
            abort(403, 'Anda tidak memiliki akses ke halaman ini.');
        }

        $menuk = Kategori::select('id', 'nama')->get();
        $menu = Menu::all();
        return view('/tambahmenu', ['tmenu' => $menu, 'kat' => $menuk]);
    }

    public function store(Request $request)
    {
        // Hanya Owner atau Admin yang boleh menyimpan menu
        if (!Auth::check() || !in_array(Auth::user()->peran->name, ['owner', 'admin'])) {
            abort(403, 'Anda tidak memiliki akses ke halaman ini.');
        }
        // Membuat entri baru di tabel Menu
        $menubaru = Menu::create($request->all());
        if ($request->hasFile('foto')) {
            $filename = $request->nama . '-' . now()->timestamp . '.' . $request->file('foto')->getClientOriginalExtension();
            $request->file('foto')->move('foto/', $filename);
            $menubaru->foto = $filename;
            $menubaru->save();
}
        session()->flash('success', 'Menu berhasil ditambah');
        return redirect('/tambahmenu');

    }

    public function edit(Request $request, $id)
    {
        // Hanya Owner atau Admin yang boleh mengelola menu
        if (!Auth::check() || !in_array(Auth::user()->peran->name, ['owner', 'admin'])) {
            abort(403, 'Anda tidak memiliki akses ke halaman ini.');
        }

        $menup = Menu::findOrFail($id);
        $kategori = Kategori::select('id', 'nama')->get(); // Ambil semua kategori
        return view('menup', ['update' => $menup, 'kategori' => $kategori]);
    }

    public function update(Request $request, $id)
{
    // Hanya Owner atau Admin yang boleh mengupdate menu
    if (!Auth::check() || !in_array(Auth::user()->peran->name, ['owner', 'admin'])) {
        abort(403, 'Anda tidak memiliki akses ke halaman ini.');
    }

    $kated = Menu::findOrFail($id);
    $kated->update($request->except(['foto']));
    return redirect('/tambahmenu')->with('success', 'Menu berhasil diperbarui!');
}


    public function delete(Request $request, $id)
    {
        // Hanya Owner atau Admin yang boleh menghapus menu
        if (!Auth::check() || !in_array(Auth::user()->peran->name, ['owner', 'admin'])) {
            abort(403, 'Anda tidak memiliki akses ke halaman ini.');
        }
        $kathap = Menu::findOrFail($id);
        $kathap->delete();
        session()->flash('success', 'Menu berhasil dihapus');
        return redirect('/tambahmenu');
    }

}
