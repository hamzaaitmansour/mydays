import 'package:flutter/foundation.dart';
import '../../domain/entities/audio_memo.dart';
import '../../domain/usecases/get_all_audio_memos.dart';
import '../../domain/usecases/save_audio_memo.dart';
import '../../domain/usecases/delete_audio_memo.dart';
import 'package:record/record.dart';
import 'package:just_audio/just_audio.dart';
import 'package:path_provider/path_provider.dart';
import 'dart:io';

enum RecordingState { idle, recording, stopped, playing }

class AudioViewModel extends ChangeNotifier {
  List<AudioMemo> memos = [];
  RecordingState recordingState = RecordingState.idle;
  String? currentFilePath;
  int recordingDuration = 0;
  double playbackProgress = 0;
  String? errorMessage;

  final GetAllAudioMemos getAllMemosUseCase;
  final SaveAudioMemo saveMemoUseCase;
  final DeleteAudioMemo deleteMemoUseCase;

  final AudioRecorder _audioRecorder = AudioRecorder();
  final AudioPlayer _audioPlayer = AudioPlayer();

  AudioViewModel({
    required this.getAllMemosUseCase,
    required this.saveMemoUseCase,
    required this.deleteMemoUseCase,
  }) {
    _audioPlayer.positionStream.listen((position) {
      if (_audioPlayer.duration != null && _audioPlayer.duration!.inMilliseconds > 0) {
        playbackProgress = position.inMilliseconds / _audioPlayer.duration!.inMilliseconds;
        notifyListeners();
      }
    });
    _audioPlayer.playerStateStream.listen((state) {
      if (state.processingState == ProcessingState.completed) {
        recordingState = RecordingState.stopped;
        playbackProgress = 0;
        notifyListeners();
      }
    });
  }

  Future<void> loadMemos() async {
    try {
      memos = await getAllMemosUseCase();
      notifyListeners();
    } catch (e) {
      errorMessage = e.toString();
      notifyListeners();
    }
  }

  Future<void> startRecording() async {
    try {
      if (await _audioRecorder.hasPermission()) {
        final dir = await getApplicationDocumentsDirectory();
        final filePath = '${dir.path}/memo_${DateTime.now().millisecondsSinceEpoch}.m4a';
        currentFilePath = filePath;
        await _audioRecorder.start(const RecordConfig(), path: filePath);
        recordingState = RecordingState.recording;
        recordingDuration = 0;
        notifyListeners();
      } else {
        errorMessage = 'Microphone permission denied';
        notifyListeners();
      }
    } catch (e) {
      errorMessage = e.toString();
      notifyListeners();
    }
  }

  Future<void> stopRecording() async {
    try {
      final path = await _audioRecorder.stop();
      if (path != null) {
        currentFilePath = path;
        recordingState = RecordingState.stopped;
        notifyListeners();
      }
    } catch (e) {
      errorMessage = e.toString();
      notifyListeners();
    }
  }

  Future<void> playMemo(String filePath) async {
    try {
      await _audioPlayer.setFilePath(filePath);
      recordingState = RecordingState.playing;
      notifyListeners();
      await _audioPlayer.play();
    } catch (e) {
      errorMessage = e.toString();
      notifyListeners();
    }
  }

  Future<void> stopPlayback() async {
    try {
      await _audioPlayer.stop();
      recordingState = RecordingState.stopped;
      notifyListeners();
    } catch (e) {
      errorMessage = e.toString();
      notifyListeners();
    }
  }

  Future<void> saveMemo(String description, String? photoPath) async {
    if (currentFilePath == null) return;
    try {
      final duration = await _audioPlayer.setFilePath(currentFilePath!);
      final durationSeconds = duration?.inSeconds ?? recordingDuration;

      final memo = AudioMemo(
        description: description,
        filePath: currentFilePath!,
        photoPath: photoPath,
        durationSeconds: durationSeconds,
        createdAt: DateTime.now(),
      );
      await saveMemoUseCase(memo);
      
      currentFilePath = null;
      recordingState = RecordingState.idle;
      await loadMemos();
    } catch (e) {
      errorMessage = e.toString();
      notifyListeners();
    }
  }

  Future<void> deleteMemo(int id) async {
    try {
      final memo = memos.firstWhere((m) => m.id == id);
      await deleteMemoUseCase(id);
      
      final file = File(memo.filePath);
      if (await file.exists()) {
        await file.delete();
      }
      
      await loadMemos();
    } catch (e) {
      errorMessage = e.toString();
      notifyListeners();
    }
  }
}
