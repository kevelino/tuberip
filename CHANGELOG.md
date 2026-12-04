# Changelog

All notable changes to TubeRip will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.0.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [1.1.1] - 2026-12-04

### Fixed
- Format inspector no longer fails when browser cookies cannot be decrypted (e.g. missing `secretstorage`): it retries without cookies and shows a clear warning
- Download errors caused by the browser cookie store now explain how to install `secretstorage` or use a `cookies.txt` file

## [1.1.0] - 2026-12-04

### Added
- Format inspector: list available formats for a URL (`yt-dlp --list-formats`) and select a specific format ID to download
- Optional custom format override, persisted in settings and shown as a chip in the main screen

## [1.0.4] - 2026-12-04

### Fixed
- YouTube downloads failing with `Requested format is not available` when yt-dlp only finds SABR-only streams / storyboards (managed yt-dlp refreshed to 2026.11.23)
- yt-dlp auto-update failures were swallowed silently; startup and manual checks now show the result
- YouTube player client selection was not persisted across restarts

### Changed
- Surface an actionable hint (update yt-dlp / check the JavaScript runtime) when no downloadable format is available, keeping relevant yt-dlp warnings in the error output
- Add a final `best` fallback to the video format selector when a quality preset is unavailable
- Align the app version, pubspec version and documentation site version to 1.0.4

## [1.0.0] - 2026-08-22

### Added
- Flutter Linux desktop app (`apps/desktop`) as the sole UI
- Video (MP4) and audio (mp3 / m4a) download modes via yt-dlp
- Quality presets: best, 1080, 720, 480
- Sequential download queue with live progress, speed, and ETA
- Pause / resume (Linux) and cancel
- Browser cookies or cookies.txt; optional subtitles; embed thumbnail & metadata
- Persistent settings and dependency check
- AppImage packaging with bundled yt-dlp and ffmpeg
- GitHub Actions release workflow on tags `v*`

### Removed
- PySide6 / Python desktop application (`src/tuberip`)
- PyInstaller packaging scripts

## [0.1.0] - 2024-08-18

### Added
- Initial MVP (Python / PySide6 era)
- Video and audio download modes
- Quality selection and download queue
- Dependency check for `yt-dlp` and `ffmpeg`
