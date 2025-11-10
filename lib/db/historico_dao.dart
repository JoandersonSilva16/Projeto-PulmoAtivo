import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

class HistoricoDao {
  static final HistoricoDao instance = HistoricoDao._init();
  static Database? _db;

  HistoricoDao._init();

  Future<Database> get database async {
    if (_db != null) return _db!;
    _db = await _initDB('historico_crm.db');
    return _db!;
  }

  Future<Database> _initDB(String filePath) async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, filePath);

    return await openDatabase(
      path,
      version: 1,
      onCreate: (db, version) async {
        await db.execute('''
          CREATE TABLE historico(
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            termo TEXT
          )
        ''');
      },
    );
  }

  Future<void> salvarTermo(String termo) async {
    final db = await database;
    await db.insert('historico', {'termo': termo});
  }

  Future<List<String>> listarHistorico() async {
    final db = await database;
    final result = await db.query('historico', orderBy: 'id DESC', limit: 5);
    return result.map((e) => e['termo'] as String).toList();
  }
}
