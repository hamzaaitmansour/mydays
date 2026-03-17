import 'package:flutter/foundation.dart';
import '../../domain/entities/task.dart';
import '../../domain/usecases/get_all_tasks.dart';
import '../../domain/usecases/create_task.dart';
import '../../domain/usecases/toggle_task.dart';
import '../../domain/usecases/delete_task.dart';

enum TasksState { idle, loading, loaded, error }

class TasksViewModel extends ChangeNotifier {
  TasksState state = TasksState.idle;
  List<Task> pendingTasks = [];
  List<Task> doneTasks = [];
  String? errorMessage;

  final GetAllTasks getAllTasksUseCase;
  final CreateTask createTaskUseCase;
  final ToggleTask toggleTaskUseCase;
  final DeleteTask deleteTaskUseCase;

  TasksViewModel({
    required this.getAllTasksUseCase,
    required this.createTaskUseCase,
    required this.toggleTaskUseCase,
    required this.deleteTaskUseCase,
  });

  Future<void> loadTasks() async {
    state = TasksState.loading;
    notifyListeners();
    try {
      final allTasks = await getAllTasksUseCase();
      pendingTasks = allTasks.where((t) => !t.isDone).toList();
      doneTasks = allTasks.where((t) => t.isDone).toList();
      state = TasksState.loaded;
    } catch (e) {
      errorMessage = e.toString();
      state = TasksState.error;
    }
    notifyListeners();
  }

  Future<void> createTask(String title, String priority, String? dueTime) async {
    try {
      final task = Task(
        title: title,
        priority: priority,
        dueTime: dueTime,
        isDone: false,
        createdAt: DateTime.now(),
      );
      await createTaskUseCase(task);
      await loadTasks();
    } catch (e) {
      errorMessage = e.toString();
      state = TasksState.error;
      notifyListeners();
    }
  }

  Future<void> toggleTask(int id, bool isDone) async {
    try {
      await toggleTaskUseCase(id, isDone);
      await loadTasks();
    } catch (e) {
      errorMessage = e.toString();
      state = TasksState.error;
      notifyListeners();
    }
  }

  Future<void> deleteTask(int id) async {
    try {
      await deleteTaskUseCase(id);
      await loadTasks();
    } catch (e) {
      errorMessage = e.toString();
      state = TasksState.error;
      notifyListeners();
    }
  }
}
