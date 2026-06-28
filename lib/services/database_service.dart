import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart' as p;
import '../models/cat.dart';

class DatabaseService {
  static Database? _db;

  static Future<Database> get database async {
    if (_db != null) return _db!;
    _db = await _init();
    return _db!;
  }

  static Future<Database> _init() async {
    final dbPath = await getDatabasesPath();
    final path = p.join(dbPath, 'cat_collection.db');

    return openDatabase(
      path,
      version: 1,
      onCreate: (db, version) async {
        await db.execute('''
          CREATE TABLE cats (
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            name TEXT NOT NULL,
            description TEXT NOT NULL DEFAULT '',
            photoPath TEXT,
            rarity TEXT NOT NULL
          )
        ''');
      },
    );
  }

  static Future<Cat> insertCat(Cat cat) async {
    final db = await database;
    final id = await db.insert('cats', {
      'name': cat.name,
      'description': cat.description,
      'photoPath': cat.photoPath,
      'rarity': cat.rarity.name,
    });
    return Cat(
      id: id.toString(),
      name: cat.name,
      description: cat.description,
      photoPath: cat.photoPath,
      rarity: cat.rarity,
    );
  }

  static Future<List<Cat>> getAllCats() async {
    final db = await database;
    final rows = await db.query('cats', orderBy: 'id DESC');
    return rows.map((row) {
      return Cat(
        id: row['id'].toString(),
        name: row['name'] as String,
        description: (row['description'] as String?) ?? '',
        photoPath: row['photoPath'] as String?,
        rarity: Rarity.values.firstWhere((r) => r.name == row['rarity']),
      );
    }).toList();
  }

  static Future<void> deleteCat(String id) async {
    final db = await database;
    await db.delete('cats', where: 'id = ?', whereArgs: [int.parse(id)]);
  }
}
