<?php

namespace App\Http\Controllers;

use App\Models\Video;
use App\Models\VideoEdit;
use App\Services\VideoService;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Auth;

class VideoEditController extends Controller
{
    protected $videoService;

    public function __construct(VideoService $videoService)
    {
        $this->videoService = $videoService;
    }

    public function store(Request $request, Video $video)
    {
        $request->validate([
            'edit_data' => 'required|array',
            'edit_data.trim' => 'sometimes|array',
            'edit_data.trim.start' => 'sometimes|numeric|min:0',
            'edit_data.trim.end' => 'sometimes|numeric|min:0|max:' . $video->duration,
            'edit_data.overlays' => 'sometimes|array',
            'edit_data.overlays.*.type' => 'sometimes|in:text',
            'edit_data.overlays.*.text' => 'sometimes|string|max:500',
            'edit_data.aspect_ratio' => 'sometimes|in:16:9,9:16,1:1,4:3,21:9',
            'edit_data.resolution' => 'sometimes|array',
            'edit_data.resolution.width' => 'sometimes|integer|min:240|max:3840',
            'edit_data.resolution.height' => 'sometimes|integer|min:240|max:2160',
        ]);

        try {
            $editData = $request->input('edit_data');
            
            // Validate trim times
            if (isset($editData['trim'])) {
                $trim = $editData['trim'];
                if (isset($trim['start']) && isset($trim['end'])) {
                    if ($trim['start'] >= $trim['end']) {
                        return response()->json([
                            'success' => false,
                            'message' => 'Trim start time must be less than end time'
                        ], 422);
                    }
                }
            }

            $edit = $this->videoService->saveEdit($video, $editData, Auth::id());

            return response()->json([
                'success' => true,
                'edit' => [
                    'id' => $edit->id,
                    'edit_data' => $edit->edit_data,
                    'output_aspect_ratio' => $edit->output_aspect_ratio,
                    'output_width' => $edit->output_width,
                    'output_height' => $edit->output_height,
                    'created_at' => $edit->created_at,
                ],
                'csrf_token' => csrf_token() // Add CSRF token
            ]);

        } catch (\Exception $e) {
            return response()->json([
                'success' => false,
                'message' => 'Failed to save edit: ' . $e->getMessage()
            ], 500);
        }
    }

    public function show(Video $video, VideoEdit $edit)
    {
        if ($edit->video_id !== $video->id) {
            return response()->json(['error' => 'Edit not found for this video'], 404);
        }

        return response()->json([
            'edit' => [
                'id' => $edit->id,
                'edit_data' => $edit->edit_data,
                'output_aspect_ratio' => $edit->output_aspect_ratio,
                'output_width' => $edit->output_width,
                'output_height' => $edit->output_height,
                'created_at' => $edit->created_at,
            ]
        ]);
    }

    public function destroy(Video $video, VideoEdit $edit)
    {
        if ($edit->video_id !== $video->id) {
            return response()->json(['error' => 'Edit not found for this video'], 404);
        }

        $edit->delete();

        return response()->json(['success' => true]);
    }
}