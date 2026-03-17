import '../repositories/tasks_repository.dart';

class ToggleTask {
  final TasksRepository repository;
  ToggleTask(this.repository);

  Future<void> call(int id, bool isDone) {
    return repository.toggleTask(id, isDone);
  }
}
