import 'package:flutter/material.dart';
import '../../../../core/theme/app_theme.dart';
import '../../domain/entities/link.dart';
import 'package:url_launcher/url_launcher.dart';

class LinkCard extends StatelessWidget {
  final Link link;
  final VoidCallback onDelete;

  const LinkCard({super.key, required this.link, required this.onDelete});

  Future<void> _launchUrl() async {
    final uri = Uri.parse(link.url);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri);
    }
  }

  @override
  Widget build(BuildContext context) {
    final platformEnum = LinkPlatform.values.firstWhere(
      (e) => e.name == link.platform,
      orElse: () => LinkPlatform.linkedin,
    );

    return InkWell(
      onTap: _launchUrl,
      onLongPress: onDelete,
      borderRadius: BorderRadius.circular(16),
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: platformEnum.color.withOpacity(0.3)),
          boxShadow: AppTheme.cardShadow,
        ),
        child: Row(
          children: [
            if (link.faviconUrl != null)
              ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: Image.network(
                  link.faviconUrl!,
                  width: 48,
                  height: 48,
                  fit: BoxFit.cover,
                  errorBuilder: (_, __, ___) => _buildFallbackIcon(platformEnum),
                ),
              )
            else
              _buildFallbackIcon(platformEnum),
            const SizedBox(width: 16),
            Expanded(
               child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    link.title ?? link.url,
                    style: Theme.of(context).textTheme.titleMedium,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  if (link.description != null && link.description!.isNotEmpty) ...[
                    const SizedBox(height: 4),
                    Text(
                      link.description!,
                      style: Theme.of(context).textTheme.bodySmall,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFallbackIcon(LinkPlatform platform) {
    return Container(
      width: 48,
      height: 48,
      decoration: BoxDecoration(
        color: platform.color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Icon(Icons.link, color: platform.color),
    );
  }
}
