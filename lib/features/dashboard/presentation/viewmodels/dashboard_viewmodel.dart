import 'package:flutter/foundation.dart';
import '../../../notes/domain/usecases/get_all_notes.dart';
import '../../../notes/domain/entities/note.dart';
import '../../../tasks/domain/usecases/get_all_tasks.dart';
import '../../../tasks/domain/entities/task.dart';

class DashboardViewModel extends ChangeNotifier {
  bool isLoading = false;
  int notesCount = 0;
  int pendingTasksCount = 0;
  
  List<Note> recentNotes = [];
  List<Task> recentTasks = [];

  final GetAllNotes getAllNotesUseCase;
  final GetAllTasks getAllTasksUseCase;

  DashboardViewModel({
    required this.getAllNotesUseCase,
    required this.getAllTasksUseCase,
  });

  Future<void> loadDashboardData() async {
    isLoading = true;
    notifyListeners();
    try {
      final notes = await getAllNotesUseCase();
      final tasks = await getAllTasksUseCase();
      
      notesCount = notes.length;
      pendingTasksCount = tasks.where((t) => !t.isDone).length;

      recentNotes = notes.take(3).toList();
      recentTasks = tasks.where((t) => !t.isDone).take(3).toList();
      
    } catch (_) {
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }
}
