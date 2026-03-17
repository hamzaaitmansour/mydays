import '../../domain/entities/task.dart';
import '../../domain/repositories/tasks_repository.dart';
import '../datasources/tasks_local_datasource.dart';
import '../models/task_model.dart';

class TasksRepositoryImpl implements TasksRepository {
  final TasksLocalDatasource localDatasource;

  TasksRepositoryImpl(this.localDatasource);

  @override
  Future<List<Task>> getAllTasks() async {
    return await localDatasource.getAllTasks();
  }

  @override
  Future<Task> createTask(Task task) async {
    final taskModel = TaskModel.fromEntity(task);
    final created = await localDatasource.createTask(taskModel);
    return created;
  }

  @override
  Future<void> toggleTask(int id, bool isDone) async {
    await localDatasource.toggleTask(id, isDone);
  }

  @override
  Future<void> deleteTask(int id) async {
    await localDatasource.deleteTask(id);
  }
}
