<?php

namespace App\Http\Controllers;

use App\Models\Video;
use App\Services\VideoService;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Auth;
use Illuminate\Support\Facades\Storage;
use Illuminate\Support\Facades\Log;
use Illuminate\Support\Str;
use Illuminate\Support\Facades\File;
use Illuminate\Support\Facades\Validator;

class VideoController extends Controller
{
    protected $videoService;

    public function __construct(VideoService $videoService)
    {
        $this->videoService = $videoService;
    }

    public function upload(Request $request)
    {
        try {
            Log::info('Upload request received', [
                'has_file' => $request->hasFile('video'),
                'file_size' => $request->file('video') ? $request->file('video')->getSize() : 0,
                'file_name' => $request->file('video') ? $request->file('video')->getClientOriginalName() : 'none'
            ]);

            $validator = Validator::make($request->all(), [
                'video' => 'required|file|mimetypes:video/mp4,video/mov,video/avi,video/mkv,video/x-msvideo,video/quicktime,video/webm|max:512000'
            ]);

            if ($validator->fails()) {
                Log::warning('Upload validation failed', ['errors' => $validator->errors()->all()]);
                return response()->json([
                    'success' => false,
                    'message' => $validator->errors()->first()
                ], 422);
            }

            $file = $request->file('video');
            $originalName = $file->getClientOriginalName();
            $mimeType = $file->getMimeType();
            $fileSize = $file->getSize();
            
            Log::info('Processing file upload', [
                'name' => $originalName,
                'size' => $fileSize,
                'type' => $mimeType
            ]);

            // Generate unique filename
            $uniqueFilename = Str::uuid() . '_' . time() . '.' . $file->getClientOriginalExtension();
            
            // Create directory if it doesn't exist
            $directory = 'videos/originals';
            $relativePath = $directory . '/' . $uniqueFilename;
            $fullPath = public_path($relativePath);
            
            // Ensure directory exists
            if (!File::exists(dirname($fullPath))) {
                File::makeDirectory(dirname($fullPath), 0755, true, true);
                Log::info('Created directory: ' . dirname($fullPath));
            }
            
            // Move the uploaded file
            Log::info('Moving file to: ' . $fullPath);
            $file->move(public_path($directory), $uniqueFilename);
            
            // Verify file was moved
            if (!file_exists($fullPath)) {
                throw new \Exception('Failed to save uploaded file to: ' . $fullPath);
            }
            
            Log::info('File saved successfully, getting metadata');
            
            // Get metadata
            $metadata = $this->videoService->metadata($relativePath);
            
            Log::info('Metadata retrieved', $metadata);
            
            // Create video record
            $videoData = [
                'original_name' => $originalName,
                'original_path' => $relativePath,
                'storage_path' => $relativePath,
                'duration' => $metadata['duration'],
                'width' => $metadata['width'],
                'height' => $metadata['height'],
                'aspect_ratio' => $metadata['aspect_ratio'],
                'mime_type' => $mimeType,
                'size' => $fileSize,
            ];
            
            $video = $this->videoService->createVideo($videoData, Auth::id());
            
            // Generate URL for the video
            $videoUrl = url('/' . $relativePath);
            
            Log::info('Video upload completed successfully', [
                'video_id' => $video->id,
                'url' => $videoUrl
            ]);
            
            return response()->json([
                'success' => true,
                'message' => 'Video uploaded successfully',
                'video' => [
                    'id' => $video->id,
                    'original_name' => $video->original_name,
                    'duration' => $video->duration,
                    'width' => $video->width,
                    'height' => $video->height,
                    'aspect_ratio' => $video->aspect_ratio,
                    'size' => $video->size,
                    'url' => $videoUrl,
                    'created_at' => $video->created_at,
                ]
            ]);
            
        } catch (\Exception $e) {
            Log::error('Upload failed: ' . $e->getMessage());
            Log::error('Trace: ' . $e->getTraceAsString());
            
            // Clean up if file was partially uploaded
            if (isset($fullPath) && file_exists($fullPath)) {
                @unlink($fullPath);
                Log::info('Cleaned up partial upload: ' . $fullPath);
            }
            
            return response()->json([
                'success' => false,
                'message' => 'Upload failed: ' . $e->getMessage()
            ], 500);
        }
    }

    public function show(Video $video)
    {
        try {
            // Generate URL for the video
            $videoUrl = url('/' . $video->original_path);
            
            // Check if file exists
            $fileExists = file_exists(public_path($video->original_path));
            
            if (!$fileExists) {
                Log::warning('Video file not found: ' . $video->original_path);
            }
            
            return response()->json([
                'video' => [
                    'id' => $video->id,
                    'original_name' => $video->original_name,
                    'duration' => $video->duration,
                    'width' => $video->width,
                    'height' => $video->height,
                    'aspect_ratio' => $video->aspect_ratio,
                    'size' => $video->size,
                    'url' => $videoUrl,
                    'file_exists' => $fileExists,
                    'created_at' => $video->created_at,
                    'edits' => $video->edits->map(function($edit) {
                        return [
                            'id' => $edit->id,
                            'edit_data' => $edit->edit_data,
                            'output_aspect_ratio' => $edit->output_aspect_ratio,
                            'created_at' => $edit->created_at,
                        ];
                    }),
                ]
            ]);
        } catch (\Exception $e) {
            return response()->json([
                'success' => false,
                'message' => 'Failed to fetch video details'
            ], 500);
        }
    }

    public function destroy(Video $video)
    {
        try {
            // Delete stored file from public directory
            $filePath = public_path($video->original_path);
            if (file_exists($filePath)) {
                unlink($filePath);
            }
            
            // Delete export files
            foreach ($video->exports as $export) {
                if ($export->output_path) {
                    $exportPath = public_path($export->output_path);
                    if (file_exists($exportPath)) {
                        unlink($exportPath);
                    }
                }
            }
            
            $video->delete();
            
            return response()->json(['success' => true]);
            
        } catch (\Exception $e) {
            return response()->json([
                'success' => false,
                'message' => 'Failed to delete video'
            ], 500);
        }
    }
}