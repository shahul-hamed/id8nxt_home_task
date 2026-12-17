import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart' as p;

abstract final class AppDatabase {
  static Future<String> defaultPath() async =>
      p.join(await getDatabasesPath(), 'journal.db');
  static Future<Database> open(String path) => openDatabase(
    path,
    version: 2,
    onCreate: (db, _) => _create(db),
    onUpgrade: (db, oldVersion, _) async {
      if (oldVersion < 2) {
        await db.execute('ALTER TABLE visits RENAME TO old_visits');
        await db.execute('DROP INDEX chronology');
        await db.execute('DROP INDEX backlog');
        await _create(db);
        await db.execute(
          'INSERT INTO visits ($columns,image,thumb) SELECT $columns,image,thumb FROM old_visits',
        );
        await db.execute('DROP TABLE old_visits');
      }
    },
  );
  static Future<void> _create(Database db) async {
    await db.execute(
      'CREATE TABLE visits(id TEXT PRIMARY KEY,shop TEXT NOT NULL,outcome TEXT NOT NULL,note TEXT NOT NULL,created INTEGER NOT NULL,status TEXT NOT NULL,retries INTEGER NOT NULL,due INTEGER,error TEXT,synced INTEGER,image BLOB,thumb BLOB)',
    );
    await db.execute('CREATE INDEX chronology ON visits(created)');
    await db.execute('CREATE INDEX backlog ON visits(status,due)');
  }

  static const columns =
      'id,shop,outcome,note,created,status,retries,due,error,synced';
}
