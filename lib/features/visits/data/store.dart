import '../../../core/database/app_database.dart';
import 'dart:async';
import 'dart:typed_data';
import 'package:sqflite/sqflite.dart';
import '../domain/visit.dart';

class Store implements Journal {
  Store(this.db);
  final Database db;
  final _changes = StreamController<void>.broadcast();
  static Future<Store> open(String path) async =>
      Store(await AppDatabase.open(path));
  static const columns = AppDatabase.columns;
  @override
  Future<void> save(Visit visit, Photos? photos) async {
    await db.insert('visits', {
      ...visit.toJson(),
      'image': photos?.image,
      'thumb': photos?.thumb,
    });
    refresh();
  }

  void refresh() => _changes.add(null);
  @override
  Stream<List<Entry>> today() => Stream<void>.multi((listener) {
    final sub = _changes.stream.listen(listener.addSync);
    listener.onCancel = sub.cancel;
    listener.add(null);
  }).asyncMap((_) async {
    final now = DateTime.now();
    int day(int offset) =>
        DateTime(now.year, now.month, now.day + offset).millisecondsSinceEpoch;
    final rows = await db.rawQuery(
      'SELECT $columns,thumb FROM visits WHERE created>=? AND created<? ORDER BY created DESC',
      [day(0), day(1)],
    );
    return rows
        .map((r) => (visit: Visit.fromJson(r), thumb: r['thumb'] as Uint8List?))
        .toList();
  });
  @override
  Future<Uint8List?> photo(String id) async =>
      (await db.query(
            'visits',
            columns: ['image'],
            where: 'id=?',
            whereArgs: [id],
          )).single['image']
          as Uint8List?;
  @override
  Future<void> recover() async {
    await db.update('visits', {
      'status': 'pending',
      'due': null,
    }, where: "status='syncing'");
    refresh();
  }

  @override
  Future<List<Visit>> queue() async =>
      (await db.rawQuery(
        "SELECT $columns FROM visits WHERE status IN ('pending','failed') ORDER BY created",
      )).map(Visit.fromJson).toList();
  @override
  Future<void> update(Visit visit) async {
    await db.update(
      'visits',
      visit.toJson(),
      where: 'id=?',
      whereArgs: [visit.id],
    );
    refresh();
  }
}
