import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/theme/app_theme.dart';
import '../viewmodels/audio_viewmodel.dart';
import '../widgets/audio_memo_card.dart';

class AudioScreen extends StatelessWidget {
  const AudioScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Audio Memos')),
      body: Consumer<AudioViewModel>(
        builder: (context, viewModel, child) {
          return Column(
            children: [
              Padding(
                padding: const EdgeInsets.all(16),
                child: InkWell(
                  onTap: () => context.go('/audio/record'),
                  borderRadius: BorderRadius.circular(20),
                  child: Container(
                    width: double.infinity,
                    padding: const EdgeInsets.symmetric(vertical: 24),
                    decoration: BoxDecoration(
                      color: AppColors.audio,
                      borderRadius: BorderRadius.circular(20),
                      boxShadow: AppTheme.cardShadow,
                    ),
                    child: const Column(
                      children: [
                        Icon(Icons.mic, size: 48, color: Colors.white),
                        SizedBox(height: 8),
                        Text(
                          'Tap to record',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              Expanded(
                child: viewModel.memos.isEmpty
                    ? Center(
                        child: Text(
                          'No memos yet. Tap the button to record.',
                          style: TextStyle(color: AppColors.textSecondary),
                        ),
                      )
                    : ListView.builder(
                        itemCount: viewModel.memos.length,
                        itemBuilder: (context, index) {
                          final memo = viewModel.memos[index];
                          final isPlaying = viewModel.recordingState == RecordingState.playing && 
                                           viewModel.currentFilePath == memo.filePath;
                          return AudioMemoCard(
                            memo: memo,
                            isPlaying: isPlaying,
                            progress: isPlaying ? viewModel.playbackProgress : 0.0,
                            onPlayPause: () {
                              if (isPlaying) {
                                viewModel.stopPlayback();
                              } else {
                                viewModel.playMemo(memo.filePath);
                              }
                            },
                            onLongPress: () {
                              showDialog(
                                context: context,
                                builder: (ctx) => AlertDialog(
                                  title: const Text('Delete Memo'),
                                  content: const Text('Are you sure you want to delete this memo?'),
                                  actions: [
                                    TextButton(
                                      onPressed: () => Navigator.of(ctx).pop(),
                                      child: const Text('Cancel'),
                                    ),
                                    TextButton(
                                      onPressed: () {
                                        if (memo.id != null) {
                                          viewModel.deleteMemo(memo.id!);
                                        }
                                        Navigator.of(ctx).pop();
                                      },
                                      child: const Text('Delete', style: TextStyle(color: Colors.red)),
                                    ),
                                  ],
                                ),
                              );
                            },
                          );
                        },
                      ),
              ),
            ],
          );
        },
      ),
    );
  }
}
