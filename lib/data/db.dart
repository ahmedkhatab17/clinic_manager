import 'dart:io';
import 'package:path/path.dart' as p;
import 'package:intl/intl.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';

class AppDatabase {
  AppDatabase._();
  static final AppDatabase instance = AppDatabase._();

  Database? _db;
  late String _basePath;
  late String xraysDir;

  Database get db {
    final d = _db;
    if (d == null) {
      throw StateError('Database has not been initialized');
    }
    return d;
  }

  Future<void> init(String basePath) async {
    _basePath = basePath;
    xraysDir = p.join(_basePath, 'xrays');
    if (!await Directory(xraysDir).exists()) {
      await Directory(xraysDir).create(recursive: true);
    }
    final dbPath = p.join(_basePath, 'clinic_manager.db');
    _db = await databaseFactory.openDatabase(
      dbPath,
      options: OpenDatabaseOptions(
        version: 1,
        onCreate: (db, version) async {
          await db.execute('''
            CREATE TABLE patients (
              id INTEGER PRIMARY KEY AUTOINCREMENT,
              name TEXT NOT NULL,
              age INTEGER,
              gender TEXT,
              phone TEXT,
              diagnosis TEXT,
              createdAt TEXT
            );
          ''');
          await db.execute('''
            CREATE TABLE xrays (
              id INTEGER PRIMARY KEY AUTOINCREMENT,
              patient_id INTEGER NOT NULL,
              file_path TEXT NOT NULL,
              taken_at TEXT,
              FOREIGN KEY(patient_id) REFERENCES patients(id) ON DELETE CASCADE
            );
          ''');
        },
      ),
    );
    // Enable foreign keys
    await _db!.execute('PRAGMA foreign_keys = ON;');
  }

  // Utility to generate unique filenames with timestamp
  String uniqueFileName(String originalPath) {
    final ts = DateFormat('yyyyMMdd_HHmmss').format(DateTime.now());
    final ext = p.extension(originalPath);
    return 'xray_${ts}_${DateTime.now().microsecondsSinceEpoch}$ext';
  }
}
