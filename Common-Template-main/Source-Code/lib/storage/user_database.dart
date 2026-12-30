import 'package:path/path.dart' as p;
import 'package:sqflite/sqflite.dart';

import '../models/user_model.dart';

class UserDatabase {
  static const String _dbName = 'scheduva_users.db';
  static const String _tableName = 'users';

  static Database? _database;

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDatabase();
    return _database!;
  }

  Future<Database> _initDatabase() async {
    final dbPath = await getDatabasesPath();
    final fullPath = p.join(dbPath, _dbName);

    return openDatabase(
      fullPath,
      version: 1,
      onCreate: (db, version) async {
        await db.execute('''
          CREATE TABLE $_tableName (
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            name TEXT NOT NULL,
            username TEXT NOT NULL UNIQUE COLLATE NOCASE,
            email TEXT NOT NULL UNIQUE COLLATE NOCASE,
            phone TEXT NOT NULL,
            password_hash TEXT NOT NULL,
            created_at TEXT NOT NULL
          )
        ''');
      },
    );
  }

  Future<int> insertUser(UserModel user) async {
    final db = await database;
    return db.insert(_tableName, {
      'name': user.name,
      'username': user.username,
      'email': user.email,
      'phone': user.phone,
      'password_hash': user.password,
      'created_at': DateTime.now().toIso8601String(),
    });
  }

  Future<UserModel?> findByUsername(String username) async {
    final db = await database;
    final rows = await db.query(
      _tableName,
      where: 'LOWER(username) = ?',
      whereArgs: [username.trim().toLowerCase()],
      limit: 1,
    );
    if (rows.isEmpty) return null;
    return _fromRow(rows.first);
  }

  Future<UserModel?> findByEmail(String email) async {
    final db = await database;
    final rows = await db.query(
      _tableName,
      where: 'LOWER(email) = ?',
      whereArgs: [email.trim().toLowerCase()],
      limit: 1,
    );
    if (rows.isEmpty) return null;
    return _fromRow(rows.first);
  }

  Future<List<UserModel>> getAllUsers() async {
    final db = await database;
    final rows = await db.query(_tableName, orderBy: 'id DESC');
    return rows.map(_fromRow).toList();
  }

  Future<int> deleteByUsername(String username) async {
    final db = await database;
    return db.delete(
      _tableName,
      where: 'LOWER(username) = ?',
      whereArgs: [username.trim().toLowerCase()],
    );
  }

  UserModel _fromRow(Map<String, Object?> row) {
    return UserModel(
      name: row['name'] as String,
      username: row['username'] as String,
      email: row['email'] as String,
      phone: row['phone'] as String,
      password: row['password_hash'] as String,
    );
  }
}
