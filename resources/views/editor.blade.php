<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <!-- ADD THIS LINE FOR CSRF TOKEN -->
    <meta name="csrf-token" content="{{ csrf_token() }}">
    <title>Video Editor</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.0/font/bootstrap-icons.css">
    <style>
        :root {
            --primary-color: #4361ee;
            --secondary-color: #3a0ca3;
            --accent-color: #7209b7;
            --light-color: #f8f9fa;
            --dark-color: #212529;
            --success-color: #4cc9f0;
            --warning-color: #f72585;
        }

        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            min-height: 100vh;
        }

        .editor-container {
            background: white;
            border-radius: 15px;
            box-shadow: 0 20px 60px rgba(0, 0, 0, 0.3);
            overflow: hidden;
            min-height: 90vh;
        }

        .sidebar {
            background: var(--light-color);
            border-right: 1px solid #dee2e6;
            padding: 20px;
        }

        .main-content {
            padding: 20px;
        }

        .video-preview-container {
            background: #000;
            border-radius: 10px;
            overflow: hidden;
            position: relative;
        }

        .timeline-container {
            background: #2c3e50;
            border-radius: 8px;
            padding: 15px;
            margin-top: 20px;
        }

        .controls-container {
            background: var(--light-color);
            border-radius: 10px;
            padding: 15px;
            margin-top: 20px;
        }

        .upload-area {
            border: 3px dashed var(--primary-color);
            border-radius: 10px;
            padding: 40px 20px;
            text-align: center;
            cursor: pointer;
            transition: all 0.3s;
        }

        .upload-area:hover {
            background: rgba(67, 97, 238, 0.1);
            border-color: var(--accent-color);
        }

        .upload-area.dragover {
            background: rgba(67, 97, 238, 0.2);
            border-color: var(--success-color);
        }

        .video-player {
            width: 100%;
            max-height: 400px;
            background: #000;
        }

        .timeline {
            height: 60px;
            background: #34495e;
            border-radius: 5px;
            position: relative;
            cursor: pointer;
        }

        .playhead {
            position: absolute;
            top: 0;
            bottom: 0;
            width: 2px;
            background: var(--warning-color);
            z-index: 10;
        }

        .trim-handle {
            position: absolute;
            top: 0;
            bottom: 0;
            width: 8px;
            background: var(--primary-color);
            cursor: ew-resize;
            z-index: 5;
        }

        .trim-handle.start {
            left: 0;
        }

        .trim-handle.end {
            right: 0;
        }

        .trim-area {
            position: absolute;
            top: 0;
            bottom: 0;
            background: rgba(67, 97, 238, 0.3);
        }

        .overlay-item {
            position: absolute;
            border: 2px dashed var(--success-color);
            resize: both;
            overflow: hidden;
            min-width: 50px;
            min-height: 30px;
            cursor: move;
        }

        .overlay-text {
            width: 100%;
            height: 100%;
            padding: 5px;
            background: rgba(0, 0, 0, 0.7);
            color: white;
            font-family: Arial, sans-serif;
            border: none;
            outline: none;
            resize: none;
        }

        .btn-primary {
            background: var(--primary-color);
            border: none;
        }

        .btn-primary:hover {
            background: var(--secondary-color);
        }

        .btn-success {
            background: var(--success-color);
            border: none;
        }

        .progress-bar {
            background: var(--primary-color);
        }

        .aspect-ratio-btn {
            border: 2px solid transparent;
            transition: all 0.3s;
        }

        .aspect-ratio-btn.active {
            border-color: var(--primary-color);
            background: rgba(67, 97, 238, 0.1);
        }

        .loading-spinner {
            display: none;
            position: fixed;
            top: 0;
            left: 0;
            right: 0;
            bottom: 0;
            background: rgba(0, 0, 0, 0.8);
            z-index: 1000;
            justify-content: center;
            align-items: center;
        }

        .loading-spinner.active {
            display: flex;
        }

        @media (max-width: 768px) {
            .editor-container {
                border-radius: 0;
                min-height: 100vh;
            }
        }
    </style>
</head>

<body>
    <div class="container-fluid py-4">
        <div class="row justify-content-center">
            <div class="col-12 col-xl-10">
                <div class="editor-container">
                    <div class="row g-0">
                        <!-- Sidebar -->
                        <div class="col-md-3 sidebar">
                            <h3 class="mb-4">Video Editor</h3>

                            <!-- Upload Section -->
                            <div class="mb-4">
                                <h5>Upload Video</h5>
                                <div id="uploadArea" class="upload-area">
                                    <i class="bi bi-cloud-arrow-up fs-1 text-primary"></i>
                                    <p class="mt-2">Drag & drop video file</p>
                                    <p class="text-muted small">or click to browse</p>
                                    <input type="file" id="videoUpload" accept="video/*" class="d-none">
                                    <p class="text-muted small mt-2">Max size: 500MB</p>
                                    <p class="text-muted small">Supported: MP4, MOV, AVI, MKV</p>
                                </div>
                                <div id="uploadProgress" class="progress mt-3 d-none">
                                    <div class="progress-bar progress-bar-striped progress-bar-animated"
                                        role="progressbar" style="width: 0%"></div>
                                </div>
                            </div>

                            <!-- Video Info -->
                            <div id="videoInfo" class="mb-4 d-none">
                                <h5>Video Info</h5>
                                <div class="card">
                                    <div class="card-body">
                                        <h6 id="videoName" class="card-title"></h6>
                                        <p class="card-text small">
                                            <i class="bi bi-clock"></i> Duration: <span id="videoDuration"></span><br>
                                            <i class="bi bi-aspect-ratio"></i> Resolution: <span id="videoResolution"></span><br>
                                            <i class="bi bi-file-earmark"></i> Size: <span id="videoSize"></span>
                                        </p>
                                    </div>
                                </div>
                            </div>

                            <!-- Aspect Ratio -->
                            <div class="mb-4">
                                <h5>Aspect Ratio</h5>
                                <div class="btn-group w-100" role="group">
                                    <button type="button" class="btn btn-outline-primary aspect-ratio-btn active" data-ratio="16:9">
                                        16:9
                                    </button>
                                    <button type="button" class="btn btn-outline-primary aspect-ratio-btn" data-ratio="9:16">
                                        9:16
                                    </button>
                                    <button type="button" class="btn btn-outline-primary aspect-ratio-btn" data-ratio="1:1">
                                        1:1
                                    </button>
                                </div>
                            </div>

                            <!-- Text Overlay -->
                            <div class="mb-4">
                                <h5>Text Overlay</h5>
                                <button id="addTextBtn" class="btn btn-primary w-100 mb-2">
                                    <i class="bi bi-textarea-t"></i> Add Text
                                </button>
                                <div id="textControls" class="d-none">
                                    <div class="mb-2">
                                        <label class="form-label small">Text Content</label>
                                        <textarea id="textContent" class="form-control form-control-sm" rows="2"></textarea>
                                    </div>
                                    <div class="row g-2 mb-2">
                                        <div class="col-6">
                                            <label class="form-label small">Font Size</label>
                                            <input type="number" id="textSize" class="form-control form-control-sm" value="24" min="12" max="72">
                                        </div>
                                        <div class="col-6">
                                            <label class="form-label small">Color</label>
                                            <input type="color" id="textColor" class="form-control form-control-sm" value="#ffffff">
                                        </div>
                                    </div>
                                    <div class="row g-2 mb-2">
                                        <div class="col-6">
                                            <label class="form-label small">Start Time (s)</label>
                                            <input type="number" id="textStart" class="form-control form-control-sm" value="0" min="0" step="0.1">
                                        </div>
                                        <div class="col-6">
                                            <label class="form-label small">Duration (s)</label>
                                            <input type="number" id="textDuration" class="form-control form-control-sm" value="5" min="1" step="0.1">
                                        </div>
                                    </div>
                                    <button id="saveTextBtn" class="btn btn-success btn-sm w-100">Save Text</button>
                                </div>
                            </div>

                            <!-- Export Button -->
                            <div>
                                <button id="exportBtn" class="btn btn-success w-100" disabled>
                                    <i class="bi bi-download"></i> Export Video
                                </button>
                                <div id="exportProgress" class="progress mt-3 d-none">
                                    <div class="progress-bar progress-bar-striped progress-bar-animated"
                                        role="progressbar" style="width: 0%"></div>
                                </div>
                            </div>
                        </div>

                        <!-- Main Content -->
                        <div class="col-md-9 main-content">
                            <!-- Video Preview -->
                            <div class="video-preview-container">
                                <video id="videoPlayer" class="video-player" controls>
                                    Your browser does not support the video tag.
                                </video>
                                <div id="overlayContainer" style="position: absolute; top: 0; left: 0; width: 100%; height: 100%; pointer-events: none;"></div>
                            </div>

                            <!-- Timeline -->
                            <div class="timeline-container">
                                <h6 class="text-light mb-3">Timeline</h6>
                                <div class="timeline" id="timeline">
                                    <div class="trim-handle start" id="trimStart"></div>
                                    <div class="trim-handle end" id="trimEnd"></div>
                                    <div class="trim-area" id="trimArea"></div>
                                    <div class="playhead" id="playhead"></div>
                                </div>
                                <div class="d-flex justify-content-between mt-2 text-light small">
                                    <span id="currentTime">0:00</span>
                                    <span id="trimStartTime">0:00</span>
                                    <span id="trimEndTime">0:00</span>
                                    <span id="totalTime">0:00</span>
                                </div>
                                <div class="mt-3">
                                    <button id="setStartBtn" class="btn btn-sm btn-outline-light">
                                        <i class="bi bi-arrow-left-circle"></i> Set Start
                                    </button>
                                    <button id="setEndBtn" class="btn btn-sm btn-outline-light ms-2">
                                        <i class="bi bi-arrow-right-circle"></i> Set End
                                    </button>
                                    <button id="clearTrimBtn" class="btn btn-sm btn-outline-warning ms-2">
                                        <i class="bi bi-x-circle"></i> Clear Trim
                                    </button>
                                </div>
                            </div>

                            <!-- Controls -->
                            <div class="controls-container">
                                <div class="row">
                                    <div class="col-md-6">
                                        <h6>Playback Controls</h6>
                                        <div class="btn-group" role="group">
                                            <button id="playBtn" class="btn btn-primary">
                                                <i class="bi bi-play-fill"></i> Play
                                            </button>
                                            <button id="pauseBtn" class="btn btn-primary">
                                                <i class="bi bi-pause-fill"></i> Pause
                                            </button>
                                            <button id="stopBtn" class="btn btn-primary">
                                                <i class="bi bi-stop-fill"></i> Stop
                                            </button>
                                        </div>
                                        <div class="mt-3">
                                            <label class="form-label small">Volume</label>
                                            <input type="range" id="volumeSlider" class="form-range" min="0" max="1" step="0.1" value="1">
                                        </div>
                                    </div>
                                    <div class="col-md-6">
                                        <h6>Active Overlays</h6>
                                        <div id="overlayList" class="list-group small">
                                            <!-- Overlays will be listed here -->
                                        </div>
                                        <button id="clearOverlaysBtn" class="btn btn-sm btn-outline-danger mt-2">
                                            <i class="bi bi-trash"></i> Clear All Overlays
                                        </button>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <!-- Loading Spinner -->
    <div id="loadingSpinner" class="loading-spinner">
        <div class="text-center">
            <div class="spinner-border text-primary" style="width: 3rem; height: 3rem;" role="status">
                <span class="visually-hidden">Loading...</span>
            </div>
            <div class="mt-3 text-white">
                <h4 id="loadingText">Processing...</h4>
                <div class="progress mt-2" style="width: 300px;">
                    <div id="loadingProgress" class="progress-bar" role="progressbar" style="width: 0%"></div>
                </div>
            </div>
        </div>
    </div>

    <!-- Export Modal -->
    <div class="modal fade" id="exportModal" tabindex="-1">
        <div class="modal-dialog">
            <div class="modal-content">
                <div class="modal-header">
                    <h5 class="modal-title">Export Settings</h5>
                    <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
                </div>
                <div class="modal-body">
                    <div class="mb-3">
                        <label class="form-label">Format</label>
                        <select id="exportFormat" class="form-select">
                            <option value="mp4" selected>MP4</option>
                            <option value="webm">WebM</option>
                            <option value="mov">MOV</option>
                        </select>
                    </div>
                    <div class="mb-3">
                        <label class="form-label">Quality</label>
                        <select id="exportQuality" class="form-select">
                            <option value="low">Low (Smaller file)</option>
                            <option value="medium" selected>Medium (Recommended)</option>
                            <option value="high">High (Better quality)</option>
                            <option value="ultra">Ultra (Best quality)</option>
                        </select>
                    </div>
                    <div id="exportStatus" class="d-none">
                        <div class="alert alert-info">
                            <h6>Exporting...</h6>
                            <div class="progress">
                                <div id="modalExportProgress" class="progress-bar" role="progressbar" style="width: 0%"></div>
                            </div>
                            <p class="small mt-2 mb-0" id="exportStatusText">Starting export...</p>
                        </div>
                    </div>
                </div>
                <div class="modal-footer">
                    <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Cancel</button>
                    <button type="button" class="btn btn-primary" id="startExportBtn">Start Export</button>
                    <button type="button" class="btn btn-success d-none" id="downloadExportBtn">
                        <i class="bi bi-download"></i> Download
                    </button>
                </div>
            </div>
        </div>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
    <script src="https://cdn.jsdelivr.net/npm/interactjs@1.10.11/dist/interact.min.js"></script>
    <script>
        class VideoEditor {
            constructor() {
                this.videoElement = document.getElementById('videoPlayer');
                this.currentVideo = null;
                this.currentEdit = null;
                this.overlays = [];
                this.activeOverlay = null;
                this.trimStart = 0;
                this.trimEnd = 0;
                this.currentAspectRatio = '16:9';
                this.exportJob = null;

                // Store the actual video URL separately
                this.videoUrl = null;

                // Initialize
                this.initializeVideoElement();
                this.initEventListeners();
                this.initTimelineInteractions();
                this.updateUI();
            }

            initializeVideoElement() {
                // Set up video element event listeners
                this.videoElement.addEventListener('loadedmetadata', () => {
                    console.log('Video metadata loaded, duration:', this.videoElement.duration);
                    this.trimEnd = this.videoElement.duration || 0;
                    this.updateTimeline();
                });

                this.videoElement.addEventListener('error', (e) => {
                    console.error('Video error:', e);
                    console.error('Video error details:', this.videoElement.error);
                    this.showToast('Failed to load video. Please check the file format.', 'error');
                });

                this.videoElement.addEventListener('canplay', () => {
                    console.log('Video can play now');
                });
            }

            getCsrfToken() {
                // Try meta tag first (from blade template)
                const metaTag = document.querySelector('meta[name="csrf-token"]');
                if (metaTag) {
                    return metaTag.getAttribute('content');
                }

                // Try Laravel's default XSRF-TOKEN cookie
                const cookies = document.cookie.split(';');
                for (let cookie of cookies) {
                    cookie = cookie.trim();
                    if (cookie.startsWith('XSRF-TOKEN=')) {
                        return decodeURIComponent(cookie.substring('XSRF-TOKEN='.length));
                    }
                }

                console.warn('CSRF token not found');
                return '';
            }

            getHeaders(contentType = 'application/json') {
                const headers = {};

                // Only set Content-Type if not FormData
                if (contentType && contentType !== 'multipart/form-data') {
                    headers['Content-Type'] = contentType;
                }

                // Always include Accept header for JSON
                headers['Accept'] = 'application/json';

                const csrfToken = this.getCsrfToken();
                if (csrfToken) {
                    headers['X-CSRF-TOKEN'] = csrfToken;
                }

                return headers;
            }

            initEventListeners() {
                // Upload
                document.getElementById('uploadArea').addEventListener('click', () => {
                    document.getElementById('videoUpload').click();
                });

                document.getElementById('videoUpload').addEventListener('change', (e) => {
                    this.uploadVideo(e.target.files[0]);
                });

                // Drag and drop
                const uploadArea = document.getElementById('uploadArea');
                uploadArea.addEventListener('dragover', (e) => {
                    e.preventDefault();
                    uploadArea.classList.add('dragover');
                });

                uploadArea.addEventListener('dragleave', () => {
                    uploadArea.classList.remove('dragover');
                });

                uploadArea.addEventListener('drop', (e) => {
                    e.preventDefault();
                    uploadArea.classList.remove('dragover');
                    const file = e.dataTransfer.files[0];
                    if (file && file.type.startsWith('video/')) {
                        this.uploadVideo(file);
                    }
                });

                // Playback controls
                document.getElementById('playBtn').addEventListener('click', () => {
                    if (this.videoElement.src) {
                        this.videoElement.play().catch(e => {
                            console.error('Play failed:', e);
                            this.showToast('Cannot play video: ' + e.message, 'error');
                        });
                    }
                });

                document.getElementById('pauseBtn').addEventListener('click', () => {
                    if (this.videoElement.src) {
                        this.videoElement.pause();
                    }
                });

                document.getElementById('stopBtn').addEventListener('click', () => {
                    if (this.videoElement.src) {
                        this.videoElement.pause();
                        this.videoElement.currentTime = 0;
                        this.updatePlayhead();
                    }
                });

                document.getElementById('volumeSlider').addEventListener('input', (e) => {
                    this.videoElement.volume = e.target.value;
                });

                // Timeline controls
                document.getElementById('setStartBtn').addEventListener('click', () => {
                    if (this.videoElement.src) {
                        this.trimStart = this.videoElement.currentTime;
                        this.updateTimeline();
                        this.saveEdit();
                    }
                });

                document.getElementById('setEndBtn').addEventListener('click', () => {
                    if (this.videoElement.src) {
                        this.trimEnd = this.videoElement.currentTime;
                        this.updateTimeline();
                        this.saveEdit();
                    }
                });

                document.getElementById('clearTrimBtn').addEventListener('click', () => {
                    this.trimStart = 0;
                    this.trimEnd = this.currentVideo ? this.currentVideo.duration : 0;
                    this.updateTimeline();
                    this.saveEdit();
                });

                // Aspect ratio
                document.querySelectorAll('.aspect-ratio-btn').forEach(btn => {
                    btn.addEventListener('click', (e) => {
                        document.querySelectorAll('.aspect-ratio-btn').forEach(b => b.classList.remove('active'));
                        e.target.classList.add('active');
                        this.currentAspectRatio = e.target.dataset.ratio;
                        this.updatePreviewSize();
                        this.saveEdit();
                    });
                });

                // Text overlay
                document.getElementById('addTextBtn').addEventListener('click', () => {
                    this.addTextOverlay();
                });

                document.getElementById('saveTextBtn').addEventListener('click', () => {
                    if (this.activeOverlay) {
                        this.saveOverlay(this.activeOverlay);
                    }
                });

                document.getElementById('clearOverlaysBtn').addEventListener('click', () => {
                    this.overlays = [];
                    this.updateOverlayList();
                    this.saveEdit();
                });

                // Export
                document.getElementById('exportBtn').addEventListener('click', () => {
                    this.showExportModal();
                });

                document.getElementById('startExportBtn').addEventListener('click', () => {
                    this.startExport();
                });

                // Video time update
                this.videoElement.addEventListener('timeupdate', () => {
                    this.updatePlayhead();
                });

                // Text controls update
                document.getElementById('textContent').addEventListener('input', (e) => {
                    if (this.activeOverlay) {
                        this.activeOverlay.text = e.target.value;
                    }
                });

                document.getElementById('textSize').addEventListener('input', (e) => {
                    if (this.activeOverlay) {
                        this.activeOverlay.fontSize = parseInt(e.target.value);
                    }
                });

                document.getElementById('textColor').addEventListener('input', (e) => {
                    if (this.activeOverlay) {
                        this.activeOverlay.color = e.target.value;
                    }
                });

                document.getElementById('textStart').addEventListener('input', (e) => {
                    if (this.activeOverlay) {
                        this.activeOverlay.startTime = parseFloat(e.target.value);
                    }
                });

                document.getElementById('textDuration').addEventListener('input', (e) => {
                    if (this.activeOverlay) {
                        this.activeOverlay.duration = parseFloat(e.target.value);
                    }
                });
            }

            initTimelineInteractions() {
                const timeline = document.getElementById('timeline');

                if (!timeline) return;

                // Make timeline draggable for seeking
                interact(timeline)
                    .draggable({
                        listeners: {
                            move: (event) => {
                                if (!this.videoElement.src) return;

                                const rect = timeline.getBoundingClientRect();
                                const x = event.clientX - rect.left;
                                const percentage = Math.max(0, Math.min(1, x / rect.width));
                                const time = percentage * (this.videoElement.duration || 0);

                                if (!isNaN(time)) {
                                    this.videoElement.currentTime = time;
                                }
                            }
                        }
                    });

                // Trim handles
                const trimStart = document.getElementById('trimStart');
                const trimEnd = document.getElementById('trimEnd');

                if (trimStart) {
                    interact(trimStart)
                        .draggable({
                            restrict: {
                                restriction: 'parent',
                                endOnly: true
                            },
                            listeners: {
                                move: (event) => {
                                    const rect = timeline.getBoundingClientRect();
                                    const currentLeft = parseFloat(trimStart.style.left) || 0;
                                    const newLeft = Math.max(0, Math.min(currentLeft + event.dx, rect.width - 20));
                                    trimStart.style.left = `${newLeft}px`;

                                    const percentage = newLeft / rect.width;
                                    const duration = this.currentVideo?.duration || this.videoElement.duration || 1;
                                    this.trimStart = percentage * duration;
                                    this.updateTrimTimes();
                                    this.updateTrimArea();
                                    this.saveEdit();
                                }
                            }
                        });
                }

                if (trimEnd) {
                    interact(trimEnd)
                        .draggable({
                            restrict: {
                                restriction: 'parent',
                                endOnly: true
                            },
                            listeners: {
                                move: (event) => {
                                    const rect = timeline.getBoundingClientRect();
                                    const currentLeft = parseFloat(trimEnd.style.left) || rect.width;
                                    const newLeft = Math.max(20, Math.min(currentLeft + event.dx, rect.width));
                                    trimEnd.style.left = `${newLeft}px`;

                                    const percentage = newLeft / rect.width;
                                    const duration = this.currentVideo?.duration || this.videoElement.duration || 1;
                                    this.trimEnd = percentage * duration;
                                    this.updateTrimTimes();
                                    this.updateTrimArea();
                                    this.saveEdit();
                                }
                            }
                        });
                }
            }

            async uploadVideo(file) {
                if (!file) {
                    this.showToast('No file selected', 'error');
                    return;
                }

                // Validate file size (500MB limit)
                const maxSize = 500 * 1024 * 1024; // 500MB in bytes
                if (file.size > maxSize) {
                    this.showToast('File size exceeds 500MB limit', 'error');
                    return;
                }

                // Validate file type
                const validTypes = ['video/mp4', 'video/quicktime', 'video/x-msvideo', 'video/x-matroska', 'video/webm'];
                if (!validTypes.some(type => file.type.includes(type.replace('video/', '')))) {
                    this.showToast('Invalid file type. Please upload MP4, MOV, AVI, MKV, or WebM', 'error');
                    return;
                }

                this.showLoading('Uploading video...');

                const formData = new FormData();
                formData.append('video', file);
                formData.append('_token', this.getCsrfToken());

                try {
                    const response = await fetch('/videos/upload', {
                        method: 'POST',
                        body: formData,
                        headers: {
                            'X-CSRF-TOKEN': this.getCsrfToken(),
                            'Accept': 'application/json'
                        }
                    });

                    // Check response status
                    if (!response.ok) {
                        throw new Error(`HTTP ${response.status}`);
                    }

                    // Parse JSON response
                    const data = await response.json();

                    if (data.success) {
                        this.currentVideo = data.video;

                        // Create a proper URL for the video
                        const videoUrl = data.video.url;
                        console.log('Setting video source to:', videoUrl);

                        // Store the URL
                        this.videoUrl = videoUrl;

                        // Clear previous sources and set new one
                        this.videoElement.src = '';
                        this.videoElement.src = videoUrl;

                        // Wait for video to be ready
                        await new Promise((resolve, reject) => {
                            const onLoaded = () => {
                                this.videoElement.removeEventListener('loadeddata', onLoaded);
                                this.videoElement.removeEventListener('error', onError);
                                resolve();
                            };

                            const onError = (e) => {
                                this.videoElement.removeEventListener('loadeddata', onLoaded);
                                this.videoElement.removeEventListener('error', onError);
                                reject(new Error('Video failed to load'));
                            };

                            this.videoElement.addEventListener('loadeddata', onLoaded, {
                                once: true
                            });
                            this.videoElement.addEventListener('error', onError, {
                                once: true
                            });
                            this.videoElement.load();
                        });

                        console.log('Video loaded successfully, duration:', this.videoElement.duration);

                        // Set trim end to video duration
                        this.trimEnd = this.videoElement.duration || this.currentVideo.duration;

                        // Update UI
                        document.getElementById('videoName').textContent = this.currentVideo.original_name;
                        document.getElementById('videoDuration').textContent = this.formatTime(this.currentVideo.duration);
                        document.getElementById('videoResolution').textContent = `${this.currentVideo.width}x${this.currentVideo.height}`;
                        document.getElementById('videoSize').textContent = this.formatFileSize(this.currentVideo.size);
                        document.getElementById('videoInfo').classList.remove('d-none');
                        document.getElementById('exportBtn').disabled = false;

                        // Enable playback controls
                        document.getElementById('playBtn').disabled = false;
                        document.getElementById('pauseBtn').disabled = false;
                        document.getElementById('stopBtn').disabled = false;

                        // Reset edits
                        this.trimStart = 0;
                        this.overlays = [];
                        this.currentEdit = null;

                        this.updateUI();
                        this.updateTimeline();
                        this.updatePlayhead();

                        // Clear overlay container
                        const overlayContainer = document.getElementById('overlayContainer');
                        if (overlayContainer) {
                            overlayContainer.innerHTML = '';
                        }

                        this.showToast('Video uploaded successfully!', 'success');

                        // Auto-save initial edit
                        await this.saveEdit();

                    } else {
                        throw new Error(data.message || 'Upload failed');
                    }
                } catch (error) {
                    console.error('Upload error:', error);

                    // Try to get more error details
                    let errorMessage = error.message;
                    if (error.message.includes('HTTP')) {
                        errorMessage = 'Server error occurred. Please try again.';
                    }

                    this.showToast(`Upload failed: ${errorMessage}`, 'error');
                } finally {
                    this.hideLoading();
                }
            }

            addTextOverlay() {
                if (!this.currentVideo) {
                    this.showToast('Please upload a video first', 'error');
                    return;
                }

                const overlay = {
                    id: Date.now(),
                    type: 'text',
                    text: 'Your Text Here',
                    x: 50,
                    y: 50,
                    width: 200,
                    height: 100,
                    fontSize: 24,
                    color: '#ffffff',
                    startTime: 0,
                    duration: 5
                };

                this.createOverlayElement(overlay);
                this.overlays.push(overlay);
                this.activeOverlay = overlay;

                // Update text controls
                document.getElementById('textControls').classList.remove('d-none');
                document.getElementById('textContent').value = overlay.text;
                document.getElementById('textSize').value = overlay.fontSize;
                document.getElementById('textColor').value = overlay.color;
                document.getElementById('textStart').value = overlay.startTime;
                document.getElementById('textDuration').value = overlay.duration;

                this.updateOverlayList();
                this.saveEdit();
            }

            createOverlayElement(overlay) {
                const container = document.getElementById('overlayContainer');
                if (!container) return;

                const overlayEl = document.createElement('div');
                overlayEl.className = 'overlay-item';
                overlayEl.dataset.id = overlay.id;
                overlayEl.style.left = `${overlay.x}px`;
                overlayEl.style.top = `${overlay.y}px`;
                overlayEl.style.width = `${overlay.width}px`;
                overlayEl.style.height = `${overlay.height}px`;
                overlayEl.style.pointerEvents = 'auto';
                overlayEl.style.zIndex = '1000';

                const textarea = document.createElement('textarea');
                textarea.className = 'overlay-text';
                textarea.value = overlay.text;
                textarea.style.fontSize = `${overlay.fontSize}px`;
                textarea.style.color = overlay.color;
                textarea.style.backgroundColor = 'rgba(0,0,0,0.7)';
                textarea.style.width = '100%';
                textarea.style.height = '100%';
                textarea.style.border = 'none';
                textarea.style.padding = '5px';
                textarea.style.resize = 'none';
                textarea.style.overflow = 'hidden';

                overlayEl.appendChild(textarea);
                container.appendChild(overlayEl);

                // Make draggable and resizable
                this.makeOverlayInteractive(overlayEl, overlay);

                // Update overlay on text change
                textarea.addEventListener('input', (e) => {
                    overlay.text = e.target.value;
                    this.saveEdit();
                });

                // Set as active when clicked
                overlayEl.addEventListener('click', (e) => {
                    e.stopPropagation();
                    this.setActiveOverlay(overlay);
                });

                // Double-click to edit text
                overlayEl.addEventListener('dblclick', (e) => {
                    e.stopPropagation();
                    textarea.focus();
                });
            }

            makeOverlayInteractive(element, overlay) {
                if (!interact || !element) return;

                interact(element)
                    .draggable({
                        modifiers: [
                            interact.modifiers.restrictRect({
                                restriction: 'parent',
                                endOnly: true
                            })
                        ],
                        listeners: {
                            start: (event) => {
                                element.style.zIndex = '1001';
                            },
                            move: (event) => {
                                const x = (parseFloat(element.style.left) || 0) + event.dx;
                                const y = (parseFloat(element.style.top) || 0) + event.dy;

                                element.style.left = `${x}px`;
                                element.style.top = `${y}px`;

                                overlay.x = x;
                                overlay.y = y;
                            },
                            end: (event) => {
                                element.style.zIndex = '1000';
                                this.saveEdit();
                            }
                        }
                    })
                    .resizable({
                        edges: {
                            left: true,
                            right: true,
                            bottom: true,
                            top: true
                        },
                        modifiers: [
                            interact.modifiers.restrictSize({
                                min: {
                                    width: 50,
                                    height: 30
                                }
                            })
                        ],
                        listeners: {
                            move: (event) => {
                                overlay.width = event.rect.width;
                                overlay.height = event.rect.height;
                                overlay.x = event.rect.left;
                                overlay.y = event.rect.top;

                                Object.assign(element.style, {
                                    width: `${event.rect.width}px`,
                                    height: `${event.rect.height}px`,
                                    left: `${event.rect.left}px`,
                                    top: `${event.rect.top}px`
                                });
                            },
                            end: (event) => {
                                this.saveEdit();
                            }
                        }
                    });
            }

            setActiveOverlay(overlay) {
                this.activeOverlay = overlay;

                // Update UI
                document.getElementById('textControls').classList.remove('d-none');
                document.getElementById('textContent').value = overlay.text;
                document.getElementById('textSize').value = overlay.fontSize;
                document.getElementById('textColor').value = overlay.color;
                document.getElementById('textStart').value = overlay.startTime;
                document.getElementById('textDuration').value = overlay.duration;

                // Highlight active overlay
                document.querySelectorAll('.overlay-item').forEach(el => {
                    el.style.border = '2px dashed #ccc';
                });
                const activeElement = document.querySelector(`.overlay-item[data-id="${overlay.id}"]`);
                if (activeElement) {
                    activeElement.style.border = '2px solid var(--success-color)';
                }
            }

            saveOverlay(overlay) {
                if (!overlay) return;

                overlay.text = document.getElementById('textContent').value;
                overlay.fontSize = parseInt(document.getElementById('textSize').value);
                overlay.color = document.getElementById('textColor').value;
                overlay.startTime = parseFloat(document.getElementById('textStart').value);
                overlay.duration = parseFloat(document.getElementById('textDuration').value);

                // Update element
                const element = document.querySelector(`.overlay-item[data-id="${overlay.id}"]`);
                if (element) {
                    const textarea = element.querySelector('.overlay-text');
                    if (textarea) {
                        textarea.value = overlay.text;
                        textarea.style.fontSize = `${overlay.fontSize}px`;
                        textarea.style.color = overlay.color;
                    }
                }

                this.saveEdit();
                this.showToast('Overlay saved!', 'success');
            }

            async saveEdit() {
                if (!this.currentVideo) return;

                const editData = {
                    trim: {
                        start: this.trimStart,
                        end: this.trimEnd
                    },
                    overlays: this.overlays,
                    aspect_ratio: this.currentAspectRatio
                };

                try {
                    const response = await fetch(`/videos/${this.currentVideo.id}/edits`, {
                        method: 'POST',
                        headers: this.getHeaders(),
                        body: JSON.stringify({
                            edit_data: editData
                        })
                    });

                    if (!response.ok) {
                        throw new Error(`HTTP ${response.status}`);
                    }

                    const data = await response.json();
                    if (data.success) {
                        this.currentEdit = data.edit;
                        console.log('Edit saved successfully:', this.currentEdit.id);
                    } else {
                        console.warn('Edit save response indicated failure:', data);
                    }
                } catch (error) {
                    console.error('Failed to save edit:', error);
                }
            }

            updateUI() {
                // Update time displays
                if (this.currentVideo) {
                    const totalTimeElement = document.getElementById('totalTime');
                    if (totalTimeElement) {
                        totalTimeElement.textContent = this.formatTime(this.currentVideo.duration);
                    }
                }
            }

            updateTimeline() {
                const duration = this.currentVideo?.duration || this.videoElement.duration || 1;

                const timeline = document.getElementById('timeline');
                if (!timeline) return;

                const startPercent = (this.trimStart / duration) * 100;
                const endPercent = (this.trimEnd / duration) * 100;

                const trimStartElement = document.getElementById('trimStart');
                const trimEndElement = document.getElementById('trimEnd');

                if (trimStartElement) trimStartElement.style.left = `${startPercent}%`;
                if (trimEndElement) trimEndElement.style.left = `${endPercent}%`;

                this.updateTrimArea();
                this.updateTrimTimes();
            }

            updateTrimArea() {
                const duration = this.currentVideo?.duration || this.videoElement.duration || 1;
                const startPercent = (this.trimStart / duration) * 100;
                const endPercent = (this.trimEnd / duration) * 100;

                const trimAreaElement = document.getElementById('trimArea');
                if (trimAreaElement) {
                    trimAreaElement.style.left = `${startPercent}%`;
                    trimAreaElement.style.width = `${endPercent - startPercent}%`;
                }
            }

            updatePlayhead() {
                if (!this.videoElement.src) return;

                const currentTime = this.videoElement.currentTime;
                const duration = this.videoElement.duration || this.currentVideo?.duration || 1;

                if (isNaN(currentTime) || isNaN(duration) || duration <= 0) return;

                const percent = (currentTime / duration) * 100;

                const playheadElement = document.getElementById('playhead');
                const currentTimeElement = document.getElementById('currentTime');

                if (playheadElement) playheadElement.style.left = `${percent}%`;
                if (currentTimeElement) currentTimeElement.textContent = this.formatTime(currentTime);

                // Show/hide overlays based on time
                this.updateOverlayVisibility(currentTime);
            }

            updateOverlayVisibility(currentTime) {
                this.overlays.forEach(overlay => {
                    const element = document.querySelector(`.overlay-item[data-id="${overlay.id}"]`);
                    if (element) {
                        const isVisible = currentTime >= overlay.startTime &&
                            currentTime <= (overlay.startTime + overlay.duration);
                        element.style.display = isVisible ? 'block' : 'none';
                    }
                });
            }

            updateTrimTimes() {
                const trimStartTimeElement = document.getElementById('trimStartTime');
                const trimEndTimeElement = document.getElementById('trimEndTime');

                if (trimStartTimeElement) trimStartTimeElement.textContent = this.formatTime(this.trimStart);
                if (trimEndTimeElement) trimEndTimeElement.textContent = this.formatTime(this.trimEnd);
            }

            updateOverlayList() {
                const list = document.getElementById('overlayList');
                if (!list) return;

                list.innerHTML = '';

                if (this.overlays.length === 0) {
                    const emptyItem = document.createElement('div');
                    emptyItem.className = 'list-group-item text-center text-muted';
                    emptyItem.textContent = 'No overlays added';
                    list.appendChild(emptyItem);
                    return;
                }

                this.overlays.forEach(overlay => {
                    const item = document.createElement('div');
                    item.className = 'list-group-item list-group-item-action';
                    item.innerHTML = `
                <div class="d-flex justify-content-between align-items-center">
                    <div>
                        <strong>${overlay.text.substring(0, 20)}${overlay.text.length > 20 ? '...' : ''}</strong>
                        <div class="text-muted small">
                            ${this.formatTime(overlay.startTime)} - ${this.formatTime(overlay.startTime + overlay.duration)}
                        </div>
                    </div>
                    <button class="btn btn-sm btn-outline-danger delete-overlay" data-id="${overlay.id}">
                        <i class="bi bi-trash"></i>
                    </button>
                </div>
            `;

                    const deleteButton = item.querySelector('.delete-overlay');
                    if (deleteButton) {
                        deleteButton.addEventListener('click', (e) => {
                            e.stopPropagation();
                            this.deleteOverlay(overlay.id);
                        });
                    }

                    item.addEventListener('click', () => {
                        this.setActiveOverlay(overlay);
                    });

                    list.appendChild(item);
                });
            }

            deleteOverlay(id) {
                this.overlays = this.overlays.filter(overlay => overlay.id !== id);

                const element = document.querySelector(`.overlay-item[data-id="${id}"]`);
                if (element) {
                    element.remove();
                }

                if (this.activeOverlay && this.activeOverlay.id === id) {
                    this.activeOverlay = null;
                    const textControls = document.getElementById('textControls');
                    if (textControls) {
                        textControls.classList.add('d-none');
                    }
                }

                this.updateOverlayList();
                this.saveEdit();
            }

            updatePreviewSize() {
                console.log('Aspect ratio changed to:', this.currentAspectRatio);
            }

            showExportModal() {
                if (!this.currentVideo || !this.currentEdit) {
                    this.showToast('Please upload a video and make edits first', 'error');
                    return;
                }

                const modalElement = document.getElementById('exportModal');
                if (!modalElement) return;

                const modal = new bootstrap.Modal(modalElement);
                modal.show();

                // Reset modal state
                const exportStatus = document.getElementById('exportStatus');
                const startExportBtn = document.getElementById('startExportBtn');
                const downloadExportBtn = document.getElementById('downloadExportBtn');
                const modalExportProgress = document.getElementById('modalExportProgress');
                const exportStatusText = document.getElementById('exportStatusText');

                if (exportStatus) exportStatus.classList.add('d-none');
                if (startExportBtn) {
                    startExportBtn.classList.remove('d-none');
                    startExportBtn.disabled = false;
                }
                if (downloadExportBtn) downloadExportBtn.classList.add('d-none');
                if (modalExportProgress) modalExportProgress.style.width = '0%';
                if (exportStatusText) exportStatusText.textContent = 'Starting export...';
            }

            async startExport() {
                if (!this.currentVideo || !this.currentEdit) {
                    this.showToast('Please create an edit first', 'error');
                    return;
                }

                const format = document.getElementById('exportFormat').value;
                const quality = document.getElementById('exportQuality').value;

                const exportStatus = document.getElementById('exportStatus');
                const startExportBtn = document.getElementById('startExportBtn');

                if (exportStatus) exportStatus.classList.remove('d-none');
                if (startExportBtn) {
                    startExportBtn.disabled = true;
                    startExportBtn.classList.add('d-none');
                }

                this.showLoading('Starting export process...');

                try {
                    const response = await fetch(`/exports/videos/${this.currentVideo.id}/export`, {
                        method: 'POST',
                        headers: this.getHeaders(),
                        body: JSON.stringify({
                            edit_id: this.currentEdit.id,
                            format: format,
                            quality: quality
                        })
                    });

                    if (!response.ok) {
                        throw new Error(`HTTP ${response.status}`);
                    }

                    const data = await response.json();

                    if (data.success) {
                        this.exportJob = data.export;
                        this.showToast('Export process started!', 'success');
                        this.hideLoading();
                        this.pollExportStatus();
                    } else {
                        throw new Error(data.message || 'Export failed to start');
                    }
                } catch (error) {
                    console.error('Export start error:', error);
                    this.hideLoading();

                    const exportStatusText = document.getElementById('exportStatusText');
                    if (exportStatusText) {
                        exportStatusText.textContent = `Error: ${error.message}`;
                    }
                    if (startExportBtn) {
                        startExportBtn.disabled = false;
                        startExportBtn.classList.remove('d-none');
                    }
                    this.showToast(`Export failed: ${error.message}`, 'error');
                }
            }

            async pollExportStatus() {
                if (!this.exportJob) return;

                let retryCount = 0;
                const maxRetries = 60; // 5 minutes max (checking every 5 seconds)

                const poll = async () => {
                    try {
                        const response = await fetch(`/exports/${this.exportJob.id}/status`);
                        if (!response.ok) {
                            throw new Error(`HTTP ${response.status}`);
                        }

                        const data = await response.json();

                        const exportData = data.export;
                        const progress = exportData.progress || 0;

                        const modalExportProgress = document.getElementById('modalExportProgress');
                        const exportStatusText = document.getElementById('exportStatusText');
                        const downloadExportBtn = document.getElementById('downloadExportBtn');
                        const startExportBtn = document.getElementById('startExportBtn');

                        if (modalExportProgress) modalExportProgress.style.width = `${progress}%`;
                        if (exportStatusText) {
                            exportStatusText.textContent = `Exporting... ${progress}% (${exportData.status})`;
                        }

                        if (exportData.status === 'completed') {
                            if (downloadExportBtn) {
                                downloadExportBtn.classList.remove('d-none');
                                // Set up download button
                                downloadExportBtn.onclick = () => {
                                    if (exportData.download_url) {
                                        window.open(exportData.download_url, '_blank');
                                    }
                                };
                            }
                            if (exportStatusText) {
                                exportStatusText.textContent = 'Export completed!';
                            }
                            this.showToast('Video exported successfully!', 'success');
                            return; // Stop polling
                        } else if (exportData.status === 'failed') {
                            if (exportStatusText) {
                                exportStatusText.textContent = `Export failed: ${exportData.error_message}`;
                            }
                            if (startExportBtn) {
                                startExportBtn.disabled = false;
                                startExportBtn.classList.remove('d-none');
                            }
                            this.showToast(`Export failed: ${exportData.error_message}`, 'error');
                            return; // Stop polling
                        } else if (exportData.status === 'processing') {
                            // Continue polling
                            if (retryCount < maxRetries) {
                                retryCount++;
                                setTimeout(poll, 5000); // Check every 5 seconds
                            } else {
                                if (exportStatusText) {
                                    exportStatusText.textContent = 'Export taking longer than expected...';
                                }
                                this.showToast('Export is taking longer than expected. Please check back later.', 'warning');
                                // Continue polling but less frequently
                                setTimeout(poll, 30000); // Check every 30 seconds
                            }
                        } else if (exportData.status === 'pending') {
                            // If still pending after a few checks, something is wrong
                            if (retryCount > 10) {
                                if (exportStatusText) {
                                    exportStatusText.textContent = 'Export stuck in pending state. Please try again.';
                                }
                                if (startExportBtn) {
                                    startExportBtn.disabled = false;
                                    startExportBtn.classList.remove('d-none');
                                }
                                this.showToast('Export seems to be stuck. Please try again.', 'error');
                                return;
                            }

                            retryCount++;
                            setTimeout(poll, 5000);
                        }
                    } catch (error) {
                        console.error('Error polling export status:', error);

                        if (retryCount < maxRetries) {
                            retryCount++;
                            const delay = Math.min(5000 * retryCount, 30000); // Max 30 seconds
                            setTimeout(poll, delay);
                        } else {
                            const exportStatusText = document.getElementById('exportStatusText');
                            const startExportBtn = document.getElementById('startExportBtn');

                            if (exportStatusText) {
                                exportStatusText.textContent = 'Failed to check export status. Please refresh and check again.';
                            }
                            if (startExportBtn) {
                                startExportBtn.disabled = false;
                                startExportBtn.classList.remove('d-none');
                            }
                            this.showToast('Failed to check export status', 'error');
                        }
                    }
                };

                // Start polling
                poll();
            }

            showLoading(message) {
                const loadingText = document.getElementById('loadingText');
                const loadingSpinner = document.getElementById('loadingSpinner');

                if (loadingText) loadingText.textContent = message;
                if (loadingSpinner) loadingSpinner.classList.add('active');
            }

            hideLoading() {
                const loadingSpinner = document.getElementById('loadingSpinner');
                if (loadingSpinner) {
                    loadingSpinner.classList.remove('active');
                }
            }

            showToast(message, type = 'info') {
                // Create toast element
                const toast = document.createElement('div');
                toast.className = `toast align-items-center text-bg-${type === 'error' ? 'danger' : (type === 'success' ? 'success' : 'info')} border-0`;
                toast.setAttribute('role', 'alert');

                const icon = type === 'success' ? 'bi-check-circle' : type === 'error' ? 'bi-exclamation-circle' : 'bi-info-circle';

                toast.innerHTML = `
            <div class="d-flex align-items-center">
                <div class="toast-body d-flex align-items-center">
                    <i class="bi ${icon} me-2"></i>
                    ${message}
                </div>
                <button type="button" class="btn-close btn-close-white me-2" data-bs-dismiss="toast"></button>
            </div>
        `;

                // Add to container
                let container = document.querySelector('.toast-container');
                if (!container) {
                    container = document.createElement('div');
                    container.className = 'toast-container position-fixed bottom-0 end-0 p-3';
                    document.body.appendChild(container);
                }

                container.appendChild(toast);

                // Show toast
                const bsToast = new bootstrap.Toast(toast, {
                    delay: 3000
                });
                bsToast.show();

                // Remove after hide
                toast.addEventListener('hidden.bs.toast', () => {
                    toast.remove();
                });
            }

            formatTime(seconds) {
                if (isNaN(seconds) || seconds === 0) return '0:00';
                const mins = Math.floor(seconds / 60);
                const secs = Math.floor(seconds % 60);
                return `${mins}:${secs.toString().padStart(2, '0')}`;
            }

            formatFileSize(bytes) {
                if (isNaN(bytes) || bytes === 0) return '0 Bytes';
                const k = 1024;
                const sizes = ['Bytes', 'KB', 'MB', 'GB'];
                const i = Math.floor(Math.log(bytes) / Math.log(k));
                return parseFloat((bytes / Math.pow(k, i)).toFixed(2)) + ' ' + sizes[i];
            }
        }

        // Initialize editor when page loads
        document.addEventListener('DOMContentLoaded', () => {
            window.videoEditor = new VideoEditor();
        });
    </script>
</body>

</html>