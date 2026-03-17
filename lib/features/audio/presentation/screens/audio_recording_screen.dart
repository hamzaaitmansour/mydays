import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:go_router/go_router.dart';
import 'package:image_picker/image_picker.dart';
import '../../../../core/theme/app_theme.dart';
import '../viewmodels/audio_viewmodel.dart';
import '../widgets/waveform_widget.dart';
import 'dart:async';

class AudioRecordingScreen extends StatefulWidget {
  const AudioRecordingScreen({super.key});

  @override
  State<AudioRecordingScreen> createState() => _AudioRecordingScreenState();
}

class _AudioRecordingScreenState extends State<AudioRecordingScreen> with SingleTickerProviderStateMixin {
  late AnimationController _orbController;
  final TextEditingController _descController = TextEditingController();
  String? _photoPath;
  Timer? _timer;
  int _seconds = 0;

  @override
  void initState() {
    super.initState();
    _orbController = AnimationController(vsync: this, duration: const Duration(milliseconds: 1500));
  }

  void _startTimer() {
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (mounted) setState(() => _seconds++);
    });
  }

  void _stopTimer() {
    _timer?.cancel();
    _timer = null;
  }

  String _formatTime(int seconds) {
    final m = seconds ~/ 60;
    final s = seconds % 60;
    return '${m.toString().padLeft(2, '0')}:${s.toString().padLeft(2, '0')}';
  }

  Future<void> _pickImage() async {
    final ImagePicker picker = ImagePicker();
    final XFile? image = await picker.pickImage(source: ImageSource.gallery);
    if (image != null) {
      if (mounted) setState(() => _photoPath = image.path);
    }
  }

  @override
  void dispose() {
    _orbController.dispose();
    _descController.dispose();
    _stopTimer();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Consumer<AudioViewModel>(
        builder: (context, viewModel, child) {
          final isRecording = viewModel.recordingState == RecordingState.recording;
          final isStopped = viewModel.recordingState == RecordingState.stopped && viewModel.currentFilePath != null;
          
          if (isRecording && !_orbController.isAnimating) {
            _orbController.repeat(reverse: true);
            if (_timer == null) _startTimer();
          } else if (!isRecording && _orbController.isAnimating) {
            _orbController.stop();
            _stopTimer();
          }

          return Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [Color(0xFFEEE6FF), Color(0xFFFFF0F8)],
              ),
            ),
            child: SafeArea(
              child: Column(
                children: [
                  Align(
                    alignment: Alignment.topRight,
                    child: IconButton(
                      icon: const Icon(Icons.close, size: 32),
                      onPressed: () {
                        if (isRecording) viewModel.stopRecording();
                        context.pop();
                      },
                    ),
                  ),
                  const Spacer(),
                  // Orb
                  SizedBox(
                    height: 200,
                    width: 200,
                    child: Stack(
                      alignment: Alignment.center,
                      children: [
                        _buildOrbLayer(1.15, 0.3, [const Color(0xFF9B59B6), const Color(0xFFE17055)]),
                        _buildOrbLayer(0.85, 0.5, [const Color(0xFFE17055), const Color(0xFFA29BFE)]),
                        _buildOrbLayer(0.6, 1.0, [const Color(0xFFA29BFE), const Color(0xFF9B59B6)]),
                        Icon(Icons.mic, size: 48, color: Colors.white.withOpacity(isRecording ? 1.0 : 0.5)),
                      ],
                    ),
                  ),
                  const SizedBox(height: 40),
                  WaveformWidget(isRecording: isRecording),
                  const SizedBox(height: 20),
                  Text(
                    _formatTime(_seconds),
                    style: const TextStyle(fontSize: 48, fontWeight: FontWeight.w300),
                  ),
                  const Spacer(),
                  
                  if (isStopped) ...[
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 24),
                      child: TextField(
                        controller: _descController,
                        decoration: InputDecoration(
                          hintText: 'Add a description...',
                          filled: true,
                          fillColor: Colors.white,
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(20),
                            borderSide: BorderSide.none,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        IconButton(
                          icon: const Icon(Icons.photo, size: 32, color: AppColors.audio),
                          onPressed: _pickImage,
                        ),
                        if (_photoPath != null)
                          const Icon(Icons.check_circle, color: Colors.green),
                      ],
                    ),
                    const SizedBox(height: 16),
                    ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.audio,
                        padding: const EdgeInsets.symmetric(horizontal: 48, vertical: 16),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
                      ),
                      onPressed: () async {
                        await viewModel.saveMemo(_descController.text.trim(), _photoPath);
                        if (context.mounted) context.pop();
                      },
                      child: const Text('Save Memo', style: TextStyle(fontSize: 18, color: Colors.white)),
                    ),
                    const SizedBox(height: 40),
                  ] else ...[
                    // Bottom Controls (Record)
                    Padding(
                      padding: const EdgeInsets.only(bottom: 60),
                      child: GestureDetector(
                        onTap: () {
                          if (isRecording) {
                            viewModel.stopRecording();
                          } else {
                            // Reset seconds when starting new
                            setState(() => _seconds = 0);
                            viewModel.startRecording();
                          }
                        },
                        child: Container(
                          width: 80,
                          height: 80,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: isRecording ? Colors.red : AppColors.audio,
                            boxShadow: [
                              BoxShadow(
                                color: (isRecording ? Colors.red : AppColors.audio).withOpacity(0.4),
                                blurRadius: 20,
                                spreadRadius: isRecording ? 10 : 0,
                              )
                            ],
                          ),
                          child: Icon(
                            isRecording ? Icons.stop : Icons.mic,
                            color: Colors.white,
                            size: 40,
                          ),
                        ),
                      ),
                    ),
                  ],
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildOrbLayer(double scaleFactor, double maxOpacity, List<Color> gradientColors) {
    return AnimatedBuilder(
      animation: _orbController,
      builder: (context, child) {
        final scale = scaleFactor + (_orbController.value * 0.15);
        final opacity = (maxOpacity * 0.5) + (_orbController.value * (maxOpacity * 0.5));
        
        return Transform.scale(
          scale: scale,
          child: Opacity(
            opacity: opacity.clamp(0.0, 1.0),
            child: Container(
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: LinearGradient(colors: gradientColors),
              ),
            ),
          ),
        );
      },
    );
  }
}
