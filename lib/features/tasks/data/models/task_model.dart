import '../../domain/entities/task.dart';
import '../../../../core/database/database_constants.dart';

class TaskModel extends Task {
  TaskModel({
    super.id,
    required super.title,
    required super.priority,
    super.dueTime,
    required super.isDone,
    required super.createdAt,
  });

  factory TaskModel.fromEntity(Task task) {
    return TaskModel(
      id: task.id,
      title: task.title,
      priority: task.priority,
      dueTime: task.dueTime,
      isDone: task.isDone,
      createdAt: task.createdAt,
    );
  }

  factory TaskModel.fromMap(Map<String, dynamic> map) {
    return TaskModel(
      id: map[DBConstants.taskId] as int?,
      title: map[DBConstants.taskTitle] as String,
      priority: map[DBConstants.taskPriority] as String,
      dueTime: map[DBConstants.taskDueTime] as String?,
      isDone: (map[DBConstants.taskIsDone] as int) == 1,
      createdAt: DateTime.parse(map[DBConstants.taskCreatedAt] as String),
    );
  }

  Map<String, dynamic> toMap() {
    final map = <String, dynamic>{
      DBConstants.taskTitle: title,
      DBConstants.taskPriority: priority,
      DBConstants.taskDueTime: dueTime,
      DBConstants.taskIsDone: isDone ? 1 : 0,
      DBConstants.taskCreatedAt: createdAt.toIso8601String(),
    };
    if (id != null) {
      map[DBConstants.taskId] = id;
    }
    return map;
  }
}
