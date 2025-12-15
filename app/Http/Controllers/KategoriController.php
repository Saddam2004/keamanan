<?php

namespace App\Http\Controllers;

use App\Models\Kategori;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Auth;

class KategoriController extends Controller
{


    public function index(){
        // Hanya Owner atau Admin yang bisa mengakses halaman pengelolaan
        if (!Auth::check() || !in_array(Auth::user()->peran->name, ['owner', 'admin'])) {
            abort(403, 'Anda tidak memiliki akses ke halaman ini.');
        }
        $kat = Kategori::all();
        return view('/pengelolaan',['kategori'=> $kat]);
    }

    public function create(){

        // Hanya Owner atau Admin yang bisa mengakses halaman pengelolaan
        if (!Auth::check() || !in_array(Auth::user()->peran->name, ['owner', 'admin'])) {
            abort(403, 'Anda tidak memiliki akses ke halaman ini.');
        }

        $kate = Kategori::all();
        return view('/tambahkat', ['tamkat' => $kate]);
    }

    public function store(Request $request) {
        // Hanya Owner atau Admin yang bisa menambah kategori
        if (!Auth::check() || !in_array(Auth::user()->peran->name, ['owner', 'admin'])) {
            abort(403, 'Anda tidak memiliki akses ke halaman ini.');
        }
        $katbaru = Kategori::create($request->all());
        session()->flash('success', 'Kategori berhasil ditambah');
        return redirect('/tambahkat');
    }

    public function edit(Request $request, $id)
    {

        // Hanya Owner atau Admin yang bisa mengedit kategori
        if (!Auth::check() || !in_array(Auth::user()->peran->name, ['owner', 'admin'])) {
            abort(403, 'Anda tidak memiliki akses ke halaman ini.');
        }

        $katup = Kategori::findOrFail($id);
        return view('/katup', ['update' => $katup]);
    }

    public function update(Request $request, $id)
    {
        // Hanya Owner atau Admin yang bisa mengupdate kategori
        if (!Auth::check() || !in_array(Auth::user()->peran->name, ['owner', 'admin'])) {
            abort(403, 'Anda tidak memiliki akses ke halaman ini.');
        }
        $kated = Kategori::findOrFail($id);
        $kated->update($request->all());
        session()->flash('success', 'Kategori berhasil perbarui');
        return redirect('/tambahkat');
    }


    public function delete(Request $request, $id){
        // Hanya Owner atau Admin yang bisa menghapus kategori
        if (!Auth::check() || !in_array(Auth::user()->peran->name, ['owner', 'admin'])) {
            abort(403, 'Anda tidak memiliki akses ke halaman ini.');
        }
        $kathap = Kategori::findOrFail($id);
        $kathap->delete();
        session()->flash('success', 'Kategori berhasil dihapus');
        return redirect('/tambahkat');
    }

}
