import 'dart:io';

import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import 'package:sqlite3/sqlite3.dart';

part 'database.g.dart';

@DataClassName('ClipboardEntry')
class ClipboardItems extends Table {
  TextColumn get id => text()();
  TextColumn get content => text()();
  DateTimeColumn get timestamp => dateTime()();
  IntColumn get type => integer().withDefault(const Constant(0))();
  BlobColumn get imageData => blob().nullable()();

  @override
  Set<Column> get primaryKey => {id};
}

@DriftDatabase(tables: [ClipboardItems])
class AppDatabase extends _$AppDatabase {
  AppDatabase() : super(_openConnection());

  @override
  int get schemaVersion => 2;

  @override
  MigrationStrategy get migration {
    return MigrationStrategy(
      onCreate: (m) async {
        await m.createAll();
      },
      onUpgrade: (m, from, to) async {
        if (from < 2) {
          // Add new columns
          await m.addColumn(clipboardItems, clipboardItems.type);
          await m.addColumn(clipboardItems, clipboardItems.imageData);
        }
      },
    );
  }

  Future<List<ClipboardEntry>> getAllItems() => select(clipboardItems).get();

  Future<int> insertItem(ClipboardItemsCompanion item) =>
      into(clipboardItems).insert(item, mode: InsertMode.insertOrReplace);

  Future<void> clearAll() => delete(clipboardItems).go();

  Future<void> replaceAllItems(List<ClipboardItemsCompanion> items) async {
    await transaction(() async {
      await delete(clipboardItems).go();
      for (final item in items) {
        await insertItem(item);
      }
    });
  }
}

LazyDatabase _openConnection() {
  return LazyDatabase(() async {
    final dbFolder = await getApplicationDocumentsDirectory();
    final file = File(p.join(dbFolder.path, 'db.sqlite'));

    final cachebase = await getTemporaryDirectory();
    sqlite3.tempDirectory = cachebase.path;

    return NativeDatabase.createInBackground(file);
  });
}
