import 'package:desktop/backend/format_list_parser.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  const sample = '''
[youtube] Extracting URL: https://www.youtube.com/watch?v=abc
ID  EXT   RESOLUTION FPS CH |   FILESIZE   TBR PROTO | VCODEC      ACODEC   MORE INFO
-------------------------------------------------------------------------------------
sb3 mhtml 48x27        1    |                 mhtml | images                 storyboard
18  mp4   640x360     25  2 |  6.90MiB     360k https | avc1.42001E mp4a.40.2 360p
94-1 mp4  854x480     25    | ~ 5.92MiB    308k m3u8  | avc1.4D401E mp4a.40.2 [fr-FR]
''';

  test('parses format rows and skips headers/info lines', () {
    final rows = const FormatListParser().parse(sample);
    expect(rows.map((row) => row.id), ['sb3', '18', '94-1']);
    expect(rows.last.label, contains('854x480'));
  });

  test('marks storyboards as non-selectable', () {
    final rows = const FormatListParser().parse(sample);
    expect(rows.first.isImage, isTrue);
    expect(rows.first.isSelectable, isFalse);
    expect(rows.last.isSelectable, isTrue);
  });

  test('returns no rows for an empty listing', () {
    expect(const FormatListParser().parse(''), isEmpty);
  });
}
