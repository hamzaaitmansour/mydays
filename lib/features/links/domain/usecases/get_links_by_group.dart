import '../entities/link.dart';
import '../repositories/links_repository.dart';

class GetLinksByGroup {
  final LinksRepository repository;
  GetLinksByGroup(this.repository);

  Future<List<Link>> call(int groupId) {
    return repository.getLinksByGroup(groupId);
  }
}
