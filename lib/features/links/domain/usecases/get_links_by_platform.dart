import '../entities/link.dart';
import '../repositories/links_repository.dart';

class GetLinksByPlatform {
  final LinksRepository repository;
  GetLinksByPlatform(this.repository);

  Future<List<Link>> call(String platform) {
    return repository.getLinksByPlatform(platform);
  }
}
