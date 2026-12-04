import 'dart:io';

import 'package:desktop/services/yt_dlp_http_client.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  const uri = 'https://api.github.com/repos/yt-dlp/yt-dlp/releases/latest';

  test('accepts bytes without relying on a Content-Length header', () {
    expect(validateYtDlpResponseBytes([1, 2, 3], uri: Uri.parse(uri)), [
      1,
      2,
      3,
    ]);
  });

  test('rejects empty responses', () {
    expect(
      () => validateYtDlpResponseBytes([], uri: Uri.parse(uri)),
      throwsA(
        isA<StateError>().having(
          (error) => error.message,
          'message',
          contains('Empty download'),
        ),
      ),
    );
  });

  test('rejects a binary whose size differs from GitHub release metadata', () {
    expect(
      () => validateYtDlpResponseBytes(
        [1, 2, 3],
        uri: Uri.parse(uri),
        expectedLength: 100,
      ),
      throwsA(
        isA<StateError>().having(
          (error) => error.message,
          'message',
          contains('expected 100 bytes, received 3'),
        ),
      ),
    );
  });

  test('retries a transient HTTP error once', () async {
    var attempts = 0;
    final result = await retryTransientHttpOperation(() async {
      attempts++;
      if (attempts == 1) {
        throw const HttpException('HTTP 503');
      }
      return 'recovered';
    });

    expect(result, 'recovered');
    expect(attempts, 2);
  });

  test('retries an incomplete asset once before failing', () async {
    var attempts = 0;
    await expectLater(
      retryTransientHttpOperation(() async {
        attempts++;
        throw StateError('Size mismatch downloading $uri');
      }),
      throwsA(isA<StateError>()),
    );
    expect(attempts, 2);
  });

  test('does not retry permanent HTTP errors', () async {
    var attempts = 0;
    await expectLater(
      retryTransientHttpOperation(() async {
        attempts++;
        throw const HttpException('HTTP 404');
      }),
      throwsA(isA<HttpException>()),
    );
    expect(attempts, 1);
  });
}
