import 'dart:developer';
import 'mood_model.dart';
import 'package:path_provider/path_provider.dart';
import 'package:sqflite/sqflite.dart';

/* create one database services */
class DatabaseService {
  static final DatabaseService _databaseService = DatabaseService._internal();
  factory DatabaseService() => _databaseService;
  DatabaseService._internal();
  static Database? _database;

  //Get an instance of database
  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await initDatabase();
    return _database!;
  }

  //initialize database
  Future<Database> initDatabase() async {
    final getDirectory =
        await getApplicationDocumentsDirectory(); //get locations of document directory
    String path = '${getDirectory.path}/mooods.db'; //open path and create
    log(path);
    return await openDatabase(path, onCreate: _onCreate, version: 1);
  }

  void _onCreate(Database db, int version) async {
    await db.execute(
      'CREATE TABLE Moods('
      'id INTEGER PRIMARY KEY AUTOINCREMENT,'
      'scale INTEGER, '
      'description TEXT, '
      'createdOn DATETIME DEFAULT CURRENT_TIMESTAMP)',
    );
  }

  Future<List<MoodModel>> getMood() async {
    final db = await _databaseService.database;
    var data = await db.query('Moods');
    List<MoodModel> moods = List.generate(
      data.length,
      (index) => MoodModel.fromJson(data[index]),
    );
    print(moods.length);
    return moods;
  }

  Future<void> insertMood(MoodModel mood) async {
    final db = await _databaseService.database;
    var data = await db.rawInsert(
      ''
      'INSERT INTO Moods(scale, description) VALUES (?, ?)',
      [mood.scale, mood.description],
    );

    log('inserted $data');
  }

  Future<void> editMood(MoodModel mood) async {
    final db = await _databaseService.database;
    var data = await db.update(
      'Moods',
      mood.toMap(),
      where: 'id=?',
      whereArgs: [mood.id],
    );
    log('updated $data');
  }

  Future<void> deleteMood(MoodModel mood) async{
    final db = await _databaseService.database;
    var data = await db.delete(
      'Moods',
      where: 'id=?',
      whereArgs: [id]
    );
    log('updated $data');
  }
}
