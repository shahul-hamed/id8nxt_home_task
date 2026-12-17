import 'dart:typed_data';
import 'package:dio/dio.dart';
import '../domain/visit.dart';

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

class Api implements Gateway {
  Api(this.client);
  final Dio client;
  @override
  Future<void> upload(Visit visit, Uint8List? photo) async {
    try {
      final response = await client.post<String>(
        '/visits',
        data: FormData.fromMap({
          'id': visit.id,
          'shop': visit.shop,
          'outcome': visit.outcome.name,
          'note': visit.note,
          'created': visit.created,
          if (photo != null)
            'photo': MultipartFile.fromBytes(photo, filename: 'shop.jpg'),
        }),
        options: Options(
          headers: {'Idempotency-Key': visit.id},
          responseType: ResponseType.plain,
        ),
      );
      if (response.data != visit.id) {
        throw const UploadError('Missing confirmation');
      }
    } on DioException catch (e) {
      final code = e.response?.statusCode ?? 0;
      final delay = int.tryParse(
        e.response?.headers.value('retry-after') ?? '',
      );
      throw UploadError(
        code == 0 ? 'Connection unavailable' : 'Server error $code',
        permanent: code >= 400 && code < 500 && code != 408 && code != 429,
        wait: delay == null ? null : Duration(seconds: delay),
      );
    }
  }
}
