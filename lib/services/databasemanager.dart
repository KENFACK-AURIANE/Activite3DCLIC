import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';
import 'package:firstapp/models/Redacteur.dart';

class Databasemanager {
  static final Databasemanager _instance = Databasemanager._internal();

  factory Databasemanager() => _instance;

  Databasemanager._internal();

  Database? _database;

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initialisation();
    return _database!;
  }

  Future<Database> _initialisation() async {
    String path = join(await getDatabasesPath(), 'redacteurs.db');
    return await openDatabase(
      path,
      version: 1,
      onCreate: (db, version) {
        db.execute(
          'CREATE TABLE redacteurs(id INTEGER PRIMARY KEY AUTOINCREMENT, nom TEXT, prenom TEXT,email TEXT)',
        );
      },
    );
  }

  Future<void> insertRedacteur(Redacteur redacteur) async {
    final db = await database;
    await db.rawInsert('INSERT INTO redacteurs (nom, prenom, email) VALUES (?, ?, ?)', [
      redacteur.nom,
      redacteur.prenom,
      redacteur.email,
    ]);
  }
  Future<void> updateRedacteur(Redacteur redacteur) async {
    final db = await database;
    await db.rawUpdate('''
        UPDATE redacteurs 
        SET nom = ?, prenom = ?, email = ?
        WHERE id = ?

      ''',
      [redacteur.nom, redacteur.prenom, redacteur.email, redacteur.id],
    );
  }

  Future<void> deleteRedacteur(Redacteur redacteur) async {
    final db = await database;
    await db.rawDelete('''
        DELETE FROM redacteurs 
        WHERE id = ?
        
      ''',
      [redacteur.id],
    );
  }

  Future<List<Redacteur>> getAllRedacteurs() async {
    final db = await database;
    final List<Map<String, dynamic>> maps = await db.query('redacteurs');
    return List.generate(maps.length, (i) => Redacteur.fromMap(maps[i]));
  }

}
