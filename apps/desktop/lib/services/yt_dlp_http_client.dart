import 'dart:async';
import 'dart:convert';
import 'dart:developer' as developer;
import 'dart:io';
import 'dart:typed_data';

import '../core/constants.dart';

/// Runs an HTTP operation once more when the failure can be transient.
Future<T> retryTransientHttpOperation<T>(Future<T> Function() operation) async {
  for (var attempt = 1; attempt <= 2; attempt++) {
    try {
      return await operation();
    } catch (error, stackTrace) {
      if (attempt == 2 || !isRetryableHttpError(error)) {
        Error.throwWithStackTrace(error, stackTrace);
      }
      await Future<void>.delayed(const Duration(milliseconds: 400));
    }
  }
  throw StateError('Unreachable HTTP retry state');
}

bool isRetryableHttpError(Object error) {
  if (error is SocketException || error is TimeoutException) return true;
  if (error is StateError) {
    return error.message.toString().startsWith('Empty download') ||
        error.message.toString().startsWith('Size mismatch downloading');
  }
  if (error is HttpException) {
    final status = RegExp(r'HTTP (\d{3})').firstMatch(error.message);
    if (status == null) return true;
    final code = int.parse(status.group(1)!);
    return code == 408 || code == 429 || code >= 500;
  }
  return false;
}

Uint8List validateYtDlpResponseBytes(
  List<int> bytes, {
  required Uri uri,
  int? expectedLength,
}) {
  if (bytes.isEmpty) throw StateError('Empty download from $uri');
  if (expectedLength != null &&
      expectedLength > 0 &&
      bytes.length != expectedLength) {
    throw StateError(
      'Size mismatch downloading $uri: expected $expectedLength bytes, received ${bytes.length}',
    );
  }
  return Uint8List.fromList(bytes);
}

/// HTTP reader for GitHub release metadata and yt-dlp assets.
class YtDlpHttpClient {
  YtDlpHttpClient({this.onRetry});

  final void Function(String message, Object error)? onRetry;

  Future<String> getString(Uri uri) async => utf8.decode(await getBytes(uri));

  Future<Uint8List> getBytes(Uri uri, {int? expectedLength}) async {
    var attempt = 0;
    try {
      return await retryTransientHttpOperation(() async {
        attempt++;
        try {
          return await _getBytesOnce(uri, expectedLength: expectedLength);
        } catch (error) {
          if (attempt > 1 || !isRetryableHttpError(error)) rethrow;
          final message =
              'transient HTTP failure (attempt $attempt/2); retrying';
          if (onRetry != null) {
            onRetry!(message, error);
          } else {
            developer.log(message, name: 'YtDlpHttpClient', error: error);
          }
          rethrow;
        }
      });
    } catch (error, stackTrace) {
      Error.throwWithStackTrace(error, stackTrace);
    }
  }

  Future<Uint8List> _getBytesOnce(Uri uri, {int? expectedLength}) async {
    final client = HttpClient();
    try {
      client.userAgent = 'TubeRip/${AppConstants.appVersion}';
      client.connectionTimeout = const Duration(seconds: 20);
      final request = await client.getUrl(uri);
      request.headers.set(
        HttpHeaders.userAgentHeader,
        'TubeRip/${AppConstants.appVersion}',
      );
      request.headers.set(
        HttpHeaders.acceptHeader,
        'application/vnd.github+json',
      );
      final response = await request.close().timeout(
        const Duration(seconds: 90),
      );
      if (response.statusCode < 200 || response.statusCode >= 300) {
        throw HttpException('HTTP ${response.statusCode}', uri: uri);
      }
      final builder = BytesBuilder(copy: false);
      await for (final chunk in response.timeout(const Duration(seconds: 90))) {
        builder.add(chunk);
      }
      return validateYtDlpResponseBytes(
        builder.takeBytes(),
        uri: uri,
        expectedLength: expectedLength,
      );
    } finally {
      client.close(force: true);
    }
  }
}
