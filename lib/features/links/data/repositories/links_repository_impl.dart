import 'package:http/http.dart' as http;
import '../../domain/entities/link.dart';
import '../../domain/entities/link_group.dart';
import '../../domain/repositories/links_repository.dart';
import '../datasources/links_local_datasource.dart';
import '../models/link_model.dart';
import '../models/group_model.dart';

class LinksRepositoryImpl implements LinksRepository {
  final LinksLocalDatasource localDatasource;

  LinksRepositoryImpl(this.localDatasource);

  Future<Map<String, String?>> _fetchMetadata(String url) async {
    try {
      final response = await http.get(Uri.parse(url)).timeout(const Duration(seconds: 5));
      if (response.statusCode == 200) {
        final body = response.body;

        final titleMatch = RegExp(r'<title[^>]*>([^<]+)<\/title>', caseSensitive: false).firstMatch(body);
        String? title = titleMatch?.group(1)?.trim();

        final descMatch = RegExp(r'<meta[^>]*name="description"[^>]*content="([^"]*)"[^>]*>', caseSensitive: false).firstMatch(body) ??
                          RegExp(r'<meta[^>]*content="([^"]*)"[^>]*name="description"[^>]*>', caseSensitive: false).firstMatch(body) ??
                          RegExp(r'<meta[^>]*property="og:description"[^>]*content="([^"]*)"[^>]*>', caseSensitive: false).firstMatch(body);
        String? description = descMatch?.group(1)?.trim();
        
        if (title != null && title.length > 60) title = '${title.substring(0, 57)}...';
        if (description != null && description.length > 100) description = '${description.substring(0, 97)}...';

        final uri = Uri.parse(url);
        final faviconUrl = '${uri.scheme}://${uri.host}/favicon.ico';

        return {
          'title': title,
          'description': description,
          'faviconUrl': faviconUrl,
        };
      }
    } catch (_) {}
    return {'title': null, 'description': null, 'faviconUrl': null};
  }

  @override
  Future<List<Link>> getLinksByPlatform(String platform) async {
    return await localDatasource.getLinksByPlatform(platform);
  }

  @override
  Future<List<Link>> getLinksByGroup(int groupId) async {
    return await localDatasource.getLinksByGroup(groupId);
  }

  @override
  Future<Link> saveLink(Link link) async {
    String? title = link.title;
    String? description = link.description;
    String? faviconUrl = link.faviconUrl;

    if (title == null || description == null) {
      final meta = await _fetchMetadata(link.url);
      title = meta['title'];
      description = meta['description'];
      faviconUrl = meta['faviconUrl'];
    }

    final enrichedLink = Link(
      id: link.id,
      url: link.url,
      platform: link.platform,
      groupId: link.groupId,
      title: title ?? link.url, 
      description: description,
      faviconUrl: faviconUrl,
      createdAt: link.createdAt,
    );

    final model = LinkModel.fromEntity(enrichedLink);
    return await localDatasource.saveLink(model);
  }

  @override
  Future<void> deleteLink(int id) async {
    await localDatasource.deleteLink(id);
  }

  @override
  Future<List<LinkGroup>> getGroupsByPlatform(String platform) async {
    return await localDatasource.getGroupsByPlatform(platform);
  }

  @override
  Future<LinkGroup> createGroup(LinkGroup group) async {
    final model = GroupModel.fromEntity(group);
    return await localDatasource.createGroup(model);
  }

  @override
  Future<void> deleteGroup(int id) async {
    await localDatasource.deleteGroup(id);
  }
}
