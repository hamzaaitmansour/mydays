import '../entities/task.dart';

abstract class TasksRepository {
  Future<List<Task>> getAllTasks();
  Future<Task> createTask(Task task);
  Future<void> toggleTask(int id, bool isDone);
  Future<void> deleteTask(int id);
}
