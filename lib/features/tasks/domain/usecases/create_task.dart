import '../entities/task.dart';
import '../repositories/tasks_repository.dart';

class CreateTask {
  final TasksRepository repository;
  CreateTask(this.repository);

  Future<Task> call(Task task) {
    return repository.createTask(task);
  }
}
