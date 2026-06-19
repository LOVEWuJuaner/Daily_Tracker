import 'dart:io';
import 'package:sqflite/sqflite.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';
import 'package:path/path.dart';
import '../models/day_entry.dart';
import '../models/task_row.dart';

class StorageService {
  static Database? _db;
  static bool _initialized = false;

  StorageService() {
    _initIfNeeded();
  }

  void _initIfNeeded() {
    if (_initialized) return;
    _initialized = true;
    if (Platform.isWindows || Platform.isLinux || Platform.isMacOS) {
      sqfliteFfiInit();
      databaseFactory = databaseFactoryFfi;
    }
  }

  Future<Database> get db async {
    if (_db != null) return _db!;
    final dbPath = join(await getDatabasesPath(), 'daily_tracker_v2.db');
    print('数据库路径: $dbPath');
    _db = await openDatabase(
      dbPath,
      version: 4,
      onCreate: (db, version) async {
        await db.execute('''
          CREATE TABLE day_entries(
            date TEXT PRIMARY KEY,
            wake_up_time TEXT,
            sleep_time TEXT,
            reflection TEXT,
            plan TEXT,
            other_notes TEXT
          )
        ''');
        await db.execute('''
          CREATE TABLE task_rows(
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            date TEXT,
            section TEXT,
            thing TEXT,
            estimated_time TEXT,
            completed INTEGER,
            FOREIGN KEY(date) REFERENCES day_entries(date)
          )
        ''');
        await db.execute('''
          CREATE TABLE app_settings(
            key TEXT PRIMARY KEY,
            value TEXT
          )
        ''');
      },
      onUpgrade: (db, oldV, newV) async {
        if (oldV < 2) {
          await db.execute('ALTER TABLE day_entries ADD COLUMN wake_up_time TEXT;');
          await db.execute('ALTER TABLE day_entries ADD COLUMN sleep_time TEXT;');
        }
        if (oldV < 3) {
          await db.execute('ALTER TABLE day_entries ADD COLUMN reflection TEXT;');
          await db.execute('ALTER TABLE day_entries ADD COLUMN plan TEXT;');
          await db.execute('ALTER TABLE day_entries ADD COLUMN other_notes TEXT;');
        }
        if (oldV < 4) {
          await db.execute('''
            CREATE TABLE IF NOT EXISTS app_settings(
              key TEXT PRIMARY KEY,
              value TEXT
            )
          ''');
        }
      },
    );
    return _db!;
  }

  // ──────────── 主题设置 ────────────

  Future<String?> getSetting(String key) async {
    final database = await db;
    final maps = await database.query(
      'app_settings',
      where: 'key = ?',
      whereArgs: [key],
    );
    if (maps.isEmpty) return null;
    return maps.first['value'] as String?;
  }

  Future<void> setSetting(String key, String value) async {
    final database = await db;
    await database.insert(
      'app_settings',
      {'key': key, 'value': value},
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  Future<String?> getThemeKey() => getSetting('theme_key');
  Future<void> saveThemeKey(String key) => setSetting('theme_key', key);

  Future<List<DayEntry>> getAllDays() async {
    final database = await db;
    final maps = await database.query('day_entries', orderBy: 'date DESC');
    return Future.wait(maps.map((m) => _loadTasksForDay(DayEntry.fromMap(m))));
  }

  Future<DayEntry?> getDay(String date) async {
    final database = await db;
    final maps = await database.query('day_entries', where: 'date = ?', whereArgs: [date]);
    if (maps.isEmpty) return null;
    return _loadTasksForDay(DayEntry.fromMap(maps.first));
  }

  Future<DayEntry> _loadTasksForDay(DayEntry entry) async {
    final database = await db;
    final sections = ['morning', 'afternoon', 'evening', 'other'];
    for (final section in sections) {
      final rows = await database.query(
        'task_rows',
        where: 'date = ? AND section = ?',
        whereArgs: [entry.date, section],
      );
      entry.tasks[section] = rows.map((r) => TaskRow.fromMap(r)).toList();
      if (entry.tasks[section]!.isEmpty) {
        entry.tasks[section] = [TaskRow()];
      }
    }
    return entry;
  }

  Future<void> saveDay(DayEntry entry) async {
    final database = await db;
    await database.transaction((txn) async {
      await txn.insert(
        'day_entries',
        entry.toMap(),
        conflictAlgorithm: ConflictAlgorithm.replace,
      );
      await txn.delete('task_rows', where: 'date = ?', whereArgs: [entry.date]);
      for (final section in entry.tasks.keys) {
        for (final row in entry.tasks[section]!) {
          await txn.insert('task_rows', {
            ...row.toMap(),
            'date': entry.date,
            'section': section,
          });
        }
      }
    });
  }

  Future<void> deleteDay(String date) async {
    final database = await db;
    await database.transaction((txn) async {
      await txn.delete('task_rows', where: 'date = ?', whereArgs: [date]);
      await txn.delete('day_entries', where: 'date = ?', whereArgs: [date]);
    });
  }
}
