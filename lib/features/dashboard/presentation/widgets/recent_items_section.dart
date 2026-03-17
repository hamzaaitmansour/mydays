import 'package:flutter/material.dart';
import '../../../notes/domain/entities/note.dart';
import '../../../../core/theme/app_theme.dart';
import 'package:go_router/go_router.dart';

class RecentItemsSection extends StatelessWidget {
  final List<Note> recentNotes;

  const RecentItemsSection({super.key, required this.recentNotes});

  @override
  Widget build(BuildContext context) {
    if (recentNotes.isEmpty) {
      return Text('No recent notes.', style: TextStyle(color: AppColors.textSecondary));
    }
    
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: recentNotes.map((note) => ListTile(
        contentPadding: EdgeInsets.zero,
        leading: Container(
          width: 48,
          height: 48,
          decoration: BoxDecoration(
            color: note.colorLabel != null ? Color(int.parse(note.colorLabel!, radix: 16)) : AppColors.notes.withOpacity(0.2),
            borderRadius: BorderRadius.circular(12),
          ),
          child: const Icon(Icons.note, color: Colors.white),
        ),
        title: Text(note.title.isEmpty ? 'Untitled' : note.title, maxLines: 1, overflow: TextOverflow.ellipsis),
        subtitle: Text(note.body ?? '', maxLines: 1, overflow: TextOverflow.ellipsis),
        onTap: () => context.go('/notes/detail/${note.id}'),
      )).toList(),
    );
  }
}
