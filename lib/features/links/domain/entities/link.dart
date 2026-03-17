import 'package:flutter/material.dart';

enum LinkPlatform {
  linkedin,
  facebook,
  instagram,
  youtube;

  String get label => name[0].toUpperCase() + name.substring(1);

  static LinkPlatform fromUrl(String url) {
    if (url.contains('linkedin.com')) return LinkPlatform.linkedin;
    if (url.contains('facebook.com')) return LinkPlatform.facebook;
    if (url.contains('instagram.com')) return LinkPlatform.instagram;
    if (url.contains('youtube.com') || url.contains('youtu.be')) return LinkPlatform.youtube;
    return LinkPlatform.linkedin;
  }

  Color get color {
    switch (this) {
      case linkedin: return const Color(0xFF0A66C2);
      case facebook: return const Color(0xFF1877F2);
      case instagram: return const Color(0xFFE1306C);
      case youtube: return const Color(0xFFFF0000);
    }
  }
}

class Link {
  final int? id;
  final String url;
  final String platform;
  final int? groupId;
  final String? title;
  final String? description;
  final String? faviconUrl;
  final DateTime createdAt;

  Link({
    this.id,
    required this.url,
    required this.platform,
    this.groupId,
    this.title,
    this.description,
    this.faviconUrl,
    required this.createdAt,
  });
}
