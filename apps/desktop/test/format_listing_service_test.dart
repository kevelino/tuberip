import 'package:desktop/services/format_listing_service.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('withoutCookies removes cookie flags and their values', () {
    const args = [
      'yt-dlp',
      '--cookies-from-browser',
      'firefox',
      '--list-formats',
      '--cookies',
      '/tmp/cookies.txt',
      'https://example.com/video',
    ];
    expect(
      FormatListingService.withoutCookies(args),
      ['yt-dlp', '--list-formats', 'https://example.com/video'],
    );
  });

  test('withoutCookies leaves cookie-free commands untouched', () {
    const args = ['yt-dlp', '--list-formats', 'https://example.com/video'];
    expect(FormatListingService.withoutCookies(args), args);
  });
}
