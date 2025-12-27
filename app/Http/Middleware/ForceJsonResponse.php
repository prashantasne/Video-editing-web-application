<?php

namespace App\Http\Middleware;

use Closure;
use Illuminate\Http\Request;
use Symfony\Component\HttpFoundation\Response;

class ForceJsonResponse
{
    /**
     * Handle an incoming request.
     *
     * @param  \Closure(\Illuminate\Http\Request): (\Symfony\Component\HttpFoundation\Response)  $next
     */
    public function handle(Request $request, Closure $next): Response
    {
        // Force JSON response for API-like routes
        if ($request->is('videos/*') || 
            $request->is('exports/*') ||
            $request->is('*/upload') ||
            $request->is('*/edits') ||
            $request->is('*/export') ||
            $request->expectsJson()) {
            
            $request->headers->set('Accept', 'application/json');
            
            $response = $next($request);
            
            // Ensure JSON content type
            if (!$response->headers->has('Content-Type')) {
                $response->header('Content-Type', 'application/json');
            }
            
            return $response;
        }
        
        return $next($request);
    }
}