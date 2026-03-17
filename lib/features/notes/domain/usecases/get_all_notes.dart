import '../entities/note.dart';
import '../repositories/notes_repository.dart';

class GetAllNotes {
  final NotesRepository repository;
  GetAllNotes(this.repository);

  Future<List<Note>> call() {
    return repository.getAllNotes();
  }
}
