<?php

namespace App\Providers;

use Illuminate\Support\ServiceProvider;
use App\Models\Menu;
use App\Models\Kategori;
use App\Models\Pesanan;
use App\Models\Laporan;
use App\Models\User;
use App\Observers\ActivityLogObserver;

class AppServiceProvider extends ServiceProvider
{
    /**
     * Register any application services.
     */
    public function register(): void
    {
        //
    }

    /**
     * Bootstrap any application services.
     */
    public function boot(): void
    {
        // Register observers untuk melacak perubahan database
        Menu::observe(ActivityLogObserver::class);
        Kategori::observe(ActivityLogObserver::class);
        Pesanan::observe(ActivityLogObserver::class);
        Laporan::observe(ActivityLogObserver::class);
        User::observe(ActivityLogObserver::class);
    }
}
