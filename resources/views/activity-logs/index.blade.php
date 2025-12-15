@extends('parent.parent')

@section('content')
<div class="container-fluid py-4">
    <div class="row mb-4">
        <div class="col-md-8">
            <h2 class="mb-0">📋 Log Perubahan Database</h2>
            <p class="text-muted small">Pantau semua perubahan data yang dilakukan di sistem</p>
        </div>
        <div class="col-md-4 text-end">
            <a href="{{ route('activity-logs.export', request()->query()) }}" class="btn btn-sm btn-success">
                <i class="fas fa-download"></i> Export CSV
            </a>
        </div>
    </div>

    {{-- Filter Card --}}
    <div class="card mb-4 shadow-sm">
        <div class="card-body">
            <form method="GET" class="row g-3">
                <div class="col-md-2">
                    <label class="form-label small fw-bold">Model</label>
                    <select name="model" class="form-select form-select-sm">
                        <option value="">-- Semua Model --</option>
                        @foreach($models as $model)
                            <option value="{{ $model }}" {{ request('model') == $model ? 'selected' : '' }}>
                                {{ $model }}
                            </option>
                        @endforeach
                    </select>
                </div>

                <div class="col-md-2">
                    <label class="form-label small fw-bold">Aksi</label>
                    <select name="action" class="form-select form-select-sm">
                        <option value="">-- Semua Aksi --</option>
                        <option value="created" {{ request('action') == 'created' ? 'selected' : '' }}>Membuat</option>
                        <option value="updated" {{ request('action') == 'updated' ? 'selected' : '' }}>Mengubah</option>
                        <option value="deleted" {{ request('action') == 'deleted' ? 'selected' : '' }}>Menghapus</option>
                    </select>
                </div>

                <div class="col-md-2">
                    <label class="form-label small fw-bold">User</label>
                    <select name="user_id" class="form-select form-select-sm">
                        <option value="">-- Semua User --</option>
                        @foreach($users as $user)
                            <option value="{{ $user->id }}" {{ request('user_id') == $user->id ? 'selected' : '' }}>
                                {{ $user->nama }} ({{ $user->username }})
                            </option>
                        @endforeach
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

                <div class="col-md-2 d-flex align-items-end gap-2">
                    <button type="submit" class="btn btn-sm btn-primary w-100">
                        <i class="fas fa-filter"></i> Filter
                    </button>
                    <a href="{{ route('activity-logs.index') }}" class="btn btn-sm btn-secondary">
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
                        <th class="small fw-bold">Tanggal & Waktu</th>
                        <th class="small fw-bold">User</th>
                        <th class="small fw-bold">Aksi</th>
                        <th class="small fw-bold">Model</th>
                        <th class="small fw-bold">ID</th>
                        <th class="small fw-bold">IP Address</th>
                        <th class="small fw-bold">Aksi</th>
                    </tr>
                </thead>
                <tbody>
                    @forelse($logs as $log)
                        <tr>
                            <td class="small">
                                <div class="fw-semibold">{{ $log->created_at->format('d/m/Y H:i:s') }}</div>
                                <span class="text-muted">{{ $log->created_at->diffForHumans() }}</span>
                            </td>
                            <td class="small">
                                @if($log->user)
                                    <span class="badge bg-info">{{ $log->user->nama }}</span>
                                @else
                                    <span class="text-muted">Dihapus</span>
                                @endif
                            </td>
                            <td class="small">
                                @if($log->action === 'created')
                                    <span class="badge bg-success">
                                        <i class="fas fa-plus"></i> Membuat
                                    </span>
                                @elseif($log->action === 'updated')
                                    <span class="badge bg-warning text-dark">
                                        <i class="fas fa-edit"></i> Mengubah
                                    </span>
                                @elseif($log->action === 'deleted')
                                    <span class="badge bg-danger">
                                        <i class="fas fa-trash"></i> Menghapus
                                    </span>
                                @endif
                            </td>
                            <td class="small fw-semibold">{{ $log->model }}</td>
                            <td class="small text-muted">#{{ $log->model_id }}</td>
                            <td class="small text-muted">{{ $log->ip_address ?? '-' }}</td>
                            <td class="small">
                                <a href="{{ route('activity-logs.show', $log) }}" class="btn btn-xs btn-info text-white">
                                    <i class="fas fa-eye"></i> Detail
                                </a>
                            </td>
                        </tr>
                    @empty
                        <tr>
                            <td colspan="7" class="text-center py-4 text-muted">
                                <i class="fas fa-inbox"></i> Tidak ada log ditemukan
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
