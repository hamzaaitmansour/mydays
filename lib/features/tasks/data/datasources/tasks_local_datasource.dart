import '../../../../core/database/database_constants.dart';
import '../../../../core/database/database_helper.dart';
import '../models/task_model.dart';

class TasksLocalDatasource {
  final DatabaseHelper dbHelper;

  TasksLocalDatasource(this.dbHelper);

  Future<List<TaskModel>> getAllTasks() async {
    final db = await dbHelper.database;
    final List<Map<String, dynamic>> maps = await db.query(
      DBConstants.tasksTable,
      orderBy: '${DBConstants.taskCreatedAt} DESC',
    );
    return maps.map((map) => TaskModel.fromMap(map)).toList();
  }

  Future<TaskModel> createTask(TaskModel task) async {
    final db = await dbHelper.database;
    final id = await db.insert(DBConstants.tasksTable, task.toMap());
    return TaskModel(
      id: id,
      title: task.title,
      priority: task.priority,
      dueTime: task.dueTime,
      isDone: task.isDone,
      createdAt: task.createdAt,
    );
  }

  Future<void> toggleTask(int id, bool isDone) async {
    final db = await dbHelper.database;
    await db.update(
      DBConstants.tasksTable,
      {DBConstants.taskIsDone: isDone ? 1 : 0},
      where: '${DBConstants.taskId} = ?',
      whereArgs: [id],
    );
  }

  Future<void> deleteTask(int id) async {
    final db = await dbHelper.database;
    await db.delete(
      DBConstants.tasksTable,
      where: '${DBConstants.taskId} = ?',
      whereArgs: [id],
    );
  }
}
