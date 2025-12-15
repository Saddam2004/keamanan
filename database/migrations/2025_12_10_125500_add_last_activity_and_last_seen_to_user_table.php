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
        // Only modify the table if the columns are missing
        $needs = false;
        if (! Schema::hasTable('user')) {
            return;
        }
        if (! Schema::hasColumn('user', 'last_activity')) {
            $needs = true;
        }
        if (! Schema::hasColumn('user', 'last_seen')) {
            $needs = true;
        }

        if (! $needs) {
            return;
        }

        Schema::table('user', function (Blueprint $table) {
            if (! Schema::hasColumn('user', 'last_activity')) {
                $table->timestamp('last_activity')->nullable();
            }
            if (! Schema::hasColumn('user', 'last_seen')) {
                $table->timestamp('last_seen')->nullable()->after('last_activity');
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
            if (Schema::hasColumn('user', 'last_seen')) {
                $table->dropColumn('last_seen');
            }
            if (Schema::hasColumn('user', 'last_activity')) {
                $table->dropColumn('last_activity');
            }
        });
    }
};
