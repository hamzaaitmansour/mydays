import '../entities/audio_memo.dart';

abstract class AudioRepository {
  Future<List<AudioMemo>> getAllMemos();
  Future<AudioMemo> saveMemo(AudioMemo memo);
  Future<void> deleteMemo(int id);
}
