import 'dart:async';
import 'dart:convert';
import 'dart:io';

import '../backend/format_list_parser.dart';
import '../backend/progress_parser.dart';

class FormatListResult {
  const FormatListResult({required this.rows, this.error, this.warning});

  final List<FormatRow> rows;
  final String? error;
  final String? warning;

  bool get ok => error == null && rows.isNotEmpty;
}

class _ProcessOutcome {
  const _ProcessOutcome(this.exitCode, this.stdout, this.stderr);

  final int exitCode;
  final String stdout;
  final String stderr;

  bool get failed => exitCode != 0;
}

/// Runs `yt-dlp --list-formats` and returns the parsed rows.
class FormatListingService {
  const FormatListingService({this.timeout = const Duration(seconds: 45)});

  static const _parser = ProgressParser();
  static const _formatParser = FormatListParser();

  final Duration timeout;

  /// Drops `--cookies` / `--cookies-from-browser` and their values, so a
  /// broken cookie store cannot prevent users from seeing public formats.
  static List<String> withoutCookies(List<String> args) {
    final result = <String>[];
    for (var i = 0; i < args.length; i++) {
      if (args[i] == '--cookies' || args[i] == '--cookies-from-browser') {
        i++;
        continue;
      }
      result.add(args[i]);
    }
    return result;
  }

  Future<FormatListResult> load(List<String> args) async {
    if (args.isEmpty) {
      return const FormatListResult(rows: [], error: 'Empty yt-dlp command');
    }

    try {
      final first = await _run(args);
      if (!first.failed) {
        return FormatListResult(rows: _formatParser.parse(first.stdout));
      }

      final error = _errorLine(first);
      if (_parser.looksLikeCookieError(error)) {
        final retry = await _run(withoutCookies(args));
        if (!retry.failed) {
          return FormatListResult(
            rows: _formatParser.parse(retry.stdout),
            warning:
                'Could not load browser cookies ($error). Showing public '
                'formats only. ${ProgressParser.cookieHint}',
          );
        }
      }
      return FormatListResult(
        rows: _formatParser.parse(first.stdout),
        error: error,
      );
    } catch (e) {
      return FormatListResult(
        rows: const [],
        error: 'Failed to list formats: $e',
      );
    }
  }

  Future<_ProcessOutcome> _run(List<String> args) async {
    final result = await Process.run(
      args.first,
      args.sublist(1),
      stdoutEncoding: utf8,
      stderrEncoding: utf8,
    ).timeout(timeout);
    return _ProcessOutcome(
      result.exitCode,
      result.stdout.toString(),
      result.stderr.toString(),
    );
  }

  String _errorLine(_ProcessOutcome outcome) {
    final lines = outcome.stderr
        .split(RegExp(r'\r?\n'))
        .map((line) => line.trim())
        .where((line) => line.isNotEmpty)
        .toList();
    return lines.firstWhere(
      (line) => line.startsWith('ERROR:'),
      orElse: () => lines.isNotEmpty
          ? lines.last
          : 'yt-dlp exited with code ${outcome.exitCode}',
    );
  }
}
