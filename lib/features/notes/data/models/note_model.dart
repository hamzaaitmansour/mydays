import '../../domain/entities/note.dart';
import '../../../../core/database/database_constants.dart';

class NoteModel extends Note {
  NoteModel({
    super.id,
    required super.title,
    super.body,
    super.colorLabel,
    required super.createdAt,
    required super.updatedAt,
  });

  factory NoteModel.fromEntity(Note note) {
    return NoteModel(
      id: note.id,
      title: note.title,
      body: note.body,
      colorLabel: note.colorLabel,
      createdAt: note.createdAt,
      updatedAt: note.updatedAt,
    );
  }

  factory NoteModel.fromMap(Map<String, dynamic> map) {
    return NoteModel(
      id: map[DBConstants.noteId] as int?,
      title: map[DBConstants.noteTitle] as String,
      body: map[DBConstants.noteBody] as String?,
      colorLabel: map[DBConstants.noteColorLabel] as String?,
      createdAt: DateTime.parse(map[DBConstants.noteCreatedAt] as String),
      updatedAt: DateTime.parse(map[DBConstants.noteUpdatedAt] as String),
    );
  }

  Map<String, dynamic> toMap() {
    final map = <String, dynamic>{
      DBConstants.noteTitle: title,
      DBConstants.noteBody: body,
      DBConstants.noteColorLabel: colorLabel,
      DBConstants.noteCreatedAt: createdAt.toIso8601String(),
      DBConstants.noteUpdatedAt: updatedAt.toIso8601String(),
    };
    if (id != null) {
      map[DBConstants.noteId] = id;
    }
    return map;
  }
}
