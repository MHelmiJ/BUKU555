import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart' hide Transaction;

import '../models/transaction.dart';
import 'package:uuid/uuid.dart';

class TransactionDatabase {
  TransactionDatabase._();

  static final TransactionDatabase instance = TransactionDatabase._();

  static const _databaseName = 'buku555.db';
  static const _databaseVersion = 4;
  static const _tableName = 'transactions';

  Database? _database;

  Future<Database> get database async {
    if (_database != null) return _database!;

    final databasePath = await getDatabasesPath();
    final path = join(databasePath, _databaseName);

    _database = await openDatabase(
      path,
      version: _databaseVersion,
      onCreate: (db, version) async {
        await db.execute('''
          CREATE TABLE $_tableName (
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            type TEXT NOT NULL,
            amount_in_cents INTEGER NOT NULL,
            description TEXT NOT NULL,
            category TEXT NOT NULL,
            date TEXT NOT NULL,
            notes TEXT NOT NULL,
            receipt_path TEXT,
            sync_id TEXT NOT NULL UNIQUE,
            updated_at TEXT NOT NULL,
            sync_status TEXT NOT NULL DEFAULT 'pending',
            deleted_at TEXT
          )
        ''');
      },
      onUpgrade: (db, oldVersion, newVersion) async {
        if (oldVersion < 2 && !await _hasColumn(db, 'receipt_path')) {
          await db.execute(
            'ALTER TABLE $_tableName ADD COLUMN receipt_path TEXT',
          );
        }

        if (oldVersion < 4) {
          if (!await _hasColumn(db, 'sync_id')) {
            await db.execute(
              'ALTER TABLE $_tableName ADD COLUMN sync_id TEXT',
            );
          }

          if (!await _hasColumn(db, 'updated_at')) {
            await db.execute(
              'ALTER TABLE $_tableName ADD COLUMN updated_at TEXT',
            );
          }

          if (!await _hasColumn(db, 'sync_status')) {
            await db.execute(
              "ALTER TABLE $_tableName "
              "ADD COLUMN sync_status TEXT NOT NULL DEFAULT 'pending'",
            );
          }

          if (!await _hasColumn(db, 'deleted_at')) {
            await db.execute(
              'ALTER TABLE $_tableName ADD COLUMN deleted_at TEXT',
            );
          }

          const uuid = Uuid();
          final now = DateTime.now().toUtc().toIso8601String();

          final rowsNeedingSyncId = await db.query(
            _tableName,
            columns: ['id'],
            where: 'sync_id IS NULL OR sync_id = ?',
            whereArgs: [''],
          );

          for (final row in rowsNeedingSyncId) {
            await db.update(
              _tableName,
              {
                'sync_id': uuid.v4(),
                'updated_at': now,
                'sync_status': 'pending',
              },
              where: 'id = ?',
              whereArgs: [row['id']],
            );
          }

          await db.execute(
            'CREATE UNIQUE INDEX IF NOT EXISTS '
            'idx_transactions_sync_id ON $_tableName(sync_id)',
          );
        }
      },
    );

    return _database!;
  }

  // CREATE
  Future<int> insert(Transaction transaction) async {
    final db = await database;

    return db.insert(
      _tableName,
      _pendingValues(transaction),
    );
  }

  // READ
  Future<List<Transaction>> getAll() async {
    final db = await database;

    final rows = await db.query(
      _tableName,
      where: 'deleted_at IS NULL',
      orderBy: 'date DESC',
    );

    return rows.map(Transaction.fromMap).toList();
  }

  //for search function
  Future<List<Transaction>> searchTransactions({
    String query = '',
    String? type,
    DateTime? startDate,
    DateTime? endDate,
  }) async {
    final db = await database;

    final conditions = <String>['deleted_at IS NULL'];
    final arguments = <Object?>[];

    // The database stores these values as "income" or "expense".
    if (type == 'Income') {
      conditions.add('type = ?');
      arguments.add('income');
    } else if (type == 'Expense') {
      conditions.add('type = ?');
      arguments.add('expense');
    } else if (type == 'Savings') {
      conditions.add('type = ?');
      arguments.add('savings');
    }

    // Search both the description and category.
    final searchText = query.trim();
    if (searchText.isNotEmpty) {
      conditions.add('(description LIKE ? OR category LIKE ?)');
      arguments.add('%$searchText%');
      arguments.add('%$searchText%');
    }

    // Include transactions on or after the start date.
    if (startDate != null) {
      final startOfDay = DateTime(
        startDate.year,
        startDate.month,
        startDate.day,
      );

      conditions.add('date >= ?');
      arguments.add(startOfDay.toIso8601String());
    }

    // Include the entire end date by stopping just before the next day.
    if (endDate != null) {
      final dayAfterEnd = DateTime(
        endDate.year,
        endDate.month,
        endDate.day + 1,
      );

      conditions.add('date < ?');
      arguments.add(dayAfterEnd.toIso8601String());
    }

    final rows = await db.query(
      _tableName,
      where: conditions.isEmpty ? null : conditions.join(' AND '),
      whereArgs: conditions.isEmpty ? null : arguments,
      orderBy: 'date DESC, id DESC',
    );

    return rows.map(Transaction.fromMap).toList();
  }

  Future<List<Transaction>> getRecent({int limit = 10}) async {
    final db = await database;

    final rows = await db.query(
      _tableName,
      where: 'deleted_at IS NULL',
      orderBy: 'date DESC, id DESC',
      limit: limit,
    );

    return rows.map(Transaction.fromMap).toList();
  }

  // UPDATE
  Future<int> update(Transaction transaction) async {
    if (transaction.id == null) {
      throw ArgumentError('Cannot update a transaction without an ID.');
    }

    if (transaction.syncId == null) {
      throw ArgumentError('Cannot update a transaction without a sync ID.');
    }

    final db = await database;

    return db.update(
      _tableName,
      _pendingValues(transaction),
      where: 'id = ?',
      whereArgs: [transaction.id],
    );
  }

  // DELETE
  Future<int> delete(int id) async {
    final db = await database;
    final now = DateTime.now().toUtc().toIso8601String();

    return db.update(
      _tableName,
      {
        'deleted_at': now,
        'updated_at': now,
        'sync_status': 'pending',
      },
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  //Import Data
  Future<void> insertAll(List<Transaction> transactions) async {
    final db = await database;

    await db.transaction((txn) async {
      final batch = txn.batch();

      for (final transaction in transactions) {
        batch.insert(
          _tableName,
          _pendingValues(transaction),
        );
      }

      await batch.commit(noResult: true);
    });
  }

  //Reset App Data
  Future<void> clearAllTransactions() async {
    final db = await database;
    await db.delete(_tableName);
  }

  Future<bool> _hasColumn(Database db, String columnName) async {
    final columns = await db.rawQuery(
      'PRAGMA table_info($_tableName)',
    );

    return columns.any((column) => column['name'] == columnName);
  }

  Map<String, Object?> _pendingValues(Transaction transaction) {
    final now = DateTime.now().toUtc();

    final values = transaction.toMap()
      ..remove('id')
      ..['sync_id'] = transaction.syncId ?? const Uuid().v4()
      ..['updated_at'] = now.toIso8601String()
      ..['sync_status'] = 'pending'
      ..['deleted_at'] = transaction.deletedAt?.toUtc().toIso8601String();

    return values;
  }

  Future<List<Transaction>> getPendingSync() async {
    final db = await database;

    final rows = await db.query(
      _tableName,
      where: "sync_status = 'pending'",
      orderBy: 'updated_at ASC',
    );

    return rows.map(Transaction.fromMap).toList();
  }

  Future<void> markSynced({
    required String syncId,
    required String sentUpdatedAt,
  }) async {
    final db = await database;

    await db.update(
      _tableName,
      {'sync_status': 'synced'},
      where: 'sync_id = ? AND updated_at = ?',
      whereArgs: [syncId, sentUpdatedAt],
    );
  }

  Future<void> saveCloudTransaction(Transaction transaction) async {
    if (transaction.syncId == null) {
      throw ArgumentError('A cloud transaction must have a sync ID.');
    }

    final db = await database;

    final matches = await db.query(
      _tableName,
      where: 'sync_id = ?',
      whereArgs: [transaction.syncId],
      limit: 1,
    );

    final values = transaction.toMap()
      ..remove('id')
      ..['sync_status'] = 'synced'
      ..['updated_at'] = (transaction.updatedAt ?? DateTime.now().toUtc())
          .toUtc()
          .toIso8601String();

    if (matches.isEmpty) {
      values['receipt_path'] = null;

      await db.insert(_tableName, values);
      return;
    }

    // Receipt files are still local-only. Preserve this device's receipt path.
    values['receipt_path'] = matches.first['receipt_path'];

    await db.update(
      _tableName,
      values,
      where: 'id = ?',
      whereArgs: [matches.first['id']],
    );
  }
}
