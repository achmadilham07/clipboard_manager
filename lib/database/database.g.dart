// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'database.dart';

// ignore_for_file: type=lint
class $ClipboardItemsTable extends ClipboardItems
    with TableInfo<$ClipboardItemsTable, ClipboardEntry> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ClipboardItemsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _contentMeta = const VerificationMeta(
    'content',
  );
  @override
  late final GeneratedColumn<String> content = GeneratedColumn<String>(
    'content',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _timestampMeta = const VerificationMeta(
    'timestamp',
  );
  @override
  late final GeneratedColumn<DateTime> timestamp = GeneratedColumn<DateTime>(
    'timestamp',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [id, content, timestamp];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'clipboard_items';
  @override
  VerificationContext validateIntegrity(
    Insertable<ClipboardEntry> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('content')) {
      context.handle(
        _contentMeta,
        content.isAcceptableOrUnknown(data['content']!, _contentMeta),
      );
    } else if (isInserting) {
      context.missing(_contentMeta);
    }
    if (data.containsKey('timestamp')) {
      context.handle(
        _timestampMeta,
        timestamp.isAcceptableOrUnknown(data['timestamp']!, _timestampMeta),
      );
    } else if (isInserting) {
      context.missing(_timestampMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ClipboardEntry map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ClipboardEntry(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      content: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}content'],
      )!,
      timestamp: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}timestamp'],
      )!,
    );
  }

  @override
  $ClipboardItemsTable createAlias(String alias) {
    return $ClipboardItemsTable(attachedDatabase, alias);
  }
}

class ClipboardEntry extends DataClass implements Insertable<ClipboardEntry> {
  final String id;
  final String content;
  final DateTime timestamp;
  const ClipboardEntry({
    required this.id,
    required this.content,
    required this.timestamp,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['content'] = Variable<String>(content);
    map['timestamp'] = Variable<DateTime>(timestamp);
    return map;
  }

  ClipboardItemsCompanion toCompanion(bool nullToAbsent) {
    return ClipboardItemsCompanion(
      id: Value(id),
      content: Value(content),
      timestamp: Value(timestamp),
    );
  }

  factory ClipboardEntry.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ClipboardEntry(
      id: serializer.fromJson<String>(json['id']),
      content: serializer.fromJson<String>(json['content']),
      timestamp: serializer.fromJson<DateTime>(json['timestamp']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'content': serializer.toJson<String>(content),
      'timestamp': serializer.toJson<DateTime>(timestamp),
    };
  }

  ClipboardEntry copyWith({String? id, String? content, DateTime? timestamp}) =>
      ClipboardEntry(
        id: id ?? this.id,
        content: content ?? this.content,
        timestamp: timestamp ?? this.timestamp,
      );
  ClipboardEntry copyWithCompanion(ClipboardItemsCompanion data) {
    return ClipboardEntry(
      id: data.id.present ? data.id.value : this.id,
      content: data.content.present ? data.content.value : this.content,
      timestamp: data.timestamp.present ? data.timestamp.value : this.timestamp,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ClipboardEntry(')
          ..write('id: $id, ')
          ..write('content: $content, ')
          ..write('timestamp: $timestamp')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, content, timestamp);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ClipboardEntry &&
          other.id == this.id &&
          other.content == this.content &&
          other.timestamp == this.timestamp);
}

class ClipboardItemsCompanion extends UpdateCompanion<ClipboardEntry> {
  final Value<String> id;
  final Value<String> content;
  final Value<DateTime> timestamp;
  final Value<int> rowid;
  const ClipboardItemsCompanion({
    this.id = const Value.absent(),
    this.content = const Value.absent(),
    this.timestamp = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ClipboardItemsCompanion.insert({
    required String id,
    required String content,
    required DateTime timestamp,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       content = Value(content),
       timestamp = Value(timestamp);
  static Insertable<ClipboardEntry> custom({
    Expression<String>? id,
    Expression<String>? content,
    Expression<DateTime>? timestamp,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (content != null) 'content': content,
      if (timestamp != null) 'timestamp': timestamp,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ClipboardItemsCompanion copyWith({
    Value<String>? id,
    Value<String>? content,
    Value<DateTime>? timestamp,
    Value<int>? rowid,
  }) {
    return ClipboardItemsCompanion(
      id: id ?? this.id,
      content: content ?? this.content,
      timestamp: timestamp ?? this.timestamp,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (content.present) {
      map['content'] = Variable<String>(content.value);
    }
    if (timestamp.present) {
      map['timestamp'] = Variable<DateTime>(timestamp.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ClipboardItemsCompanion(')
          ..write('id: $id, ')
          ..write('content: $content, ')
          ..write('timestamp: $timestamp, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $ClipboardItemsTable clipboardItems = $ClipboardItemsTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [clipboardItems];
}

typedef $$ClipboardItemsTableCreateCompanionBuilder =
    ClipboardItemsCompanion Function({
      required String id,
      required String content,
      required DateTime timestamp,
      Value<int> rowid,
    });
typedef $$ClipboardItemsTableUpdateCompanionBuilder =
    ClipboardItemsCompanion Function({
      Value<String> id,
      Value<String> content,
      Value<DateTime> timestamp,
      Value<int> rowid,
    });

class $$ClipboardItemsTableFilterComposer
    extends Composer<_$AppDatabase, $ClipboardItemsTable> {
  $$ClipboardItemsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get content => $composableBuilder(
    column: $table.content,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get timestamp => $composableBuilder(
    column: $table.timestamp,
    builder: (column) => ColumnFilters(column),
  );
}

class $$ClipboardItemsTableOrderingComposer
    extends Composer<_$AppDatabase, $ClipboardItemsTable> {
  $$ClipboardItemsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get content => $composableBuilder(
    column: $table.content,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get timestamp => $composableBuilder(
    column: $table.timestamp,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$ClipboardItemsTableAnnotationComposer
    extends Composer<_$AppDatabase, $ClipboardItemsTable> {
  $$ClipboardItemsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get content =>
      $composableBuilder(column: $table.content, builder: (column) => column);

  GeneratedColumn<DateTime> get timestamp =>
      $composableBuilder(column: $table.timestamp, builder: (column) => column);
}

class $$ClipboardItemsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ClipboardItemsTable,
          ClipboardEntry,
          $$ClipboardItemsTableFilterComposer,
          $$ClipboardItemsTableOrderingComposer,
          $$ClipboardItemsTableAnnotationComposer,
          $$ClipboardItemsTableCreateCompanionBuilder,
          $$ClipboardItemsTableUpdateCompanionBuilder,
          (
            ClipboardEntry,
            BaseReferences<_$AppDatabase, $ClipboardItemsTable, ClipboardEntry>,
          ),
          ClipboardEntry,
          PrefetchHooks Function()
        > {
  $$ClipboardItemsTableTableManager(
    _$AppDatabase db,
    $ClipboardItemsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ClipboardItemsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ClipboardItemsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ClipboardItemsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> content = const Value.absent(),
                Value<DateTime> timestamp = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ClipboardItemsCompanion(
                id: id,
                content: content,
                timestamp: timestamp,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String content,
                required DateTime timestamp,
                Value<int> rowid = const Value.absent(),
              }) => ClipboardItemsCompanion.insert(
                id: id,
                content: content,
                timestamp: timestamp,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$ClipboardItemsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ClipboardItemsTable,
      ClipboardEntry,
      $$ClipboardItemsTableFilterComposer,
      $$ClipboardItemsTableOrderingComposer,
      $$ClipboardItemsTableAnnotationComposer,
      $$ClipboardItemsTableCreateCompanionBuilder,
      $$ClipboardItemsTableUpdateCompanionBuilder,
      (
        ClipboardEntry,
        BaseReferences<_$AppDatabase, $ClipboardItemsTable, ClipboardEntry>,
      ),
      ClipboardEntry,
      PrefetchHooks Function()
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$ClipboardItemsTableTableManager get clipboardItems =>
      $$ClipboardItemsTableTableManager(_db, _db.clipboardItems);
}
