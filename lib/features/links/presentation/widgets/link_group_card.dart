import 'package:flutter/material.dart';
import '../../domain/entities/link_group.dart';
import '../../domain/entities/link.dart';

class LinkGroupCard extends StatelessWidget {
  final LinkGroup group;
  final bool isSelected;
  final VoidCallback onTap;
  final VoidCallback onLongPress;

  const LinkGroupCard({
    super.key,
    required this.group,
    required this.isSelected,
    required this.onTap,
    required this.onLongPress,
  });

  @override
  Widget build(BuildContext context) {
    final platformEnum = LinkPlatform.values.firstWhere(
      (e) => e.name == group.platform,
      orElse: () => LinkPlatform.linkedin,
    );

    return GestureDetector(
      onTap: onTap,
      onLongPress: onLongPress,
      child: Container(
        margin: const EdgeInsets.only(right: 12),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          color: isSelected ? platformEnum.color : platformEnum.color.withOpacity(0.1),
          borderRadius: BorderRadius.circular(20),
        ),
        child: Center(
          child: Text(
            group.name,
            style: TextStyle(
              color: isSelected ? Colors.white : platformEnum.color,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ),
    );
  }
}
