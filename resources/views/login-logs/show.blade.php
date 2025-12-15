@extends('parent.parent')

@section('content')
<div class="container-fluid py-4">
    <div class="row mb-4">
        <div class="col-md-8">
            <h2 class="mb-0">
                <a href="{{ route('login-logs.index') }}" class="text-decoration-none">
                    <i class="fas fa-arrow-left"></i>
                </a>
                Detail Login Session
            </h2>
        </div>
    </div>

    <div class="row">
        {{-- Info Card --}}
        <div class="col-md-4 mb-4">
            <div class="card shadow-sm h-100">
                <div class="card-body">
                    <h6 class="card-title text-muted small fw-bold">INFORMASI SESSION</h6>
                    
                    <div class="mb-3">
                        <label class="small text-muted d-block">User</label>
                        @if($log->user)
                            <div class="fw-semibold">{{ $log->user->nama }}</div>
                            <small class="text-muted">{{ $log->user->username }}</small>
                        @else
                            <span class="text-danger">User tidak ditemukan</span>
                        @endif
                    </div>

                    <div class="mb-3">
                        <label class="small text-muted d-block">Status Login</label>
                        <div>
                            @if($log->status === 'success')
                                <span class="badge bg-success p-2">
                                    <i class="fas fa-check-circle"></i> Berhasil
                                </span>
                            @else
                                <span class="badge bg-danger p-2">
                                    <i class="fas fa-times-circle"></i> Gagal
                                </span>
                            @endif
                        </div>
                    </div>

                    @if($log->status === 'failed')
                        <div class="mb-3">
                            <label class="small text-muted d-block">Alasan Gagal</label>
                            <div class="text-danger fw-semibold">{{ $log->reason ?? 'Tidak diketahui' }}</div>
                        </div>
                    @endif

                    <div class="mb-3">
                        <label class="small text-muted d-block">Login At</label>
                        <div class="fw-semibold">{{ $log->login_at->format('d/m/Y H:i:s') }}</div>
                        <small class="text-muted">{{ $log->login_at->diffForHumans() }}</small>
                    </div>

                    @if($log->logout_at)
                        <div class="mb-3">
                            <label class="small text-muted d-block">Logout At</label>
                            <div class="fw-semibold">{{ $log->logout_at->format('d/m/Y H:i:s') }}</div>
                            <small class="text-muted">{{ $log->logout_at->diffForHumans() }}</small>
                        </div>
                    @else
                        <div class="mb-3">
                            <label class="small text-muted d-block">Status Session</label>
                            <span class="badge bg-warning text-dark">Masih Aktif</span>
                        </div>
                    @endif

                    @if($log->duration_seconds)
                        <div class="mb-3">
                            <label class="small text-muted d-block">Durasi Session</label>
                            <div class="fw-semibold">{{ $log->formatted_duration }}</div>
                        </div>
                    @endif
                </div>
            </div>
        </div>

        {{-- Device & Network Info --}}
        <div class="col-md-8">
            <div class="card shadow-sm mb-4">
                <div class="card-header bg-info text-white">
                    <h6 class="mb-0">
                        <i class="fas fa-desktop"></i> Informasi Perangkat & Jaringan
                    </h6>
                </div>
                <div class="card-body">
                    <div class="row">
                        <div class="col-md-6 mb-3">
                            <label class="small text-muted d-block fw-bold">IP Address</label>
                            <code class="fw-semibold">{{ $log->ip_address ?? 'Tidak diketahui' }}</code>
                        </div>
                        <div class="col-md-6 mb-3">
                            <label class="small text-muted d-block fw-bold">Browser / User Agent</label>
                            <small class="text-muted d-block">{{ $log->user_agent ?? 'Tidak diketahui' }}</small>
                        </div>
                    </div>
                </div>
            </div>

            {{-- Timeline --}}
            @if($log->status === 'success')
                <div class="card shadow-sm">
                    <div class="card-header bg-success text-white">
                        <h6 class="mb-0">
                            <i class="fas fa-timeline"></i> Timeline Session
                        </h6>
                    </div>
                    <div class="card-body">
                        <div class="timeline">
                            <div class="timeline-item">
                                <div class="timeline-marker bg-success"></div>
                                <div class="timeline-content">
                                    <h6 class="small fw-bold mb-0">Login Berhasil</h6>
                                    <small class="text-muted">{{ $log->login_at->format('d/m/Y H:i:s') }}</small>
                                </div>
                            </div>

                            @if($log->logout_at)
                                <div class="timeline-item">
                                    <div class="timeline-marker bg-warning"></div>
                                    <div class="timeline-content">
                                        <h6 class="small fw-bold mb-0">Logout</h6>
                                        <small class="text-muted">{{ $log->logout_at->format('d/m/Y H:i:s') }}</small>
                                        <small class="text-muted d-block">Durasi: {{ $log->formatted_duration }}</small>
                                    </div>
                                </div>
                            @else
                                <div class="timeline-item">
                                    <div class="timeline-marker bg-primary"></div>
                                    <div class="timeline-content">
                                        <h6 class="small fw-bold mb-0">Session Aktif</h6>
                                        <small class="text-muted">Belum ada logout</small>
                                    </div>
                                </div>
                            @endif
                        </div>
                    </div>
                </div>
            @endif
        </div>
    </div>
</div>

<style>
    .timeline {
        position: relative;
        padding: 20px 0;
    }

    .timeline-item {
        display: flex;
        margin-bottom: 20px;
        position: relative;
    }

    .timeline-item:not(:last-child)::before {
        content: '';
        position: absolute;
        left: 14px;
        top: 40px;
        width: 2px;
        height: 50px;
        background: #e9ecef;
    }

    .timeline-marker {
        width: 30px;
        height: 30px;
        border-radius: 50%;
        display: flex;
        align-items: center;
        justify-content: center;
        color: white;
        margin-right: 15px;
        flex-shrink: 0;
    }

    .timeline-content {
        padding-top: 5px;
    }
</style>
@endsection
