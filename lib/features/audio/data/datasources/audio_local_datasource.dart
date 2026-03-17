import '../../../../core/database/database_constants.dart';
import '../../../../core/database/database_helper.dart';
import '../models/audio_memo_model.dart';

class AudioLocalDatasource {
  final DatabaseHelper dbHelper;

  AudioLocalDatasource(this.dbHelper);

  Future<List<AudioMemoModel>> getAllMemos() async {
    final db = await dbHelper.database;
    final List<Map<String, dynamic>> maps = await db.query(
      DBConstants.audioTable,
      orderBy: '${DBConstants.audioCreatedAt} DESC',
    );
    return maps.map((map) => AudioMemoModel.fromMap(map)).toList();
  }

  Future<AudioMemoModel> saveMemo(AudioMemoModel memo) async {
    final db = await dbHelper.database;
    final id = await db.insert(DBConstants.audioTable, memo.toMap());
    return AudioMemoModel(
      id: id,
      description: memo.description,
      filePath: memo.filePath,
      photoPath: memo.photoPath,
      durationSeconds: memo.durationSeconds,
      createdAt: memo.createdAt,
    );
  }

  Future<void> deleteMemo(int id) async {
    final db = await dbHelper.database;
    await db.delete(
      DBConstants.audioTable,
      where: '${DBConstants.audioId} = ?',
      whereArgs: [id],
    );
  }
}
