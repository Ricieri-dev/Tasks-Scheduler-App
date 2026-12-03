import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

class TaskSchedulerDb {
  static Database? _db;
  
  static Future<Database> get database async{
    if(_db != null) return _db!;
    _db = await _openDB();
    return _db!;
  }

  static Future<Database> _openDB ()async {
      final folder = await getDatabasesPath();
      final path = join(folder, 'task_scheduler.db');

    return openDatabase(
      path,
      version: 1,
      onCreate: (db, version) async {
        await db.execute(
          """
              CREATE TABLE tasks (
              id INTEGER PRIMARY KEY AUTOINCREMENT,
              name TEXT NOT NULL,
              date TEXT NOT NULL,
              hour TEXT NOT NULL,
              description TEXT,
              status TEXT NOT NULL
              )
        """
        );
      }
    );
  }
}