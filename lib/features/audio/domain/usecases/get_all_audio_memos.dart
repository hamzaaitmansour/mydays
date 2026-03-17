import '../entities/audio_memo.dart';
import '../repositories/audio_repository.dart';

class GetAllAudioMemos {
  final AudioRepository repository;
  GetAllAudioMemos(this.repository);

  Future<List<AudioMemo>> call() {
    return repository.getAllMemos();
  }
}
