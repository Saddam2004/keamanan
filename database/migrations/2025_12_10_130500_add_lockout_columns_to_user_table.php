<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
    /**
     * Run the migrations.
     */
    public function up(): void
    {
        if (! Schema::hasTable('user')) {
            return;
        }

        Schema::table('user', function (Blueprint $table) {
            if (! Schema::hasColumn('user', 'failed_attempts')) {
                $table->integer('failed_attempts')->default(0)->after('role_id');
            }
            if (! Schema::hasColumn('user', 'locked_until')) {
                $table->timestamp('locked_until')->nullable()->after('failed_attempts');
            }
        });
    }

    /**
     * Reverse the migrations.
     */
    public function down(): void
    {
        if (! Schema::hasTable('user')) {
            return;
        }

        Schema::table('user', function (Blueprint $table) {
            if (Schema::hasColumn('user', 'locked_until')) {
                $table->dropColumn('locked_until');
            }
            if (Schema::hasColumn('user', 'failed_attempts')) {
                $table->dropColumn('failed_attempts');
            }
        });
    }
};
