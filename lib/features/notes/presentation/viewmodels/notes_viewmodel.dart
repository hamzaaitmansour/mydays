import 'package:flutter/foundation.dart';
import '../../domain/entities/note.dart';
import '../../domain/usecases/get_all_notes.dart';
import '../../domain/usecases/create_note.dart';
import '../../domain/usecases/update_note.dart';
import '../../domain/usecases/delete_note.dart';

enum NotesState { idle, loading, loaded, error }

class NotesViewModel extends ChangeNotifier {
  NotesState state = NotesState.idle;
  List<Note> notes = [];
  String? errorMessage;
  String _searchQuery = '';

  final GetAllNotes getAllNotes;
  final CreateNote createNoteUseCase;
  final UpdateNote updateNoteUseCase;
  final DeleteNote deleteNoteUseCase;

  NotesViewModel({
    required this.getAllNotes,
    required this.createNoteUseCase,
    required this.updateNoteUseCase,
    required this.deleteNoteUseCase,
  });

  List<Note> get filteredNotes {
    if (_searchQuery.isEmpty) return notes;
    return notes.where((n) {
      final titleMatch = n.title.toLowerCase().contains(_searchQuery.toLowerCase());
      final bodyMatch = (n.body ?? '').toLowerCase().contains(_searchQuery.toLowerCase());
      return titleMatch || bodyMatch;
    }).toList();
  }

  void setSearchQuery(String query) {
    _searchQuery = query;
    notifyListeners();
  }

  Future<void> loadNotes() async {
    state = NotesState.loading;
    notifyListeners();
    try {
      notes = await getAllNotes();
      state = NotesState.loaded;
    } catch (e) {
      errorMessage = e.toString();
      state = NotesState.error;
    }
    notifyListeners();
  }

  Future<void> createNote(String title, String body, String? colorLabel) async {
    try {
      final note = Note(
        title: title,
        body: body,
        colorLabel: colorLabel,
        createdAt: DateTime.now(),
        updatedAt: DateTime.now(),
      );
      await createNoteUseCase(note);
      await loadNotes();
    } catch (e) {
      errorMessage = e.toString();
      state = NotesState.error;
      notifyListeners();
    }
  }

  Future<void> updateNote(Note note) async {
    try {
      final updatedNote = note.copyWith(updatedAt: DateTime.now());
      await updateNoteUseCase(updatedNote);
      final index = notes.indexWhere((n) => n.id == updatedNote.id);
      if (index != -1) {
        notes[index] = updatedNote;
        notifyListeners();
      }
    } catch (e) {
      errorMessage = e.toString();
      state = NotesState.error;
      notifyListeners();
    }
  }

  Future<void> deleteNote(int id) async {
    try {
      await deleteNoteUseCase(id);
      notes.removeWhere((n) => n.id == id);
      notifyListeners();
    } catch (e) {
      errorMessage = e.toString();
      state = NotesState.error;
      notifyListeners();
    }
  }
}
