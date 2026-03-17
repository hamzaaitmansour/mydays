import '../../../../core/database/database_constants.dart';
import '../../../../core/database/database_helper.dart';
import '../models/note_model.dart';

class NotesLocalDatasource {
  final DatabaseHelper dbHelper;

  NotesLocalDatasource(this.dbHelper);

  Future<List<NoteModel>> getAllNotes() async {
    final db = await dbHelper.database;
    final List<Map<String, dynamic>> maps = await db.query(
      DBConstants.notesTable,
      orderBy: '${DBConstants.noteUpdatedAt} DESC',
    );
    return maps.map((map) => NoteModel.fromMap(map)).toList();
  }

  Future<NoteModel> createNote(NoteModel note) async {
    final db = await dbHelper.database;
    final id = await db.insert(DBConstants.notesTable, note.toMap());
    return NoteModel(
      id: id,
      title: note.title,
      body: note.body,
      colorLabel: note.colorLabel,
      createdAt: note.createdAt,
      updatedAt: note.updatedAt,
    );
  }

  Future<NoteModel> updateNote(NoteModel note) async {
    final db = await dbHelper.database;
    await db.update(
      DBConstants.notesTable,
      note.toMap(),
      where: '${DBConstants.noteId} = ?',
      whereArgs: [note.id],
    );
    return note;
  }

  Future<void> deleteNote(int id) async {
    final db = await dbHelper.database;
    await db.delete(
      DBConstants.notesTable,
      where: '${DBConstants.noteId} = ?',
      whereArgs: [id],
    );
  }
}
