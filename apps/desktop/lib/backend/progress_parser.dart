/// Parses yt-dlp progress / speed lines from stdout.
class ProgressParser {
  const ProgressParser();

  static final _percentRe = RegExp(r'(\d+(?:\.\d+)?)\s*%');
  static final _speedRe = RegExp(r'\bat\s+([\d.]+\s*\w+/s)', caseSensitive: false);
  static final _etaRe = RegExp(r'\bETA\s+([\d:]+)', caseSensitive: false);

  /// Returns progress percent 0–100, or null if not a progress line.
  double? parsePercent(String line) {
    if (!line.contains('[download]') || !line.contains('%')) {
      return null;
    }
    final match = _percentRe.firstMatch(line);
    if (match == null) return null;
    return double.tryParse(match.group(1)!);
  }

  ({String? speed, String? eta}) parseSpeedInfo(String line) {
    final speedMatch = _speedRe.firstMatch(line);
    final etaMatch = _etaRe.firstMatch(line);
    return (
      speed: speedMatch?.group(1)?.trim(),
      eta: etaMatch != null ? 'ETA ${etaMatch.group(1)}' : null,
    );
  }

  bool isErrorLine(String line) => line.trimLeft().startsWith('ERROR:');

  /// Keeps yt-dlp warnings that explain why a download failed, while dropping
  /// unrelated noise (e.g. ffmpeg or filesystem warnings).
  bool isDiagnosticWarning(String line) {
    final trimmed = line.trimLeft();
    if (!trimmed.startsWith('WARNING:')) return false;
    final lower = trimmed.toLowerCase();
    return _diagnosticKeywords.any(lower.contains);
  }

  static const outdatedExtractorHint =
      'This may be caused by an outdated yt-dlp version. TubeRip will try to '
      'update it automatically — you can also check manually in Settings.';

  static const missingNodeHint =
      'YouTube downloads require a JavaScript runtime (Node.js or Deno) for '
      'yt-dlp\'s challenge solver. Install Node (e.g. sudo dnf install nodejs) '
      'or ensure /usr/bin/node exists.';

  static const cookieHint =
      'To use browser cookies, install the secretstorage Python module '
      '(python3 -m pip install secretstorage), or export a cookies.txt file '
      'and set it in Settings.';

  static const unavailableFormatHint =
      'No downloadable media format was found. YouTube is likely serving '
      'SABR-only streams and the JS challenge solver could not run. Update '
      'yt-dlp in Settings → Check for updates, and make sure Node.js or Deno '
      'is installed.';

  static const _diagnosticKeywords = <String>[
    'challenge',
    'sabr',
    'missing a url',
    'only images',
    'signature solving',
    'javascript',
    'js runtime',
    'outdated',
    'update',
    'extractor',
    'format',
  ];

  bool looksLikeOutdatedExtractor(String text) {
    final lower = text.toLowerCase();
    return lower.contains('needs to be reloaded') ||
        lower.contains('unable to extract') ||
        lower.contains('extraction failed') ||
        lower.contains('nsig extraction failed');
  }

  bool looksLikeMissingJsRuntime(String text) {
    final lower = text.toLowerCase();
    return lower.contains('n challenge solving failed') ||
        lower.contains('javascript runtime') ||
        (lower.contains('requested format is not available') &&
            lower.contains('only images are available'));
  }

  /// Whether yt-dlp found no usable media format (only storyboards/images).
  /// The message is usually reported alone, without any warning context.
  bool looksLikeUnavailableFormat(String text) {
    final lower = text.toLowerCase();
    return lower.contains('requested format is not available') ||
        lower.contains('only images are available');
  }

  bool looksLikeSabrOnly(String text) {
    final lower = text.toLowerCase();
    return lower.contains('sabr-only') || lower.contains('missing a url');
  }

  bool looksLikeCookieError(String text) {
    final lower = text.toLowerCase();
    return lower.contains('secretstorage') ||
        lower.contains('unable to extract cookies') ||
        (lower.contains('cookie') &&
            (lower.contains('browser') ||
                lower.contains('decrypt') ||
                lower.contains('install')));
  }

  String formatDownloadError({
    required List<String> errorLines,
    required int exitCode,
  }) {
    final raw = errorLines.isNotEmpty
        ? errorLines.join('\n')
        : 'yt-dlp exited with code $exitCode';
    if (looksLikeOutdatedExtractor(raw)) {
      return '$raw\n$outdatedExtractorHint';
    }
    final hints = <String>[];
    if (looksLikeCookieError(raw)) hints.add(cookieHint);
    if (looksLikeMissingJsRuntime(raw)) hints.add(missingNodeHint);
    if (looksLikeUnavailableFormat(raw) || looksLikeSabrOnly(raw)) {
      hints.add(unavailableFormatHint);
    }
    if (hints.isEmpty) return raw;
    return '$raw\n${hints.join('\n')}';
  }
}
