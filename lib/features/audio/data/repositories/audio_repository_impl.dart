import '../../domain/entities/audio_memo.dart';
import '../../domain/repositories/audio_repository.dart';
import '../datasources/audio_local_datasource.dart';
import '../models/audio_memo_model.dart';

class AudioRepositoryImpl implements AudioRepository {
  final AudioLocalDatasource localDatasource;

  AudioRepositoryImpl(this.localDatasource);

  @override
  Future<List<AudioMemo>> getAllMemos() async {
    return await localDatasource.getAllMemos();
  }

  @override
  Future<AudioMemo> saveMemo(AudioMemo memo) async {
    final model = AudioMemoModel.fromEntity(memo);
    final saved = await localDatasource.saveMemo(model);
    return saved;
  }

  @override
  Future<void> deleteMemo(int id) async {
    await localDatasource.deleteMemo(id);
  }
}
