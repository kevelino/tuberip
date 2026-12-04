import 'dart:async';
import 'dart:convert';
import 'dart:io';

import '../backend/format_list_parser.dart';

class FormatListResult {
  const FormatListResult({required this.rows, this.error});

  final List<FormatRow> rows;
  final String? error;

  bool get ok => error == null && rows.isNotEmpty;
}

/// Runs `yt-dlp --list-formats` and returns the parsed rows.
class FormatListingService {
  const FormatListingService({this.timeout = const Duration(seconds: 45)});

  final Duration timeout;

  Future<FormatListResult> load(List<String> args) async {
    if (args.isEmpty) {
      return const FormatListResult(rows: [], error: 'Empty yt-dlp command');
    }
    try {
      final result = await Process.run(
        args.first,
        args.sublist(1),
        stdoutEncoding: utf8,
        stderrEncoding: utf8,
      ).timeout(timeout);

      final rows = FormatListParser().parse(result.stdout.toString());
      if (result.exitCode != 0) {
        final lines = result.stderr
            .toString()
            .split(RegExp(r'\r?\n'))
            .map((line) => line.trim())
            .where((line) => line.isNotEmpty)
            .toList();
        final error = lines.firstWhere(
          (line) => line.startsWith('ERROR:'),
          orElse: () => lines.isNotEmpty
              ? lines.last
              : 'yt-dlp exited with code ${result.exitCode}',
        );
        return FormatListResult(rows: rows, error: error);
      }
      return FormatListResult(rows: rows);
    } catch (e) {
      return FormatListResult(rows: const [], error: 'Failed to list formats: $e');
    }
  }
}
