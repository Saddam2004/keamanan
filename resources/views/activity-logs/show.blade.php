@extends('parent.parent')

@section('content')
<div class="container-fluid py-4">
    <div class="row mb-4">
        <div class="col-md-8">
            <h2 class="mb-0">
                <a href="{{ route('activity-logs.index') }}" class="text-decoration-none">
                    <i class="fas fa-arrow-left"></i>
                </a>
                Detail Perubahan
            </h2>
        </div>
    </div>

    <div class="row">
        {{-- Info Card --}}
        <div class="col-md-4 mb-4">
            <div class="card shadow-sm h-100">
                <div class="card-body">
                    <h6 class="card-title text-muted small fw-bold">INFORMASI PERUBAHAN</h6>
                    
                    <div class="mb-3">
                        <label class="small text-muted d-block">User</label>
                        @if($log->user)
                            <div class="fw-semibold">{{ $log->user->nama }}</div>
                            <small class="text-muted">{{ $log->user->username }}</small>
                        @else
                            <span class="text-danger">User dihapus</span>
                        @endif
                    </div>

                    <div class="mb-3">
                        <label class="small text-muted d-block">Aksi</label>
                        <div>
                            @if($log->action === 'created')
                                <span class="badge bg-success p-2">
                                    <i class="fas fa-plus"></i> Membuat
                                </span>
                            @elseif($log->action === 'updated')
                                <span class="badge bg-warning text-dark p-2">
                                    <i class="fas fa-edit"></i> Mengubah
                                </span>
                            @elseif($log->action === 'deleted')
                                <span class="badge bg-danger p-2">
                                    <i class="fas fa-trash"></i> Menghapus
                                </span>
                            @endif
                        </div>
                    </div>

                    <div class="mb-3">
                        <label class="small text-muted d-block">Model & ID</label>
                        <div class="fw-semibold">{{ $log->model }}</div>
                        <small class="text-muted">ID: {{ $log->model_id }}</small>
                    </div>

                    <div class="mb-3">
                        <label class="small text-muted d-block">Tanggal & Waktu</label>
                        <div class="fw-semibold">{{ $log->created_at->format('d/m/Y H:i:s') }}</div>
                        <small class="text-muted">{{ $log->created_at->diffForHumans() }}</small>
                    </div>

                    <div class="mb-3">
                        <label class="small text-muted d-block">IP Address</label>
                        <code>{{ $log->ip_address ?? '-' }}</code>
                    </div>

                    <div>
                        <label class="small text-muted d-block">User Agent</label>
                        <small class="text-muted">{{ $log->user_agent ?? '-' }}</small>
                    </div>
                </div>
            </div>
        </div>

        {{-- Values Card --}}
        <div class="col-md-8">
            {{-- New Values --}}
            @if($log->new_values)
                <div class="card shadow-sm mb-4">
                    <div class="card-header bg-success text-white">
                        <h6 class="mb-0">
                            @if($log->action === 'created')
                                <i class="fas fa-plus"></i> Nilai Baru (Dibuat)
                            @else
                                <i class="fas fa-arrow-right"></i> Nilai Baru (Setelah Perubahan)
                            @endif
                        </h6>
                    </div>
                    <div class="card-body">
                        <div class="table-responsive">
                            <table class="table table-sm table-borderless">
                                <tbody>
                                    @forelse($log->new_values as $key => $value)
                                        <tr>
                                            <td class="fw-semibold" style="width: 30%;">{{ $key }}</td>
                                            <td>
                                                @if($value === '***REDACTED***')
                                                    <span class="text-danger">***REDACTED***</span>
                                                @elseif(is_array($value))
                                                    <pre class="mb-0 small"><code>{{ json_encode($value, JSON_PRETTY_PRINT) }}</code></pre>
                                                @else
                                                    <code>{{ $value }}</code>
                                                @endif
                                            </td>
                                        </tr>
                                    @empty
                                        <tr>
                                            <td class="text-muted text-center py-3">Tidak ada nilai baru</td>
                                        </tr>
                                    @endforelse
                                </tbody>
                            </table>
                        </div>
                    </div>
                </div>
            @endif

            {{-- Old Values --}}
            @if($log->old_values && $log->action !== 'created')
                <div class="card shadow-sm">
                    <div class="card-header bg-warning text-dark">
                        <h6 class="mb-0">
                            <i class="fas fa-arrow-left"></i> Nilai Lama (Sebelum Perubahan)
                        </h6>
                    </div>
                    <div class="card-body">
                        <div class="table-responsive">
                            <table class="table table-sm table-borderless">
                                <tbody>
                                    @forelse($log->old_values as $key => $value)
                                        <tr>
                                            <td class="fw-semibold" style="width: 30%;">{{ $key }}</td>
                                            <td>
                                                @if($value === '***REDACTED***')
                                                    <span class="text-danger">***REDACTED***</span>
                                                @elseif(is_array($value))
                                                    <pre class="mb-0 small"><code>{{ json_encode($value, JSON_PRETTY_PRINT) }}</code></pre>
                                                @else
                                                    <code>{{ $value }}</code>
                                                @endif
                                            </td>
                                        </tr>
                                    @empty
                                        <tr>
                                            <td class="text-muted text-center py-3">Tidak ada nilai lama</td>
                                        </tr>
                                    @endforelse
                                </tbody>
                            </table>
                        </div>
                    </div>
                </div>
            @endif
        </div>
    </div>
</div>
@endsection
