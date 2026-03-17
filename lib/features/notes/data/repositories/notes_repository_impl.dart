import '../../domain/entities/note.dart';
import '../../domain/repositories/notes_repository.dart';
import '../datasources/notes_local_datasource.dart';
import '../models/note_model.dart';

class NotesRepositoryImpl implements NotesRepository {
  final NotesLocalDatasource localDatasource;

  NotesRepositoryImpl(this.localDatasource);

  @override
  Future<List<Note>> getAllNotes() async {
    return await localDatasource.getAllNotes();
  }

  @override
  Future<Note> createNote(Note note) async {
    final noteModel = NoteModel.fromEntity(note);
    final created = await localDatasource.createNote(noteModel);
    return created;
  }

  @override
  Future<Note> updateNote(Note note) async {
    final noteModel = NoteModel.fromEntity(note);
    final updated = await localDatasource.updateNote(noteModel);
    return updated;
  }

  @override
  Future<void> deleteNote(int id) async {
    await localDatasource.deleteNote(id);
  }
}
