import 'dart:async';
import 'package:path/path.dart';
import 'package:path_provider/path_provider.dart';
import 'package:sqflite/sqflite.dart';
import 'ingredient_model.dart';

class IngredientDatabase {
  static final IngredientDatabase _instance = IngredientDatabase._internal();
  factory IngredientDatabase() => _instance;
  IngredientDatabase._internal();

  static Database? _database;

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDatabase();
    return _database!;
  }

  Future<Database> _initDatabase() async {
    final documentsDirectory = await getApplicationDocumentsDirectory();
    final path = join(documentsDirectory.path, 'resepkita.db');

    return openDatabase(path, version: 1, onCreate: _onCreate);
  }

  Future<void> _onCreate(Database db, int version) async {
    await db.execute(
      '''
      CREATE TABLE ingredients(
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        name TEXT NOT NULL
      )
    '''
          .trim(),
    );
  }

  Future<int> insertIngredient(Ingredient ingredient) async {
    final db = await database;
    return await db.insert(
      'ingredients',
      ingredient.toMap(),
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  Future<List<Ingredient>> getIngredients() async {
    final db = await database;
    final maps = await db.query('ingredients', orderBy: 'id DESC');
    return maps.map((map) => Ingredient.fromMap(map)).toList();
  }

  Future<int> deleteIngredient(int id) async {
    final db = await database;
    return await db.delete('ingredients', where: 'id = ?', whereArgs: [id]);
  }

  Future<int> clearAllIngredients() async {
    final db = await database;
    return await db.delete('ingredients');
  }
}
