# TubeRip

Desktop app for downloading video and audio from many supported websites on Linux and Windows.
Built with **Flutter**, **yt-dlp**, and **ffmpeg**.

TubeRip uses yt-dlp's site extractors, so it can work with YouTube, X, Facebook, and many other services. Availability depends on the site, link, and access requirements; website changes can affect support. See yt-dlp's [current supported sites](https://github.com/yt-dlp/yt-dlp/blob/master/supportedsites.md) and try the URL in TubeRip.

## Download

**Recommended** — install the latest AppImage and add a menu entry (no sudo):

```bash
curl -fsSL https://raw.githubusercontent.com/kevelino/tuberip/main/install.sh | sh
```

Or grab the **AppImage** from [GitHub Releases](https://github.com/kevelino/tuberip/releases) (tags `v*`) and run it manually:

```bash
chmod +x TubeRip-*-x86_64.AppImage
./TubeRip-*-x86_64.AppImage
```

yt-dlp and ffmpeg are bundled in the AppImage. Re-run `install.sh` anytime to update.

## Features

- Video (MP4) and audio (mp3 / m4a) modes
- Quality presets: best, 1080, 720, 480
- Sequential download queue with live progress, speed, and ETA
- Pause / resume (Linux) and cancel
- Browser cookies or cookies.txt
- Optional subtitles, embed thumbnail & metadata
- Persistent settings
- Brand accent `#0FE5F4` from the TubeRip logo

## Requirements (development)

- [Flutter](https://docs.flutter.dev/get-started/install/linux) 3.13+
- yt-dlp and ffmpeg on `PATH` (or use the AppImage, which bundles them)

```bash
cd apps/desktop
./scripts/install-deps.sh
```

## Development

```bash
git clone https://github.com/kevelino/tuberip.git
cd tuberip/apps/desktop
flutter pub get
flutter run -d linux
```

## Project structure

```
tuberip/
├── install.sh             # Linux AppImage + desktop menu installer
├── apps/desktop/          # Flutter Linux desktop app (source of truth)
│   ├── lib/               # UI, services, yt-dlp command builder
│   ├── scripts/           # install-deps.sh, build-appimage.sh
│   ├── test/
│   └── README.md
├── .github/workflows/     # CI + AppImage release on tags v*
└── README.md
```

## Testing

```bash
cd apps/desktop
flutter analyze
flutter test
```

## Building

```bash
cd apps/desktop
flutter build linux --release
./scripts/build-appimage.sh
# → dist/TubeRip-<version>-x86_64.AppImage
```

## Architecture

Flutter spawns `yt-dlp` via `dart:io` `Process`. ffmpeg is invoked by yt-dlp for merge / audio extract. See [`apps/desktop/README.md`](apps/desktop/README.md).

## Migration note

The former PySide6 / Python UI (`src/tuberip`) has been removed. Stack is Flutter-only. Historical notes: [`MIGRATION.md`](MIGRATION.md).

## Contributing

See [`CONTRIBUTING.md`](CONTRIBUTING.md).

## License

MIT — see [`LICENSE`](LICENSE).
