import '../entities/link_group.dart';
import '../repositories/links_repository.dart';

class GetGroupsByPlatform {
  final LinksRepository repository;
  GetGroupsByPlatform(this.repository);

  Future<List<LinkGroup>> call(String platform) {
    return repository.getGroupsByPlatform(platform);
  }
}
