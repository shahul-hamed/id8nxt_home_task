import "package:bloc_test/bloc_test.dart";
import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:id8nxt_home_task/features/visits/data/camera.dart';
import 'package:id8nxt_home_task/features/visits/domain/visit.dart';
import 'package:id8nxt_home_task/features/visits/domain/sync.dart';
import 'package:id8nxt_home_task/features/visits/presentation/blocs.dart';
import 'package:id8nxt_home_task/features/visits/presentation/home.dart';
import 'package:id8nxt_home_task/features/visits/presentation/state.dart';

class Db extends Mock implements Journal {}

class Picker extends Mock implements Camera {}

class Remote extends Mock implements Gateway {}

void main() {
  final bytes = base64Decode(
    'iVBORw0KGgoAAAANSUhEUgAAAAEAAAABCAIAAACQd1PeAAAADElEQVR4nGNgYGAAAAAEAAH2FzhVAAAAAElFTkSuQmCC',
  );
  final photos = (image: bytes, thumb: bytes);
  const visit = Visit(
    id: '1',
    shop: 'Store',
    outcome: Outcome.order,
    note: '',
    created: 0,
  );
  registerFallbackValue(visit);
  registerFallbackValue(photos);
  registerFallbackValue(bytes);
  late Db db;
  late Picker picker;
  late Remote remote;
  late SyncBloc sync;
  setUp(() {
    db = Db();
    picker = Picker();
    remote = Remote();
    when(() => picker.pick(null)).thenAnswer((_) async => null);
    when(() => picker.pick(true)).thenAnswer((_) async => photos);
    when(() => db.recover()).thenAnswer((_) async {});
    when(() => db.queue()).thenAnswer((_) async => []);
    when(() => db.save(any(), any())).thenAnswer((_) async {});
  });
  Future<void> render(WidgetTester t, List<Entry> entries) async {
    await t.binding.setSurfaceSize(const Size(420, 1050));
    addTearDown(() => t.binding.setSurfaceSize(null));
    when(() => db.today()).thenAnswer((_) => Stream.value(entries));
    await t.pumpWidget(
      MultiRepositoryProvider(
        providers: [
          RepositoryProvider<Camera>.value(value: picker),
          RepositoryProvider<Journal>.value(value: db),
        ],
        child: MultiBlocProvider(
          providers: [
            BlocProvider(create: (_) => VisitsBloc(db)),
            BlocProvider(
              create: (_) => sync = SyncBloc(SyncService(db, remote), false),
            ),
          ],
          child: const MaterialApp(home: Home()),
        ),
      ),
    );
    await t.pumpAndSettle();
  }

  blocTest<LogVisitBloc, ViewState>(
    'double submit commits one visit',
    build: () => LogVisitBloc(db, picker, recovered: photos),
    act:
        (bloc) =>
            bloc
              ..add(const Submit('Store', Outcome.order, ''))
              ..add(const Submit('Store', Outcome.order, '')),
    expect:
        () => [
          ViewState(photos: photos, busy: true),
          ViewState(photos: photos, saved: true),
        ],
    verify: (_) => verify(() => db.save(any(), any())).called(1),
  );
  blocTest<LogVisitBloc, ViewState>(
    'database failure keeps photo for another save',
    build: () {
      when(() => db.save(any(), any())).thenThrow(Exception('full'));
      return LogVisitBloc(db, picker, recovered: photos);
    },
    act: (bloc) => bloc.add(const Submit('Store', Outcome.order, '')),
    expect:
        () => [
          ViewState(photos: photos, busy: true),
          isA<ViewState>()
              .having((s) => s.error, 'error', isNotNull)
              .having((s) => s.photos, 'retained', photos)
              .having((s) => s.saved, 'saved', false),
        ],
  );
  for (final status in [Status.pending, Status.syncing, Status.synced]) {
    testWidgets('shows ${status.name}', (t) async {
      await render(t, [(visit: visit.copyWith(status: status), thumb: bytes)]);
      expect(
        find.textContaining(RegExp(status.name, caseSensitive: false)),
        findsWidgets,
      );
    });
  }
  testWidgets('offline form validates and saves', (t) async {
    await render(t, []);
    expect(find.text('No visits yet'), findsOneWidget);
    expect(find.textContaining('Offline'), findsOneWidget);
    Future<void> tap(String text) async {
      await t.ensureVisible(find.text(text).last);
      await t.tap(find.text(text).last);
      await t.pumpAndSettle();
    }

    await tap('Log visit');
    await tap('Save visit');
    expect(find.text('Enter a shop name'), findsOneWidget);
    expect(find.text('Shop front photo (optional)'), findsOneWidget);
    expect(find.text('Gallery'), findsOneWidget);
    await t.enterText(find.byType(TextFormField).first, 'Store');
    await tap('Visit outcome *');
    await tap('Order placed');
    await tap('Camera');
    expect(find.byType(Image), findsOneWidget);
    await t.tap(find.byTooltip('Remove photo'));
    await t.pumpAndSettle();
    await t.ensureVisible(find.text('Save visit'));
    await t.pumpAndSettle();
    await t.tap(find.text('Save visit'));
    await t.pumpAndSettle();
    verify(() => db.save(any(), null)).called(1);
    expect(find.text('Log visit'), findsOneWidget);
  });
  testWidgets('failed visit can retry after reconnection', (t) async {
    final failed = visit.copyWith(status: Status.failed, error: '503');
    await render(t, [(visit: failed, thumb: bytes)]);
    expect(find.textContaining('Failed'), findsOneWidget);
    sync.add(const Network(true));
    await t.pumpAndSettle();
    when(() => db.queue()).thenAnswer((_) async => [failed]);
    when(() => db.photo('1')).thenAnswer((_) async => bytes);
    when(() => db.update(any())).thenAnswer((_) async {});
    when(() => remote.upload(any(), any())).thenAnswer((_) async {});
    await t.tap(find.text('Store'));
    await t.pumpAndSettle();
    await t.tap(find.textContaining('Retry'));
    await t.pumpAndSettle();
    verify(() => remote.upload(any(), any())).called(1);
  });
}
