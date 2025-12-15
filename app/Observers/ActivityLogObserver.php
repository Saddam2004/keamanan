<?php

namespace App\Observers;

use App\Models\ActivityLog;
use Illuminate\Support\Facades\Auth;
use Illuminate\Support\Facades\Request;

class ActivityLogObserver
{
    /**
     * Handle the model "created" event.
     */
    public function created($model): void
    {
        if ($this->shouldIgnore($model)) {
            return;
        }

        ActivityLog::create([
            'user_id' => Auth::id(),
            'action' => 'created',
            'model' => class_basename($model),
            'model_id' => $model->id,
            'new_values' => $this->sanitizeValues($model->getAttributes()),
            'ip_address' => Request::ip(),
            'user_agent' => Request::userAgent(),
        ]);
    }

    /**
     * Handle the model "updated" event.
     */
    public function updated($model): void
    {
        if ($this->shouldIgnore($model)) {
            return;
        }

        $oldValues = $model->getOriginal();
        $newValues = $model->getAttributes();
        
        // Hanya catat field yang berubah
        $changes = [];
        foreach ($newValues as $key => $value) {
            if (isset($oldValues[$key]) && $oldValues[$key] !== $value) {
                $changes[$key] = $value;
            } elseif (!isset($oldValues[$key])) {
                $changes[$key] = $value;
            }
        }

        if (!empty($changes)) {
            ActivityLog::create([
                'user_id' => Auth::id(),
                'action' => 'updated',
                'model' => class_basename($model),
                'model_id' => $model->id,
                'old_values' => $this->sanitizeValues($oldValues),
                'new_values' => $this->sanitizeValues($changes),
                'ip_address' => Request::ip(),
                'user_agent' => Request::userAgent(),
            ]);
        }
    }

    /**
     * Handle the model "deleted" event.
     */
    public function deleted($model): void
    {
        if ($this->shouldIgnore($model)) {
            return;
        }

        ActivityLog::create([
            'user_id' => Auth::id(),
            'action' => 'deleted',
            'model' => class_basename($model),
            'model_id' => $model->id,
            'old_values' => $this->sanitizeValues($model->getAttributes()),
            'ip_address' => Request::ip(),
            'user_agent' => Request::userAgent(),
        ]);
    }

    /**
     * Cek apakah model harus diabaikan dari logging
     */
    private function shouldIgnore($model): bool
    {
        $ignoredModels = ['ActivityLog'];
        return in_array(class_basename($model), $ignoredModels);
    }

    /**
     * Sanitasi nilai untuk menghindari data sensitif
     */
    private function sanitizeValues(array $values): array
    {
        $sensitive = ['password', 'password_confirmation', 'token', 'secret'];
        
        foreach ($sensitive as $key) {
            if (isset($values[$key])) {
                $values[$key] = '***REDACTED***';
            }
        }
        
        return $values;
    }
}
