import 'package:dio/dio.dart';
import 'dart:typed_data';

Dio createClient() => Dio(
  BaseOptions(
    baseUrl: 'https://visits.invalid',
    connectTimeout: const Duration(seconds: 10),
    receiveTimeout: const Duration(seconds: 30),
  ),
)..httpClientAdapter = Stub();

class Stub implements HttpClientAdapter {
  Stub({this.failures = const int.fromEnvironment('FAIL_FIRST')});
  int failures;
  final accepted = <String>{};
  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    await requestStream?.drain<void>();
    await Future<void>.delayed(const Duration(milliseconds: 1200));
    final id = options.headers['Idempotency-Key'] as String;
    if (!accepted.contains(id) && failures > 0) {
      failures--;
      return ResponseBody.fromString('Unavailable', 503);
    }
    accepted.add(id);
    return ResponseBody.fromString(id, 200);
  }

  @override
  void close({bool force = false}) {}
}
