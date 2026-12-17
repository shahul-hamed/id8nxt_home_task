import 'dart:typed_data';
import 'package:dio/dio.dart';
import '../domain/visit.dart';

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
