@extends('parent.parent')

@section('title', '404 - Halaman Tidak Ditemukan')

@section('content')
<div class="container mt-5">
    <div class="text-center">
        <h1 class="display-4">404</h1>
        <p class="lead">Link salah — halaman yang anda tuju tidak ditemukan.</p>
        <a href="/" class="btn btn-primary">Kembali ke Home</a>
    </div>
</div>
@endsection
