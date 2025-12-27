<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Relations\BelongsTo;

class VideoEdit extends Model
{
    protected $fillable = [
        'video_id',
        'edit_data',
        'output_aspect_ratio',
        'output_width',
        'output_height',
        'applied',
        'user_id'
    ];

    protected $casts = [
        'edit_data' => 'array',
        'applied' => 'boolean'
    ];

    public function video(): BelongsTo
    {
        return $this->belongsTo(Video::class);
    }

    public function user(): BelongsTo
    {
        return $this->belongsTo(User::class);
    }

    public function exports()
    {
        return $this->hasMany(VideoExport::class);
    }
}