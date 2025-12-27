<?php

namespace App\Providers;

use Illuminate\Support\ServiceProvider;
use Illuminate\Support\Facades\Route;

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
        // Add middleware to ensure JSON responses for API routes
        Route::prefix('videos')->middleware('web')->group(function () {
            //
        });
        
        Route::prefix('exports')->middleware('web')->group(function () {
            //
        });
    }
}