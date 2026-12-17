import 'package:id8nxt_home_task/core/network/client.dart';
import 'dart:io';
import 'dart:typed_data';
import 'package:flutter_test/flutter_test.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';
import 'package:dio/dio.dart';
import 'package:id8nxt_home_task/features/visits/data/api.dart';
import 'package:id8nxt_home_task/features/visits/data/store.dart';
import 'package:id8nxt_home_task/features/visits/domain/visit.dart';
import 'package:id8nxt_home_task/features/visits/domain/sync.dart';
import 'package:id8nxt_home_task/features/visits/presentation/blocs.dart';
import 'package:id8nxt_home_task/features/visits/presentation/state.dart';
import 'package:mocktail/mocktail.dart';

class Remote extends Mock implements Gateway {}

void main() {
  sqfliteFfiInit();
  databaseFactory = databaseFactoryFfi;
  final bytes = Uint8List.fromList([1, 2, 3]);
  final pics = (image: bytes, thumb: bytes);
  final visit = Visit(
    id: 'a',
    shop: 'Shop',
    note: '',
    created: DateTime.now().millisecondsSinceEpoch,
    outcome: Outcome.order,
  );
  registerFallbackValue(visit);
  registerFallbackValue(bytes);
  late Directory dir;
  late Store store;
  late Remote remote;
  late SyncService service;
  late DateTime now;
  Future<void> open() async {
    store = await Store.open('${dir.path}/data.db');
    service = SyncService(store, remote, now: () => now);
  }

  setUp(() async {
    dir = Directory.systemTemp.createTempSync();
    remote = Remote();
    now = DateTime.now();
    await open();
    await store.save(visit, pics);
  });
  tearDown(() async {
    await store.db.close();
    dir.deleteSync(recursive: true);
  });
  Future<Duration?> run() => service.run(online: () => true);
  test(
    'migration preserves an attached photo and allows photo-free visits',
    () async {
      // Recreate the original schema, including its mandatory photo columns.
      await store.db.execute('DROP TABLE visits');
      await store.db.execute(
        'CREATE TABLE visits(id TEXT PRIMARY KEY,shop TEXT NOT NULL,outcome TEXT NOT NULL,note TEXT NOT NULL,created INTEGER NOT NULL,status TEXT NOT NULL,retries INTEGER NOT NULL,due INTEGER,error TEXT,synced INTEGER,image BLOB NOT NULL,thumb BLOB NOT NULL)',
      );
      await store.db.execute('CREATE INDEX chronology ON visits(created)');
      await store.db.execute('CREATE INDEX backlog ON visits(status,due)');
      await store.save(visit, pics);
      await store.db.setVersion(1);
      await store.db.close();
      await open();
      expect(await store.photo('a'), bytes);
      await store.save(visit.copyWith(id: 'b'), null);
      await store.db.close();
      await open();
      expect(
        (await store.today().first).firstWhere((e) => e.visit.id == 'b').thumb,
        isNull,
      );
      expect(await store.photo('b'), isNull);
      when(() => remote.upload(any(), any())).thenAnswer((_) async {});
      await run();
      verify(
        () => remote.upload(
          any(that: isA<Visit>().having((v) => v.id, 'id', 'b')),
          null,
        ),
      ).called(1);
      expect(await store.queue(), isEmpty);
    },
  );
  test('Dio omits the file part when no photo was selected', () async {
    final dio = Dio(BaseOptions(baseUrl: 'https://example.invalid'))
      ..httpClientAdapter = Stub();
    late FormData form;
    dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) {
          form = options.data as FormData;
          handler.next(options);
        },
      ),
    );
    await Api(dio).upload(visit, null);
    expect(form.files, isEmpty);
  });
  test(
    'offline save and timeout survive restart, then retry once due',
    () async {
      await service.run(online: () => false);
      expect((await store.queue()).single.status, Status.pending);
      when(
        () => remote.upload(any(), any()),
      ).thenThrow(const UploadError('timeout'));
      expect(await run(), const Duration(seconds: 5));
      await store.db.close();
      await open();
      expect(await store.photo('a'), bytes);
      expect((await store.queue()).single.retries, 1);
      expect(await run(), const Duration(seconds: 5));
      now = now.add(const Duration(seconds: 5));
      when(() => remote.upload(any(), any())).thenAnswer((_) async {});
      expect(await run(), isNull);
      expect(await store.queue(), isEmpty);
      expect((await store.today().first).single.visit.status, Status.synced);
      verify(() => remote.upload(any(), any())).called(2);
    },
  );
  test(
    'old visits recover, permanent rejection does not block queue',
    () async {
      await store.save(
        visit.copyWith(id: 'old', created: 0, status: Status.syncing),
        pics,
      );
      await store.recover();
      expect((await store.today().first).length, 1);
      when(() => remote.upload(any(), any())).thenAnswer((call) async {
        if ((call.positionalArguments.first as Visit).id == 'old') {
          throw const UploadError('invalid', permanent: true);
        }
      });
      expect(await run(), isNull);
      await run();
      expect((await store.queue()).single.status, Status.failed);
      verify(() => remote.upload(any(), any())).called(2);
    },
  );
  test('backoff caps at five minutes', () {
    expect(
      [for (int i = 0; i < 9; i++) SyncService.delay(i).inSeconds],
      [5, 10, 20, 40, 80, 160, 300, 300, 300],
    );
  });
  test('concurrent triggers serialize, manual retry bypasses delay', () async {
    var count = 0;
    when(() => remote.upload(any(), any())).thenAnswer((_) async {
      await Future<void>.delayed(const Duration(milliseconds: 10));
      if (++count == 1) throw const UploadError('503');
    });
    final bloc = SyncBloc(service, true);
    final done = store.today().firstWhere(
      (r) => r.single.visit.status == Status.synced,
    );
    bloc
      ..add(const Sync(manual: true))
      ..add(const Sync());
    await done.timeout(const Duration(seconds: 4));
    await bloc.close();
    expect(count, 2);
  });
  test('Dio stub rejects once and deduplicates repeated ids', () async {
    final adapter = Stub(failures: 1);
    final api = Api(
      Dio(BaseOptions(baseUrl: 'https://example.invalid'))
        ..httpClientAdapter = adapter,
    );
    await expectLater(api.upload(visit, bytes), throwsA(isA<UploadError>()));
    await api.upload(visit, bytes);
    await api.upload(visit, bytes);
    expect(adapter.accepted, {'a'});
  });
}
