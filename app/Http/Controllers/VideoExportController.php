<?php

namespace App\Http\Controllers;

use App\Models\Video;
use App\Models\VideoExport;
use App\Services\VideoService;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Auth;
use Illuminate\Support\Facades\Storage;
use Illuminate\Support\Facades\Response;
use Illuminate\Support\Facades\Log;

class VideoExportController extends Controller
{
    protected $videoService;

    public function __construct(VideoService $videoService)
    {
        $this->videoService = $videoService;
    }

    public function export(Request $request, Video $video)
    {
        $request->validate([
            'edit_id' => 'required|exists:video_edits,id',
            'format' => 'sometimes|in:mp4,webm,mov',
            'quality' => 'sometimes|in:low,medium,high,ultra',
        ]);

        try {
            Log::info('Starting export for video: ' . $video->id, [
                'edit_id' => $request->input('edit_id'),
                'user_id' => Auth::id(),
                'format' => $request->input('format', 'mp4'),
                'quality' => $request->input('quality', 'medium')
            ]);

            $edit = $video->edits()->findOrFail($request->input('edit_id'));
            
            // Add format and quality to edit data
            $editData = $edit->edit_data;
            $editData['format'] = $request->input('format', 'mp4');
            $editData['quality'] = $request->input('quality', 'medium');
            $edit->edit_data = $editData;
            $edit->save();
            
            // Start export immediately (synchronous processing)
            $export = $this->videoService->exportVideo($video, $edit, Auth::id());

            return response()->json([
                'success' => true,
                'export' => [
                    'id' => $export->id,
                    'status' => $export->status,
                    'progress' => $export->progress,
                    'created_at' => $export->created_at,
                    'check_url' => route('exports.status', $export),
                ],
                'csrf_token' => csrf_token()
            ]);

        } catch (\Exception $e) {
            Log::error('Export failed: ' . $e->getMessage());
            Log::error('Stack trace: ' . $e->getTraceAsString());
            return response()->json([
                'success' => false,
                'message' => 'Failed to start export: ' . $e->getMessage()
            ], 500);
        }
    }

    public function status(VideoExport $export)
    {
        if ($export->user_id && $export->user_id !== Auth::id()) {
            return response()->json(['error' => 'Unauthorized'], 403);
        }

        $status = $this->videoService->getExportStatus($export);

        return response()->json([
            'export' => $status,
            'csrf_token' => csrf_token()
        ]);
    }

    public function download(VideoExport $export)
    {
        if ($export->user_id && $export->user_id !== Auth::id()) {
            abort(403, 'Unauthorized');
        }

        if ($export->status !== 'completed' || !$export->output_path) {
            abort(404, 'Export not available');
        }

        // Check if file exists in public directory
        $filePath = public_path($export->output_path);
        if (!file_exists($filePath)) {
            abort(404, 'File not found');
        }

        $filename = 'video-export-' . $export->id . '.mp4';
        
        return Response::download($filePath, $filename);
    }

    public function index(Request $request)
    {
        $query = VideoExport::query();
        
        if ($request->has('video_id')) {
            $query->where('video_id', $request->input('video_id'));
        }
        
        if ($request->has('status')) {
            $query->where('status', $request->input('status'));
        }
        
        $exports = $query->orderBy('created_at', 'desc')
            ->paginate($request->input('per_page', 20));
        
        return response()->json([
            'exports' => $exports->map(function($export) {
                return $this->videoService->getExportStatus($export);
            }),
            'pagination' => [
                'total' => $exports->total(),
                'per_page' => $exports->perPage(),
                'current_page' => $exports->currentPage(),
                'last_page' => $exports->lastPage(),
            ],
            'csrf_token' => csrf_token()
        ]);
    }

    public function destroy(VideoExport $export)
    {
        if ($export->user_id && $export->user_id !== Auth::id()) {
            return response()->json(['error' => 'Unauthorized'], 403);
        }

        try {
            // Delete the exported file from public directory
            if ($export->output_path) {
                $filePath = public_path($export->output_path);
                if (file_exists($filePath)) {
                    unlink($filePath);
                }
            }
            
            $export->delete();
            
            return response()->json(['success' => true]);
            
        } catch (\Exception $e) {
            return response()->json([
                'success' => false,
                'message' => 'Failed to delete export'
            ], 500);
        }
    }
}