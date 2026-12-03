import 'package:task_schedule/database/task_scheduler_db.dart';
import 'package:task_schedule/model/task_model.dart';

class TasksRepository {

  static const String _table = 'tasks';

  Future<int> insert(Task task) async {
    final db = await TaskSchedulerDb.database;
    return db.insert(_table, task.toMap());
  }

  Future<List<Task>> listAll() async {
    final db = await TaskSchedulerDb.database;
    final rows = await db.query(_table,orderBy: 'date');
    return rows.map((row) => Task.fromMap(row)).toList();
  }

  Future<Task?> findById(int id) async {
    final db = await TaskSchedulerDb.database;
    final rows = await db.query(_table,
                                 where: 'id = ?', 
                                 whereArgs: [id]);
    if(rows.isEmpty) return null;
    return Task.fromMap(rows.first);
  }

  Future<int> update(Task task) async{
    final db = await TaskSchedulerDb.database;
    return db.update(_table, 
                      task.toMap(),
                      where: 'id = ?',
                      whereArgs: [task.id]
    );
  }

  Future<int> delete(int id)async {
    final db = await TaskSchedulerDb.database;
    return db.delete(_table,
                      where: 'id = ?',
                      whereArgs: [id]                  
    );
  }

}