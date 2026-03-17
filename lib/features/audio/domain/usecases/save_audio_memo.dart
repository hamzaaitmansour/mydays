import '../entities/audio_memo.dart';
import '../repositories/audio_repository.dart';

class SaveAudioMemo {
  final AudioRepository repository;
  SaveAudioMemo(this.repository);

  Future<AudioMemo> call(AudioMemo memo) {
    return repository.saveMemo(memo);
  }
}
