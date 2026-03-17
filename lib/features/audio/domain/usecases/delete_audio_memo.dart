import '../repositories/audio_repository.dart';

class DeleteAudioMemo {
  final AudioRepository repository;
  DeleteAudioMemo(this.repository);

  Future<void> call(int id) {
    return repository.deleteMemo(id);
  }
}
