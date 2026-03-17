import '../repositories/tasks_repository.dart';

class DeleteTask {
  final TasksRepository repository;
  DeleteTask(this.repository);

  Future<void> call(int id) {
    return repository.deleteTask(id);
  }
}
