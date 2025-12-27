<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Relations\BelongsTo;

class VideoExport extends Model
{
    protected $fillable = [
        'video_id',
        'video_edit_id',
        'output_path',
        'status',
        'progress',
        'format',
        'width',
        'height',
        'aspect_ratio',
        'error_message',
        'user_id',
        'completed_at'
    ];

    protected $casts = [
        'progress' => 'integer',
        'completed_at' => 'datetime'
    ];

    public function video(): BelongsTo
    {
        return $this->belongsTo(Video::class);
    }

    public function edit(): BelongsTo
    {
        return $this->belongsTo(VideoEdit::class, 'video_edit_id');
    }

    public function user(): BelongsTo
    {
        return $this->belongsTo(User::class);
    }

    public function getDownloadUrlAttribute(): ?string
    {
        if ($this->output_path && $this->status === 'completed') {
            return route('exports.download', $this);
        }
        return null;
    }
}