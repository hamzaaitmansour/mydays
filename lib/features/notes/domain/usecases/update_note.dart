import '../entities/note.dart';
import '../repositories/notes_repository.dart';

class UpdateNote {
  final NotesRepository repository;
  UpdateNote(this.repository);

  Future<Note> call(Note note) {
    return repository.updateNote(note);
  }
}
