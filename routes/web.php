<?php

use Illuminate\Support\Facades\Route;
use App\Http\Controllers\VideoController;
use App\Http\Controllers\VideoEditController;
use App\Http\Controllers\VideoExportController;

// Add middleware to ensure JSON responses for API routes
Route::middleware(['web'])->group(function () {
    // Home route
    Route::get('/', function () {
        return view('editor');
    });
    
    // Video routes
    Route::prefix('videos')->group(function () {
        Route::post('/upload', [VideoController::class, 'upload']);
        Route::get('/{video}', [VideoController::class, 'show'])->whereNumber('video');
        Route::delete('/{video}', [VideoController::class, 'destroy'])->whereNumber('video');
    });
    
    // Edit routes
    Route::prefix('videos/{video}')->group(function () {
        Route::post('/edits', [VideoEditController::class, 'store']);
        Route::get('/edits/{edit}', [VideoEditController::class, 'show']);
        Route::delete('/edits/{edit}', [VideoEditController::class, 'destroy']);
    });
    
    // Export routes
    Route::prefix('exports')->group(function () {
        Route::post('/videos/{video}/export', [VideoExportController::class, 'export']);
        Route::get('/{export}/status', [VideoExportController::class, 'status'])->name('exports.status');
        Route::get('/{export}/download', [VideoExportController::class, 'download'])->name('exports.download');
        Route::get('/', [VideoExportController::class, 'index']);
        Route::delete('/{export}', [VideoExportController::class, 'destroy']);
    });
    
    // Test routes
Route::get('/test/ffmpeg', function() {
    $videoService = app(\App\Services\VideoService::class);
    return response()->json($videoService->testFFmpeg());
});

Route::get('/test/directories', function() {
    $directories = [
        'videos/originals' => [
            'path' => public_path('videos/originals'),
            'exists' => file_exists(public_path('videos/originals')),
            'writable' => is_writable(public_path('videos/originals')),
        ],
        'videos/exports' => [
            'path' => public_path('videos/exports'),
            'exists' => file_exists(public_path('videos/exports')),
            'writable' => is_writable(public_path('videos/exports')),
        ],
    ];
    
    return response()->json($directories);
});
});