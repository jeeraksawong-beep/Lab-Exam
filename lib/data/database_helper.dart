import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

class DatabaseHelper {
  static final DatabaseHelper instance = DatabaseHelper._init();
  static Database? _database;

  DatabaseHelper._init();

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDB('notes.db');
    return _database!;
  }

  Future<Database> _initDB(String filePath) async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, filePath);

    return await openDatabase(
      path,
      version: 1,
      onCreate: _createDB,
    );
  }

  Future _createDB(Database db, int version) async {
    await db.execute('''
      CREATE TABLE notes (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        title TEXT NOT NULL,
        content TEXT NOT NULL,
        aiSummary TEXT,
        createdAt TEXT NOT NULL
      )
    ''');
  }

  // ฟังก์ชันบันทึกโน้ต
  Future<int> createNote(Map<String, dynamic> row) async {
    final db = await instance.database;
    return await db.insert('notes', row);
  }

  // ฟังก์ชันดึงโน้ตทั้งหมดมาแสดง (Offline-first)
  Future<List<Map<String, dynamic>>> fetchAllNotes() async {
    final db = await instance.database;
    return await db.query('notes', orderBy: 'createdAt DESC');
  }
}