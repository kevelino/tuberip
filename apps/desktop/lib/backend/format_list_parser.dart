/// Parses the table printed by `yt-dlp --list-formats`.
class FormatRow {
  const FormatRow({
    required this.id,
    required this.label,
    this.isImage = false,
  });

  final String id;
  final String label;
  final bool isImage;

  /// Storyboards are images, not downloadable media.
  bool get isSelectable => !isImage;
}

class FormatListParser {
  const FormatListParser();

  static final _separator = RegExp(r'^-{3,}$');
  static final _id = RegExp(r'^[A-Za-z0-9][A-Za-z0-9_-]*$');

  List<FormatRow> parse(String stdout) {
    final rows = <FormatRow>[];
    for (final raw in stdout.split(RegExp(r'\r?\n'))) {
      final line = raw.trim();
      if (line.isEmpty || _separator.hasMatch(line)) continue;
      // Headers, yt-dlp progress/info lines and warnings are not formats.
      if (line.startsWith('ID ') || line.startsWith('[')) continue;
      final first = line.split(RegExp(r'\s+')).first;
      if (!_id.hasMatch(first)) continue;

      final lower = line.toLowerCase();
      final isImage = lower.contains('images') ||
          lower.contains('storyboard') ||
          lower.contains('mhtml');
      rows.add(
        FormatRow(
          id: first,
          label: line.substring(first.length).trim(),
          isImage: isImage,
        ),
      );
    }
    return rows;
  }
}
