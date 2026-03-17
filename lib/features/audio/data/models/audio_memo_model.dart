import '../../domain/entities/audio_memo.dart';
import '../../../../core/database/database_constants.dart';

class AudioMemoModel extends AudioMemo {
  AudioMemoModel({
    super.id,
    required super.description,
    required super.filePath,
    super.photoPath,
    required super.durationSeconds,
    required super.createdAt,
  });

  factory AudioMemoModel.fromEntity(AudioMemo memo) {
    return AudioMemoModel(
      id: memo.id,
      description: memo.description,
      filePath: memo.filePath,
      photoPath: memo.photoPath,
      durationSeconds: memo.durationSeconds,
      createdAt: memo.createdAt,
    );
  }

  factory AudioMemoModel.fromMap(Map<String, dynamic> map) {
    return AudioMemoModel(
      id: map[DBConstants.audioId] as int?,
      description: map[DBConstants.audioDescription] as String,
      filePath: map[DBConstants.audioFilePath] as String,
      photoPath: map[DBConstants.audioPhotoPath] as String?,
      durationSeconds: map[DBConstants.audioDuration] as int,
      createdAt: DateTime.parse(map[DBConstants.audioCreatedAt] as String),
    );
  }

  Map<String, dynamic> toMap() {
    final map = <String, dynamic>{
      DBConstants.audioDescription: description,
      DBConstants.audioFilePath: filePath,
      DBConstants.audioPhotoPath: photoPath,
      DBConstants.audioDuration: durationSeconds,
      DBConstants.audioCreatedAt: createdAt.toIso8601String(),
    };
    if (id != null) {
      map[DBConstants.audioId] = id;
    }
    return map;
  }
}
