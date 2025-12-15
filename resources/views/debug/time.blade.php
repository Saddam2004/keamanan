@extends('parent.parent')

@section('title', 'Debug Time')

@section('content')
<div class="container mt-4">
    <h3>Debug — Waktu Server & Status Akses</h3>

    <table class="table table-striped mt-3">
        <tbody>
            <tr>
                <th>Waktu server (now)</th>
                <td>{{ $now->toDateTimeString() }}</td>
            </tr>
            <tr>
                <th>Timezone Laravel</th>
                <td>{{ $timezone }}</td>
            </tr>
            <tr>
                <th>Working hours (start)</th>
                <td>{{ $working['start'] }}</td>
            </tr>
            <tr>
                <th>Working hours (end)</th>
                <td>{{ $working['end'] }}</td>
            </tr>
            <tr>
                <th>Sekarang di dalam jam kerja?</th>
                <td>{{ $inHours ? 'Ya' : 'Tidak' }}</td>
            </tr>
            <tr>
                <th>Role pengguna</th>
                <td>{{ $userRole ?? 'Tidak login' }}</td>
            </tr>
            <tr>
                <th>Diizinkan oleh aturan jam kerja?</th>
                <td>{{ $allowedByHours ? 'Ya' : 'Tidak' }}</td>
            </tr>
            <tr>
                <th>Locked until</th>
                <td>{{ $lockedUntil ? $lockedUntil : '-' }}</td>
            </tr>
            <tr>
                <th>Sisa waktu terkunci (detik)</th>
                <td>{{ $remainingLockSeconds }}</td>
            </tr>
        </tbody>
    </table>

    <a href="/" class="btn btn-secondary">Kembali</a>
</div>
@endsection
