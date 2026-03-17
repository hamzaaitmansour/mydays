import '../../../../core/database/database_constants.dart';
import '../../../../core/database/database_helper.dart';
import '../models/link_model.dart';
import '../models/group_model.dart';

class LinksLocalDatasource {
  final DatabaseHelper dbHelper;

  LinksLocalDatasource(this.dbHelper);

  Future<List<GroupModel>> getGroupsByPlatform(String platform) async {
    final db = await dbHelper.database;
    final maps = await db.query(
      DBConstants.groupsTable,
      where: '${DBConstants.groupPlatform} = ?',
      whereArgs: [platform],
      orderBy: '${DBConstants.groupCreatedAt} DESC',
    );
    return maps.map((map) => GroupModel.fromMap(map)).toList();
  }

  Future<GroupModel> createGroup(GroupModel group) async {
    final db = await dbHelper.database;
    final id = await db.insert(DBConstants.groupsTable, group.toMap());
    return GroupModel(
      id: id,
      platform: group.platform,
      name: group.name,
      createdAt: group.createdAt,
    );
  }

  Future<void> deleteGroup(int id) async {
    final db = await dbHelper.database;
    await db.delete(
      DBConstants.groupsTable,
      where: '${DBConstants.groupId} = ?',
      whereArgs: [id],
    );
  }

  Future<List<LinkModel>> getLinksByPlatform(String platform) async {
    final db = await dbHelper.database;
    final maps = await db.query(
      DBConstants.linksTable,
      where: '${DBConstants.linkPlatform} = ?',
      whereArgs: [platform],
      orderBy: '${DBConstants.linkCreatedAt} DESC',
    );
    return maps.map((map) => LinkModel.fromMap(map)).toList();
  }

  Future<List<LinkModel>> getLinksByGroup(int groupId) async {
    final db = await dbHelper.database;
    final maps = await db.query(
      DBConstants.linksTable,
      where: '${DBConstants.linkGroupId} = ?',
      whereArgs: [groupId],
      orderBy: '${DBConstants.linkCreatedAt} DESC',
    );
    return maps.map((map) => LinkModel.fromMap(map)).toList();
  }

  Future<LinkModel> saveLink(LinkModel link) async {
    final db = await dbHelper.database;
    final id = await db.insert(DBConstants.linksTable, link.toMap());
    return LinkModel(
      id: id,
      url: link.url,
      platform: link.platform,
      groupId: link.groupId,
      title: link.title,
      description: link.description,
      faviconUrl: link.faviconUrl,
      createdAt: link.createdAt,
    );
  }

  Future<void> deleteLink(int id) async {
    final db = await dbHelper.database;
    await db.delete(
      DBConstants.linksTable,
      where: '${DBConstants.linkId} = ?',
      whereArgs: [id],
    );
  }
}
