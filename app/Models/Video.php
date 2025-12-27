<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Relations\HasMany;
use Illuminate\Database\Eloquent\Relations\HasOne;
use Illuminate\Database\Eloquent\Relations\BelongsTo;

class Video extends Model
{
    protected $fillable = [
        'original_name',
        'original_path',
        'storage_path',
        'duration',
        'width',
        'height',
        'aspect_ratio',
        'mime_type',
        'size',
        'user_id'
    ];

    protected $casts = [
        'duration' => 'float',
        'size' => 'integer',
    ];

    public function user(): BelongsTo
    {
        return $this->belongsTo(User::class);
    }

    public function edits(): HasMany
    {
        return $this->hasMany(VideoEdit::class);
    }

    public function latestEdit(): HasOne
    {
        return $this->hasOne(VideoEdit::class)->latest();
    }

    public function exports(): HasMany
    {
        return $this->hasMany(VideoExport::class);
    }
}