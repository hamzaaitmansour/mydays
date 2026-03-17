import '../../domain/entities/link_group.dart';
import '../../../../core/database/database_constants.dart';

class GroupModel extends LinkGroup {
  GroupModel({
    super.id,
    required super.platform,
    required super.name,
    required super.createdAt,
  });

  factory GroupModel.fromEntity(LinkGroup group) {
    return GroupModel(
      id: group.id,
      platform: group.platform,
      name: group.name,
      createdAt: group.createdAt,
    );
  }

  factory GroupModel.fromMap(Map<String, dynamic> map) {
    return GroupModel(
      id: map[DBConstants.groupId] as int?,
      platform: map[DBConstants.groupPlatform] as String,
      name: map[DBConstants.groupName] as String,
      createdAt: DateTime.parse(map[DBConstants.groupCreatedAt] as String),
    );
  }

  Map<String, dynamic> toMap() {
    final map = <String, dynamic>{
      DBConstants.groupPlatform: platform,
      DBConstants.groupName: name,
      DBConstants.groupCreatedAt: createdAt.toIso8601String(),
    };
    if (id != null) {
      map[DBConstants.groupId] = id;
    }
    return map;
  }
}
