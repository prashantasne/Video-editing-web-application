<?php

namespace App\Services;

use Illuminate\Support\Facades\Storage;
use FFMpeg\FFMpeg;
use FFMpeg\FFProbe;
use FFMpeg\Coordinate\TimeCode;
use FFMpeg\Coordinate\Dimension;
use FFMpeg\Format\Video\X264;
use App\Models\Video;
use App\Models\VideoEdit;
use App\Models\VideoExport;
use Illuminate\Support\Facades\Log;
use Illuminate\Support\Facades\File;

class VideoService
{
    protected $ffmpeg = null;
    protected $ffprobe = null;
    protected $hasFFmpeg = false;

    public function __construct()
    {
        $this->initializeFFmpeg();
    }
    
    private function initializeFFmpeg(): void
    {
        try {
            $ffmpegPath = $this->getFFmpegPath('ffmpeg');
            $ffprobePath = $this->getFFmpegPath('ffprobe');
            
            if (!$ffmpegPath || !$ffprobePath) {
                Log::warning('FFmpeg not found. Video processing features will be limited.');
                $this->hasFFmpeg = false;
                return;
            }
            
            $this->ffmpeg = FFMpeg::create([
                'ffmpeg.binaries'  => $ffmpegPath,
                'ffprobe.binaries' => $ffprobePath,
                'timeout'          => 3600,
                'threads'          => 12,
            ]);
            
            $this->ffprobe = FFProbe::create([
                'ffprobe.binaries' => $ffprobePath,
            ]);
            
            $this->hasFFmpeg = true;
            Log::info('FFmpeg initialized successfully');
            
        } catch (\Exception $e) {
            Log::warning('FFmpeg initialization failed: ' . $e->getMessage());
            $this->hasFFmpeg = false;
        }
    }
    
    private function getFFmpegPath(string $command): ?string
    {
        $paths = [
            // Windows paths
            'C:\\ffmpeg\\bin\\' . $command . '.exe',
            'C:\\Program Files\\ffmpeg\\bin\\' . $command . '.exe',
            'C:\\Program Files (x86)\\ffmpeg\\bin\\' . $command . '.exe',
            // Linux paths
            '/usr/bin/' . $command,
            '/usr/local/bin/' . $command,
            '/opt/homebrew/bin/' . $command,
        ];
        
        foreach ($paths as $path) {
            if (file_exists($path)) {
                return $path;
            }
        }
        
        // Try to find in PATH
        $isWindows = strtoupper(substr(PHP_OS, 0, 3)) === 'WIN';
        if ($isWindows) {
            $output = shell_exec('where ' . $command . ' 2>nul');
        } else {
            $output = shell_exec('which ' . $command . ' 2>/dev/null');
        }
        
        if ($output && file_exists(trim($output))) {
            return trim($output);
        }
        
        return null;
    }

    public function metadata(string $path): array
    {
        // Check if path is absolute or relative
        if (!file_exists($path)) {
            // Try to treat it as relative path from public directory
            $fullPath = public_path($path);
            if (!file_exists($fullPath)) {
                throw new \Exception("Video file not found: {$path}");
            }
        } else {
            $fullPath = $path;
        }

        if (!$this->hasFFmpeg) {
            // Return basic metadata without FFmpeg
            return $this->getBasicMetadata($fullPath);
        }

        try {
            $stream = $this->ffprobe->streams($fullPath)->videos()->first();
            
            if (!$stream) {
                throw new \Exception("No video stream found");
            }

            $duration = $stream->get('duration');
            $width = $stream->get('width');
            $height = $stream->get('height');

            // Calculate aspect ratio
            $gcd = $this->gcd($width, $height);
            $aspectRatio = ($width / $gcd) . ':' . ($height / $gcd);

            return [
                'duration' => (float) $duration,
                'width' => (int) $width,
                'height' => (int) $height,
                'aspect_ratio' => $aspectRatio,
                'frame_rate' => $stream->get('r_frame_rate'),
                'bit_rate' => $stream->get('bit_rate'),
                'codec' => $stream->get('codec_name'),
                'file_size' => filesize($fullPath),
            ];
        } catch (\Exception $e) {
            Log::warning('FFmpeg metadata extraction failed: ' . $e->getMessage());
            return $this->getBasicMetadata($fullPath);
        }
    }

    private function getBasicMetadata(string $path): array
    {
        $fileSize = filesize($path);
        
        // For common video formats, we can try to guess
        $extension = strtolower(pathinfo($path, PATHINFO_EXTENSION));
        $defaultDimensions = [
            'mp4' => ['width' => 1920, 'height' => 1080],
            'mov' => ['width' => 1920, 'height' => 1080],
            'avi' => ['width' => 1280, 'height' => 720],
            'mkv' => ['width' => 1920, 'height' => 1080],
            'wmv' => ['width' => 1280, 'height' => 720],
            'webm' => ['width' => 1920, 'height' => 1080],
        ];
        
        $width = $defaultDimensions[$extension]['width'] ?? 1920;
        $height = $defaultDimensions[$extension]['height'] ?? 1080;
        
        // Calculate aspect ratio
        $gcd = $this->gcd($width, $height);
        $aspectRatio = ($width / $gcd) . ':' . ($height / $gcd);
        
        return [
            'duration' => 0,
            'width' => $width,
            'height' => $height,
            'aspect_ratio' => $aspectRatio,
            'frame_rate' => '30/1',
            'bit_rate' => null,
            'codec' => null,
            'file_size' => $fileSize,
        ];
    }

    private function gcd($a, $b)
    {
        return $b ? $this->gcd($b, $a % $b) : $a;
    }

    public function createVideo(array $data, $userId = null): Video
    {
        try {
            return Video::create([
                'original_name' => $data['original_name'],
                'original_path' => $data['original_path'],
                'storage_path' => $data['storage_path'],
                'duration' => $data['duration'],
                'width' => $data['width'],
                'height' => $data['height'],
                'aspect_ratio' => $data['aspect_ratio'],
                'mime_type' => $data['mime_type'],
                'size' => $data['size'],
                'user_id' => $userId,
            ]);
        } catch (\Exception $e) {
            Log::error('Failed to create video record: ' . $e->getMessage());
            throw new \Exception('Failed to save video information to database.');
        }
    }

    public function saveEdit(Video $video, array $editData, $userId = null): VideoEdit
    {
        // Calculate output dimensions based on aspect ratio
        $aspectRatio = $editData['aspect_ratio'] ?? '16:9';
        $dimensions = $this->calculateDimensions($aspectRatio);

        // Validate edit data before saving
        $this->validateEditData($editData, $video->duration);

        return $video->edits()->create([
            'edit_data' => $editData,
            'output_aspect_ratio' => $aspectRatio,
            'output_width' => $dimensions['width'],
            'output_height' => $dimensions['height'],
            'user_id' => $userId,
        ]);
    }

    private function validateEditData(array $editData, float $videoDuration): void
    {
        if (isset($editData['trim'])) {
            $trim = $editData['trim'];
            $start = $trim['start'] ?? 0;
            $end = $trim['end'] ?? $videoDuration;

            if ($start < 0 || $start >= $videoDuration) {
                throw new \Exception("Invalid trim start time");
            }
            if ($end < 0 || $end > $videoDuration) {
                throw new \Exception("Invalid trim end time");
            }
            if ($start >= $end) {
                throw new \Exception("Trim start time must be less than end time");
            }
        }

        if (isset($editData['overlays']) && is_array($editData['overlays'])) {
            foreach ($editData['overlays'] as $index => $overlay) {
                if (!isset($overlay['type']) || !in_array($overlay['type'], ['text'])) {
                    throw new \Exception("Invalid overlay type at index {$index}");
                }
            }
        }
    }

    // Add this method to get FFmpeg instance
    public function getFFmpegInstance()
    {
        return $this->ffmpeg;
    }

    // Update the exportVideo method to use immediate rendering
    public function exportVideo(Video $video, VideoEdit $edit, $userId = null): VideoExport
    {
        if (!$this->hasFFmpeg) {
            throw new \Exception('Video export requires FFmpeg. Please install FFmpeg on your server.');
        }

        try {
            $export = VideoExport::create([
                'video_id' => $video->id,
                'video_edit_id' => $edit->id,
                'status' => 'processing',
                'progress' => 0,
                'format' => 'mp4',
                'width' => $edit->output_width,
                'height' => $edit->output_height,
                'aspect_ratio' => $edit->output_aspect_ratio,
                'user_id' => $userId,
            ]);

            Log::info('Starting immediate video export process', [
                'export_id' => $export->id,
                'video_id' => $video->id,
                'edit_id' => $edit->id
            ]);

            // Process immediately using immediate renderer
            $renderer = new ImmediateVideoRenderer($this);
            $export = $renderer->render($video, $edit, $export);

            return $export;
        } catch (\Exception $e) {
            Log::error('Failed to create export: ' . $e->getMessage());
            throw new \Exception('Failed to start export process: ' . $e->getMessage());
        }
    }

    private function calculateDimensions(string $aspectRatio): array
    {
        [$widthRatio, $heightRatio] = explode(':', $aspectRatio);
        $ratio = $widthRatio / $heightRatio;

        $defaultResolutions = [
            '16:9' => ['width' => 1920, 'height' => 1080],
            '9:16' => ['width' => 1080, 'height' => 1920],
            '1:1' => ['width' => 1080, 'height' => 1080],
            '4:3' => ['width' => 1024, 'height' => 768],
            '3:2' => ['width' => 1200, 'height' => 800],
        ];

        $targetWidth = $defaultResolutions[$aspectRatio]['width'] ?? 1920;
        $targetHeight = $defaultResolutions[$aspectRatio]['height'] ?? 1080;

        // Ensure even dimensions (required by some codecs)
        $targetWidth = $targetWidth % 2 === 0 ? $targetWidth : $targetWidth - 1;
        $targetHeight = $targetHeight % 2 === 0 ? $targetHeight : $targetHeight - 1;

        // Minimum dimensions
        $targetWidth = max($targetWidth, 240);
        $targetHeight = max($targetHeight, 240);

        return [
            'width' => $targetWidth,
            'height' => $targetHeight,
        ];
    }

    public function getExportStatus(VideoExport $export): array
    {
        // Generate download URL for exports stored in public directory
        $downloadUrl = null;
        if ($export->output_path && $export->status === 'completed') {
            $downloadUrl = url('/' . $export->output_path);
        }
        
        return [
            'id' => $export->id,
            'video_id' => $export->video_id,
            'video_edit_id' => $export->video_edit_id,
            'status' => $export->status,
            'progress' => $export->progress,
            'format' => $export->format,
            'width' => $export->width,
            'height' => $export->height,
            'aspect_ratio' => $export->aspect_ratio,
            'output_path' => $export->output_path,
            'download_url' => $downloadUrl,
            'error_message' => $export->error_message,
            'size' => $export->size,
            'created_at' => $export->created_at?->toIso8601String(),
            'completed_at' => $export->completed_at?->toIso8601String(),
        ];
    }
    
    public function hasFFmpeg(): bool
    {
        return $this->hasFFmpeg;
    }
    
    public function testFFmpeg(): array
    {
        if (!$this->hasFFmpeg) {
            return ['success' => false, 'message' => 'FFmpeg not found'];
        }
        
        try {
            // Test FFmpeg by getting version
            $ffmpegPath = $this->getFFmpegPath('ffmpeg');
            $version = shell_exec("{$ffmpegPath} -version 2>&1 | head -1");
            
            return [
                'success' => true,
                'message' => 'FFmpeg is working',
                'version' => trim($version),
                'path' => $ffmpegPath
            ];
        } catch (\Exception $e) {
            return [
                'success' => false,
                'message' => 'FFmpeg test failed: ' . $e->getMessage()
            ];
        }
    }
}