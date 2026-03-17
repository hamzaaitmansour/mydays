import '../entities/link.dart';
import '../entities/link_group.dart';

abstract class LinksRepository {
  Future<List<Link>> getLinksByPlatform(String platform);
  Future<List<Link>> getLinksByGroup(int groupId);
  Future<Link> saveLink(Link link);
  Future<void> deleteLink(int id);
  Future<List<LinkGroup>> getGroupsByPlatform(String platform);
  Future<LinkGroup> createGroup(LinkGroup group);
  Future<void> deleteGroup(int id);
}
