class DBConstants {
  static const String dbName = 'mydays.db';
  static const int dbVersion = 1;

  // Notes
  static const String notesTable = 'notes';
  static const String noteId = 'id';
  static const String noteTitle = 'title';
  static const String noteBody = 'body';
  static const String noteColorLabel = 'color_label';
  static const String noteCreatedAt = 'created_at';
  static const String noteUpdatedAt = 'updated_at';

  // Tasks
  static const String tasksTable = 'tasks';
  static const String taskId = 'id';
  static const String taskTitle = 'title';
  static const String taskPriority = 'priority';
  static const String taskDueTime = 'due_time';
  static const String taskIsDone = 'is_done';
  static const String taskCreatedAt = 'created_at';

  // Audio memos
  static const String audioTable = 'audio_memos';
  static const String audioId = 'id';
  static const String audioDescription = 'description';
  static const String audioFilePath = 'file_path';
  static const String audioPhotoPath = 'photo_path';
  static const String audioDuration = 'duration_seconds';
  static const String audioCreatedAt = 'created_at';

  // Links
  static const String linksTable = 'links';
  static const String linkId = 'id';
  static const String linkUrl = 'url';
  static const String linkPlatform = 'platform';
  static const String linkGroupId = 'group_id';
  static const String linkTitle = 'title';
  static const String linkDescription = 'description';
  static const String linkFaviconUrl = 'favicon_url';
  static const String linkCreatedAt = 'created_at';

  // Groups
  static const String groupsTable = 'link_groups';
  static const String groupId = 'id';
  static const String groupPlatform = 'platform';
  static const String groupName = 'name';
  static const String groupCreatedAt = 'created_at';
}
