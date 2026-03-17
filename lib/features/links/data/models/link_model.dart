import '../../domain/entities/link.dart';
import '../../../../core/database/database_constants.dart';

class LinkModel extends Link {
  LinkModel({
    super.id,
    required super.url,
    required super.platform,
    super.groupId,
    super.title,
    super.description,
    super.faviconUrl,
    required super.createdAt,
  });

  factory LinkModel.fromEntity(Link link) {
    return LinkModel(
      id: link.id,
      url: link.url,
      platform: link.platform,
      groupId: link.groupId,
      title: link.title,
      description: link.description,
      faviconUrl: link.faviconUrl,
      createdAt: link.createdAt,
    );
  }

  factory LinkModel.fromMap(Map<String, dynamic> map) {
    return LinkModel(
      id: map[DBConstants.linkId] as int?,
      url: map[DBConstants.linkUrl] as String,
      platform: map[DBConstants.linkPlatform] as String,
      groupId: map[DBConstants.linkGroupId] as int?,
      title: map[DBConstants.linkTitle] as String?,
      description: map[DBConstants.linkDescription] as String?,
      faviconUrl: map[DBConstants.linkFaviconUrl] as String?,
      createdAt: DateTime.parse(map[DBConstants.linkCreatedAt] as String),
    );
  }

  Map<String, dynamic> toMap() {
    final map = <String, dynamic>{
      DBConstants.linkUrl: url,
      DBConstants.linkPlatform: platform,
      DBConstants.linkGroupId: groupId,
      DBConstants.linkTitle: title,
      DBConstants.linkDescription: description,
      DBConstants.linkFaviconUrl: faviconUrl,
      DBConstants.linkCreatedAt: createdAt.toIso8601String(),
    };
    if (id != null) {
      map[DBConstants.linkId] = id;
    }
    return map;
  }
}
