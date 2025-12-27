<?php

return [
    'ffmpeg_path' => env('FFMPEG_PATH', '/usr/bin/ffmpeg'),
    'ffprobe_path' => env('FFPROBE_PATH', '/usr/bin/ffprobe'),
    
    'aspect_ratios' => [
        '16:9' => ['name' => 'Landscape', 'width' => 1920, 'height' => 1080],
        '9:16' => ['name' => 'Vertical', 'width' => 1080, 'height' => 1920],
        '1:1' => ['name' => 'Square', 'width' => 1080, 'height' => 1080],
        '4:3' => ['name' => 'Standard', 'width' => 1440, 'height' => 1080],
        '21:9' => ['name' => 'Cinematic', 'width' => 2560, 'height' => 1080],
    ],
    
    'max_upload_size' => env('MAX_UPLOAD_SIZE', 512000), // in KB
    'allowed_formats' => ['mp4', 'mov', 'avi', 'mkv', 'wmv', 'flv', 'webm'],
    
    'export' => [
        'default_format' => 'mp4',
        'default_preset' => 'medium',
        'presets' => [
            'low' => [
                'video_bitrate' => '1000k',
                'audio_bitrate' => '128k',
                'crf' => 28,
            ],
            'medium' => [
                'video_bitrate' => '2500k',
                'audio_bitrate' => '192k',
                'crf' => 23,
            ],
            'high' => [
                'video_bitrate' => '5000k',
                'audio_bitrate' => '256k',
                'crf' => 18,
            ],
            'ultra' => [
                'video_bitrate' => '8000k',
                'audio_bitrate' => '320k',
                'crf' => 16,
            ],
        ],
        'max_duration' => 3600, // 1 hour max for safety
    ],
    
    'storage' => [
        'originals' => 'videos/originals',
        'exports' => 'videos/exports',
        'thumbnails' => 'videos/thumbnails',
    ],
    
    'queue' => [
        'name' => 'video-rendering',
        'timeout' => 7200,
        'retries' => 3,
    ],
];