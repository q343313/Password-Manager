import 'dart:io';

import 'package:path_provider/path_provider.dart';
import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

import '../../model/passwordmodels/passwordmodel.dart';

class PasswordDatabase {
  static final PasswordDatabase instance = PasswordDatabase._init();
  static Database? _database;

  PasswordDatabase._init();

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDB("passwords.db");
    return _database!;
  }

  Future<Database> _initDB(String filePath) async {
    Directory directory = await getApplicationDocumentsDirectory();
    final path = join(directory.path, filePath);
    return await openDatabase(path, version: 1, onCreate: _onCreate);
  }

  Future _onCreate(Database db, int version) async {
    await db.execute('''
    CREATE TABLE passwords (
      id INTEGER PRIMARY KEY AUTOINCREMENT,
      platform TEXT NOT NULL,
      encrypt TEXT NOT NULL,
      iv TEXT NOT NULL,
      favorite INTEGER NOT NULL DEFAULT 0,
      updated INTEGER,
      time INTEGER NOT NULL,
      encrypted INTEGER NOT NULL
    )
    ''');
  }

  Future<int> addPassword(PasswordModel model) async {
    final db = await database;
    return await db.insert("passwords", model.toMap());
  }

  Future<List<PasswordModel>> getPasswords() async {
    final db = await database;
    final result = await db.query("passwords", orderBy: "updated DESC");
    return result.map((e) => PasswordModel.fromJson(e)).toList();
  }

  Future<int> updatePassword(PasswordModel model) async {
    final db = await database;
    return await db.update(
      "passwords",
      model.toMap(),
      where: "id = ?",
      whereArgs: [model.id],
    );
  }

  Future<int> toggleFavorite(int id, int favorite) async {
    final db = await database;
    return await db.update(
      "passwords",
      {"favorite": favorite, "updated": DateTime.now().millisecondsSinceEpoch},
      where: "id = ?",
      whereArgs: [id],
    );
  }

  Future<int> deletePassword(int id) async {
    final db = await database;
    return await db.delete("passwords", where: "id = ?", whereArgs: [id]);
  }

  Future close() async {
    final db = await database;
    db.close();
  }
}
