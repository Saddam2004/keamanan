@extends('parent.parent')

@section('content')
<div class="container-fluid py-4">
    <div class="row mb-4">
        <div class="col-md-8">
            <h2 class="mb-0">
                <a href="{{ route('login-logs.index') }}" class="text-decoration-none">
                    <i class="fas fa-arrow-left"></i>
                </a>
                📊 Statistik Login
            </h2>
            <p class="text-muted small">Ringkasan aktivitas login hari ini</p>
        </div>
    </div>

    {{-- KPI Cards --}}
    <div class="row mb-4">
        <div class="col-md-3">
            <div class="card shadow-sm border-0">
                <div class="card-body text-center">
                    <h1 class="text-success mb-0">{{ $todayLogins }}</h1>
                    <p class="text-muted small mb-0">Login Hari Ini</p>
                </div>
            </div>
        </div>
        <div class="col-md-3">
            <div class="card shadow-sm border-0">
                <div class="card-body text-center">
                    <h1 class="text-danger mb-0">{{ $failedLogins }}</h1>
                    <p class="text-muted small mb-0">Login Gagal</p>
                </div>
            </div>
        </div>
        <div class="col-md-3">
            <div class="card shadow-sm border-0">
                <div class="card-body text-center">
                    <h1 class="text-info mb-0">{{ count($activeUsers) }}</h1>
                    <p class="text-muted small mb-0">User Aktif Sekarang</p>
                </div>
            </div>
        </div>
        <div class="col-md-3">
            <div class="card shadow-sm border-0">
                <div class="card-body text-center">
                    <h1 class="text-warning mb-0">{{ $todayLogins + $failedLogins }}</h1>
                    <p class="text-muted small mb-0">Total Attempt</p>
                </div>
            </div>
        </div>
    </div>

    <div class="row">
        {{-- User Aktif --}}
        <div class="col-md-6 mb-4">
            <div class="card shadow-sm">
                <div class="card-header bg-info text-white">
                    <h6 class="mb-0">
                        <i class="fas fa-users"></i> User yang Sedang Aktif
                    </h6>
                </div>
                <div class="card-body">
                    @if(count($activeUsers) > 0)
                        <div class="list-group">
                            @foreach($activeUsers as $log)
                                <a href="{{ route('login-logs.show', $log) }}" class="list-group-item list-group-item-action">
                                    <div class="d-flex w-100 justify-content-between">
                                        <h6 class="mb-1">{{ $log->user?->nama ?? 'Unknown' }}</h6>
                                        <small class="text-muted">{{ $log->login_at->diffForHumans() }}</small>
                                    </div>
                                    <small class="text-muted">{{ $log->username }} • {{ $log->ip_address }}</small>
                                </a>
                            @endforeach
                        </div>
                    @else
                        <div class="text-center text-muted py-4">
                            <i class="fas fa-user-slash"></i> Tidak ada user aktif
                        </div>
                    @endif
                </div>
            </div>
        </div>

        {{-- Login Per Jam --}}
        <div class="col-md-6 mb-4">
            <div class="card shadow-sm">
                <div class="card-header bg-success text-white">
                    <h6 class="mb-0">
                        <i class="fas fa-chart-bar"></i> Login Per Jam (Hari Ini)
                    </h6>
                </div>
                <div class="card-body">
                    @if(count($loginsByHour) > 0)
                        <div class="table-responsive">
                            <table class="table table-sm table-borderless">
                                <thead>
                                    <tr>
                                        <th>Jam</th>
                                        <th class="text-end">Jumlah</th>
                                        <th>Grafik</th>
                                    </tr>
                                </thead>
                                <tbody>
                                    @php
                                        $maxCount = $loginsByHour->max('count');
                                    @endphp
                                    @foreach($loginsByHour as $item)
                                        <tr>
                                            <td>{{ str_pad($item->hour, 2, '0', STR_PAD_LEFT) }}:00</td>
                                            <td class="text-end fw-bold">{{ $item->count }}</td>
                                            <td>
                                                <div class="progress" style="height: 20px;">
                                                    @php
                                                        $percentage = ($item->count / $maxCount) * 100;
                                                    @endphp
                                                    <div class="progress-bar bg-success" style="width: {{ $percentage }}%"></div>
                                                </div>
                                            </td>
                                        </tr>
                                    @endforeach
                                </tbody>
                            </table>
                        </div>
                    @else
                        <div class="text-center text-muted py-4">
                            <i class="fas fa-chart-line"></i> Belum ada data
                        </div>
                    @endif
                </div>
            </div>
        </div>
    </div>

    {{-- Chart Info --}}
    <div class="row">
        <div class="col-12">
            <div class="card shadow-sm">
                <div class="card-header bg-primary text-white">
                    <h6 class="mb-0">
                        <i class="fas fa-info-circle"></i> Informasi
                    </h6>
                </div>
                <div class="card-body">
                    <ul class="mb-0">
                        <li>Statistik ini menampilkan data login <strong>hari ini saja</strong></li>
                        <li>User aktif adalah user yang sudah login tetapi belum logout</li>
                        <li>Klik user untuk melihat detail session lengkap</li>
                        <li>Gunakan halaman "Info Login User" untuk melihat semua login history</li>
                    </ul>
                </div>
            </div>
        </div>
    </div>
</div>
@endsection
