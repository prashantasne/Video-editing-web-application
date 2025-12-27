<?php

namespace App\Services;

use App\Models\Video;
use App\Models\VideoEdit;
use App\Models\VideoExport;
use Illuminate\Support\Facades\Log;
use Illuminate\Support\Facades\File;
use FFMpeg\Coordinate\TimeCode;
use FFMpeg\Coordinate\Dimension;
use FFMpeg\Format\Video\X264;

class ImmediateVideoRenderer
{
    protected $videoService;

    public function __construct(VideoService $videoService)
    {
        $this->videoService = $videoService;
    }

    public function render(Video $video, VideoEdit $edit, VideoExport $export): VideoExport
    {
        Log::info("Starting immediate video render for export: {$export->id}");
        
        try {
            // Verify relationship integrity
            if ($edit->video_id !== $video->id) {
                throw new \Exception('Edit does not belong to the specified video.');
            }
            
            if ($export->video_id !== $video->id || $export->video_edit_id !== $edit->id) {
                throw new \Exception('Export does not match the video and edit.');
            }
            
            if ($export->status === 'completed') {
                Log::warning("Export {$export->id} is already completed, skipping.");
                return $export;
            }
            
            // Update status to processing
            $export->update([
                'status' => 'processing',
                'progress' => 10
            ]);
            
            // Process the video immediately (synchronous)
            $this->processVideo($video, $edit, $export);
            
            Log::info("Completed immediate video render for export: {$export->id}");
            return $export;
            
        } catch (\Exception $e) {
            Log::error("Video render failed for export {$export->id}: " . $e->getMessage());
            Log::error("Stack trace: " . $e->getTraceAsString());
            
            $export->update([
                'status' => 'failed',
                'error_message' => $e->getMessage(),
            ]);
            
            throw $e;
        }
    }

    private function processVideo(Video $video, VideoEdit $edit, VideoExport $export): void
    {
        if (!$this->videoService->hasFFmpeg()) {
            throw new \Exception('Video rendering requires FFmpeg. Please install FFmpeg on your server.');
        }

        try {
            Log::info('Starting video processing', [
                'export_id' => $export->id,
                'video_id' => $video->id
            ]);

            // Get input path from public directory
            $inputPath = public_path($video->original_path);
            
            // Create exports directory in public folder
            $exportsDirectory = public_path('videos/exports');
            if (!File::exists($exportsDirectory)) {
                File::makeDirectory($exportsDirectory, 0755, true);
            }
            
            $outputPath = $exportsDirectory . '/' . $export->id . '.mp4';

            // Check if input file exists
            if (!file_exists($inputPath)) {
                throw new \Exception("Input video file not found: {$inputPath}");
            }

            Log::info('Opening video with FFmpeg', ['input' => $inputPath]);
            
            // Get FFmpeg instance from service
            $ffmpeg = $this->videoService->getFFmpegInstance();
            if (!$ffmpeg) {
                throw new \Exception('FFmpeg instance not available');
            }
            
            $videoFile = $ffmpeg->open($inputPath);
            $export->update(['progress' => 20]);

            // Apply trim if specified
            if (isset($edit->edit_data['trim'])) {
                $trim = $edit->edit_data['trim'];
                $start = $trim['start'] ?? 0;
                $end = $trim['end'] ?? $video->duration;
                $duration = $end - $start;

                if ($duration > 0) {
                    Log::info('Applying trim', ['start' => $start, 'duration' => $duration]);
                    $videoFile = $videoFile->clip(
                        TimeCode::fromSeconds($start),
                        TimeCode::fromSeconds($duration)
                    );
                }
            }

            $export->update(['progress' => 40]);

            // Apply filters
            $videoFilter = $videoFile->filters();

            // Resize to target dimensions
            if ($edit->output_width && $edit->output_height) {
                Log::info('Resizing video', [
                    'width' => $edit->output_width,
                    'height' => $edit->output_height
                ]);
                $dimension = new Dimension($edit->output_width, $edit->output_height);
                $videoFilter->resize($dimension, 'fit', true);
            }

            $export->update(['progress' => 60]);

            // Apply text overlays if specified
            if (isset($edit->edit_data['overlays']) && is_array($edit->edit_data['overlays'])) {
                foreach ($edit->edit_data['overlays'] as $index => $overlay) {
                    if ($overlay['type'] === 'text') {
                        $this->addTextOverlay($videoFilter, $overlay, $edit, $index);
                    }
                }
            }

            $export->update(['progress' => 80]);

            // Set output format with optimized settings
            $format = new X264('aac', 'libx264');
            $format->setKiloBitrate(2500);
            $format->setAudioChannels(2);
            $format->setAudioKiloBitrate(192);
            
            // Simple quality settings
            $quality = $edit->edit_data['quality'] ?? 'medium';
            $qualitySettings = [
                'low' => 1000,
                'medium' => 2500,
                'high' => 5000,
                'ultra' => 8000,
            ];
            
            if (isset($qualitySettings[$quality])) {
                $format->setKiloBitrate($qualitySettings[$quality]);
            }

            Log::info('Starting video export', ['output' => $outputPath]);
            
            // Save the video
            $videoFile->save($format, $outputPath);

            // Verify output file was created
            if (!file_exists($outputPath)) {
                throw new \Exception('Output file was not created successfully.');
            }

            $fileSize = filesize($outputPath);
            
            // Store relative path for download
            $relativeOutputPath = 'videos/exports/' . $export->id . '.mp4';

            $export->update([
                'output_path' => $relativeOutputPath,
                'status' => 'completed',
                'progress' => 100,
                'size' => $fileSize,
                'completed_at' => now(),
            ]);

            Log::info("Video export completed: {$export->id}, Size: {$fileSize} bytes, Path: {$relativeOutputPath}");
        } catch (\Exception $e) {
            Log::error('Video rendering failed: ' . $e->getMessage());
            Log::error('Stack trace: ' . $e->getTraceAsString());

            if (isset($outputPath) && file_exists($outputPath)) {
                @unlink($outputPath);
            }

            throw $e;
        }
    }

    private function addTextOverlay($videoFilter, array $overlay, VideoEdit $edit, int $index): void
    {
        $text = $overlay['text'] ?? '';
        $x = $overlay['x'] ?? 0;
        $y = $overlay['y'] ?? 0;
        $fontSize = $overlay['fontSize'] ?? 24;
        $color = $overlay['color'] ?? 'white';
        $startTime = $overlay['startTime'] ?? 0;
        $duration = $overlay['duration'] ?? 10;

        if (empty($text)) {
            return;
        }

        // Escape text for FFmpeg
        $escapedText = addcslashes($text, "'\":\\");
        
        // Convert coordinates to percentages
        $xPercent = ($x / $edit->output_width) * 100;
        $yPercent = ($y / $edit->output_height) * 100;

        $filterText = "drawtext=" .
            "text='{$escapedText}':" .
            "x={$xPercent}*w/100:" .
            "y={$yPercent}*h/100:" .
            "fontsize={$fontSize}:" .
            "fontcolor={$color}:" .
            "box=1:" .
            "boxcolor=black@0.5:" .
            "boxborderw=5:" .
            "enable='between(t,{$startTime}," . ($startTime + $duration) . ")'";

        Log::info('Adding text overlay', ['text' => $text, 'filter' => $filterText]);
        $videoFilter->custom($filterText);
    }
}