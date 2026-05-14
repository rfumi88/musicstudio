import 'dart:io';

import 'package:path/path.dart' as p;
import 'package:sqlite3/sqlite3.dart';

class MusicStudioDatabase {
  final Database sqlite;

  MusicStudioDatabase(String filePath)
      : sqlite = sqlite3.open(filePath) {
    _createTables();
  }

  factory MusicStudioDatabase.inApp() {
    final filePath = p.join(
      Directory.current.path,
      'music_studio.db',
    );

    return MusicStudioDatabase(filePath);
  }

  void _createTables() {
    sqlite.execute('''
      CREATE TABLE IF NOT EXISTS clients (
        id TEXT PRIMARY KEY,
        firstName TEXT NOT NULL,
        lastName TEXT NOT NULL,
        middleName TEXT,
        phone TEXT NOT NULL,
        email TEXT NOT NULL,
        nickname TEXT NOT NULL,
        cardNumber TEXT NOT NULL
      );
    ''');

    sqlite.execute('''
      CREATE TABLE IF NOT EXISTS recording_types (
        id TEXT PRIMARY KEY,
        name TEXT NOT NULL
      );
    ''');

    sqlite.execute('''
      CREATE TABLE IF NOT EXISTS rooms (
        id TEXT PRIMARY KEY,
        name TEXT NOT NULL
      );
    ''');

    sqlite.execute('''
      CREATE TABLE IF NOT EXISTS styles (
        id TEXT PRIMARY KEY,
        name TEXT NOT NULL
      );
    ''');

    sqlite.execute('''
      CREATE TABLE IF NOT EXISTS sessions (
        id TEXT PRIMARY KEY,
        clientId TEXT NOT NULL,
        sessionDate TEXT NOT NULL,
        startTime TEXT NOT NULL,
        endTime TEXT NOT NULL,
        recordingTypeId TEXT NOT NULL,
        roomId TEXT NOT NULL,
        hasDiscountCard INTEGER NOT NULL,
        price REAL NOT NULL,

        FOREIGN KEY (clientId)
          REFERENCES clients(id)
          ON DELETE CASCADE,

        FOREIGN KEY (recordingTypeId)
          REFERENCES recording_types(id)
          ON DELETE CASCADE,

        FOREIGN KEY (roomId)
          REFERENCES rooms(id)
          ON DELETE CASCADE
      );
    ''');
  }

  void close() {
    sqlite.dispose();
  }
}