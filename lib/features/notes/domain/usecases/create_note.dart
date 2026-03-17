import '../entities/note.dart';
import '../repositories/notes_repository.dart';

class CreateNote {
  final NotesRepository repository;
  CreateNote(this.repository);

  Future<Note> call(Note note) {
    return repository.createNote(note);
  }
}
