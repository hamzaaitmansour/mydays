import 'dart:async';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/theme/app_theme.dart';
import '../../domain/entities/note.dart';
import '../viewmodels/notes_viewmodel.dart';

class NoteDetailScreen extends StatefulWidget {
  final String id;
  const NoteDetailScreen({super.key, required this.id});

  @override
  State<NoteDetailScreen> createState() => _NoteDetailScreenState();
}

class _NoteDetailScreenState extends State<NoteDetailScreen> {
  late TextEditingController _titleController;
  late TextEditingController _bodyController;
  Note? _existingNote;
  String _currentColorLabel = '#6C63FF'; // Default to notes color
  Timer? _debounce;
  bool _isNew = true;

  final List<String> _colorOptions = [
    '#6C63FF', // Purple (AppColors.notes)
    '#00B894', // Mint
    '#E17055', // Coral
    '#0984E3', // Blue
    '#FDCB6E', // Yellow
    '#D63031', // Red
  ];

  @override
  void initState() {
    super.initState();
    _titleController = TextEditingController();
    _bodyController = TextEditingController();
    _isNew = widget.id == 'new';

    if (!_isNew) {
      // Find the existing note
      final viewModel = context.read<NotesViewModel>();
      final intId = int.tryParse(widget.id);
      if (intId != null) {
        try {
          _existingNote = viewModel.notes.firstWhere((n) => n.id == intId);
          _titleController.text = _existingNote!.title;
          _bodyController.text = _existingNote!.body ?? '';
          if (_existingNote!.colorLabel != null) {
            _currentColorLabel = _existingNote!.colorLabel!;
          }
        } catch (_) {}
      }
    }

    _titleController.addListener(_onTextChanged);
    _bodyController.addListener(_onTextChanged);
  }

  void _onTextChanged() {
    if (_debounce?.isActive ?? false) _debounce!.cancel();
    _debounce = Timer(const Duration(milliseconds: 500), () {
      _saveNoteSilently();
    });
  }

  Future<void> _saveNoteSilently() async {
    final title = _titleController.text.trim();
    if (title.isEmpty && _bodyController.text.trim().isEmpty) return;

    final actualTitle = title.isEmpty ? 'Untitled' : title;
    final body = _bodyController.text.trim();
    final viewModel = context.read<NotesViewModel>();

    if (_isNew && _existingNote == null) {
      // It's totally new, create it
      // Create locally with a placeholder id, then fetch the latest
      await viewModel.createNote(actualTitle, body, _currentColorLabel);
      // Try to find the newly created note to attach ID (best effort via latest created)
      try {
        _existingNote = viewModel.notes.reduce((a, b) => a.createdAt.isAfter(b.createdAt) ? a : b);
        _isNew = false;
      } catch (_) {}
    } else if (_existingNote != null) {
      // Update existing
      _existingNote = _existingNote!.copyWith(
        title: actualTitle,
        body: body,
        colorLabel: _currentColorLabel,
      );
      await viewModel.updateNote(_existingNote!);
    }
  }

  @override
  void dispose() {
    _debounce?.cancel();
    _titleController.dispose();
    _bodyController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.surface,
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () {
            // Save before popping if timer hasn't fired
            if (_debounce?.isActive ?? false) {
              _debounce!.cancel();
              _saveNoteSilently();
            }
            context.pop();
          },
        ),
        actions: [
          if (!_isNew) ...[
            IconButton(
              icon: const Icon(Icons.delete_outline, color: Colors.red),
              onPressed: () {
                if (_existingNote?.id != null) {
                  context.read<NotesViewModel>().deleteNote(_existingNote!.id!);
                  context.pop();
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Note deleted')),
                  );
                }
              },
            ),
          ]
        ],
      ),
      body: SafeArea(
        child: Column(
          children: [
            // Color picker row
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 8),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: _colorOptions.map((hex) {
                  final color = Color(int.parse(hex.substring(1), radix: 16) + 0xFF000000);
                  final isSelected = hex == _currentColorLabel;
                  return GestureDetector(
                    onTap: () {
                      setState(() {
                        _currentColorLabel = hex;
                      });
                      _onTextChanged();
                    },
                    child: Container(
                      width: 32,
                      height: 32,
                      decoration: BoxDecoration(
                        color: color,
                        shape: BoxShape.circle,
                        border: isSelected ? Border.all(color: AppColors.textPrimary, width: 2) : null,
                      ),
                      child: isSelected ? const Icon(Icons.check, color: Colors.white, size: 16) : null,
                    ),
                  );
                }).toList(),
              ),
            ),
            const SizedBox(height: 16),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: Column(
                  children: [
                    TextField(
                      controller: _titleController,
                      style: Theme.of(context).textTheme.headlineMedium,
                      decoration: const InputDecoration(
                        hintText: 'Title',
                        border: InputBorder.none,
                      ),
                      maxLines: null,
                      textInputAction: TextInputAction.next,
                    ),
                    Expanded(
                      child: TextField(
                        controller: _bodyController,
                        style: Theme.of(context).textTheme.bodyLarge,
                        decoration: const InputDecoration(
                          hintText: 'Type something...',
                          border: InputBorder.none,
                        ),
                        maxLines: null,
                        expands: true,
                        textAlignVertical: TextAlignVertical.top,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
