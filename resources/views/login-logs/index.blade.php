@extends('parent.parent')

@section('content')
<div class="container-fluid py-4">
    <div class="row mb-4">
        <div class="col-md-8">
            <h2 class="mb-0">👤 Info Login User</h2>
            <p class="text-muted small">Pantau semua aktivitas login dan logout pengguna</p>
        </div>
        <div class="col-md-4 text-end d-flex gap-2 justify-content-end">
            <a href="{{ route('login-logs.statistics') }}" class="btn btn-sm btn-info">
                <i class="fas fa-chart-pie"></i> Statistik
            </a>
            <a href="{{ route('login-logs.export', request()->query()) }}" class="btn btn-sm btn-success">
                <i class="fas fa-download"></i> Export CSV
            </a>
        </div>
    </div>

    {{-- Filter Card --}}
    <div class="card mb-4 shadow-sm">
        <div class="card-body">
            <form method="GET" class="row g-3">
                <div class="col-md-3">
                    <label class="form-label small fw-bold">User</label>
                    <select name="user_id" class="form-select form-select-sm" id="userSelect">
                        <option value="">-- Semua User --</option>
                        @foreach($users as $user)
                            <option value="{{ $user->id }}" data-username="{{ $user->username }}" {{ request('user_id') == $user->id ? 'selected' : '' }}>
                                {{ $user->nama }} ({{ $user->username }})
                            </option>
                        @endforeach
                    </select>
                </div>

                <div class="col-md-2">
                    <label class="form-label small fw-bold">Status</label>
                    <select name="status" class="form-select form-select-sm">
                        <option value="">-- Semua Status --</option>
                        <option value="success" {{ request('status') == 'success' ? 'selected' : '' }}>Berhasil</option>
                        <option value="failed" {{ request('status') == 'failed' ? 'selected' : '' }}>Gagal</option>
                    </select>
                </div>

                <div class="col-md-2">
                    <label class="form-label small fw-bold">Dari Tanggal</label>
                    <input type="date" name="start_date" class="form-control form-control-sm" value="{{ request('start_date') }}">
                </div>

                <div class="col-md-2">
                    <label class="form-label small fw-bold">Hingga Tanggal</label>
                    <input type="date" name="end_date" class="form-control form-control-sm" value="{{ request('end_date') }}">
                </div>

                <div class="col-md-3 d-flex align-items-end gap-2">
                    <button type="submit" class="btn btn-sm btn-primary w-100">
                        <i class="fas fa-filter"></i> Filter
                    </button>
                    <a href="{{ route('login-logs.index') }}" class="btn btn-sm btn-secondary">
                        <i class="fas fa-redo"></i> Reset
                    </a>
                </div>
            </form>
        </div>
    </div>

    {{-- Logs Table --}}
    <div class="card shadow-sm">
        <div class="table-responsive">
            <table class="table table-hover mb-0">
                <thead class="table-light">
                    <tr>
                        <th class="small fw-bold">Tanggal Login</th>
                        <th class="small fw-bold">User</th>
                        <th class="small fw-bold">Username</th>
                        <th class="small fw-bold">Status</th>
                        <th class="small fw-bold">IP Address</th>
                        <th class="small fw-bold">Durasi</th>
                        <th class="small fw-bold">Logout</th>
                        <th class="small fw-bold">Aksi</th>
                    </tr>
                </thead>
                <tbody>
                    @forelse($logs as $log)
                        <tr>
                            <td class="small">
                                <div class="fw-semibold">{{ $log->login_at->format('d/m/Y H:i:s') }}</div>
                                <span class="text-muted">{{ $log->login_at->diffForHumans() }}</span>
                            </td>
                            <td class="small">
                                @if($log->user)
                                    <span class="badge bg-info">{{ $log->user->nama }}</span>
                                @else
                                    <span class="text-muted">Unknown</span>
                                @endif
                            </td>
                            <td class="small">
                                <code>{{ $log->username }}</code>
                            </td>
                            <td class="small">
                                @if($log->status === 'success')
                                    <span class="badge bg-success">
                                        <i class="fas fa-check-circle"></i> Berhasil
                                    </span>
                                @else
                                    <span class="badge bg-danger">
                                        <i class="fas fa-times-circle"></i> Gagal
                                    </span>
                                @endif
                            </td>
                            <td class="small text-muted">{{ $log->ip_address ?? '-' }}</td>
                            <td class="small">
                                @if($log->logout_at)
                                    <span class="text-success fw-semibold">{{ $log->formatted_duration }}</span>
                                @else
                                    <span class="badge bg-warning text-dark">Masih Aktif</span>
                                @endif
                            </td>
                            <td class="small text-muted">
                                {{ $log->logout_at?->format('H:i:s') ?? '-' }}
                            </td>
                            <td class="small">
                                <a href="{{ route('login-logs.show', $log) }}" class="btn btn-xs btn-info text-white">
                                    <i class="fas fa-eye"></i> Detail
                                </a>
                            </td>
                        </tr>
                    @empty
                        <tr>
                            <td colspan="8" class="text-center py-4 text-muted">
                                <i class="fas fa-inbox"></i> Tidak ada login logs ditemukan
                            </td>
                        </tr>
                    @endforelse
                </tbody>
            </table>
        </div>
    </div>

    {{-- Pagination --}}
    <div class="d-flex justify-content-center mt-4">
        {{ $logs->links() }}
    </div>
</div>

<style>
    .btn-xs {
        padding: 0.25rem 0.5rem;
        font-size: 0.75rem;
    }
</style>
@endsection
