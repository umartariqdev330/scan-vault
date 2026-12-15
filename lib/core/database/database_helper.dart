import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

import '../../shared/models/scan_record.dart';

/// Uses sqflite for local persistence. Chosen over Drift (requires build_runner
/// codegen overhead) and Isar (uncertain long-term maintenance) because the
/// schema is simple and sqflite is the most battle-tested SQLite wrapper for
/// Flutter. For projects with complex multi-table schemas or reactive queries,
/// consider migrating to Drift.
class DatabaseHelper {
  static const _dbName = 'qr_history.db';
  static const _dbVersion = 1;
  static const _table = 'scan_records';

  Database? _database;

  Future<Database> get database async {
    _database ??= await _initDatabase();
    return _database!;
  }

  Future<Database> _initDatabase() async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, _dbName);
    return openDatabase(path, version: _dbVersion, onCreate: _onCreate);
  }

  Future<void> _onCreate(Database db, int version) async {
    await db.execute('''
      CREATE TABLE $_table (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        content TEXT NOT NULL,
        type TEXT NOT NULL,
        created_at TEXT NOT NULL
      )
    ''');
    await db.execute(
      'CREATE INDEX idx_created_at ON $_table (created_at DESC)',
    );
  }

  Future<int> insert(ScanRecord record) async {
    final db = await database;
    return db.insert(_table, record.toMap());
  }

  Future<List<ScanRecord>> getAll() async {
    final db = await database;
    final maps = await db.query(_table, orderBy: 'created_at DESC');
    return maps.map(ScanRecord.fromMap).toList();
  }

  Future<List<ScanRecord>> search(String query) async {
    final db = await database;
    final maps = await db.query(
      _table,
      where: 'content LIKE ?',
      whereArgs: ['%$query%'],
      orderBy: 'created_at DESC',
    );
    return maps.map(ScanRecord.fromMap).toList();
  }

  Future<int> delete(int id) async {
    final db = await database;
    return db.delete(_table, where: 'id = ?', whereArgs: [id]);
  }

  Future<int> deleteAll() async {
    final db = await database;
    return db.delete(_table);
  }

  Future<void> close() async {
    final db = _database;
    if (db != null) {
      await db.close();
      _database = null;
    }
  }
}
