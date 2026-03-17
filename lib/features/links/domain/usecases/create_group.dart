import '../entities/link_group.dart';
import '../repositories/links_repository.dart';

class CreateGroup {
  final LinksRepository repository;
  CreateGroup(this.repository);

  Future<LinkGroup> call(LinkGroup group) {
    return repository.createGroup(group);
  }
}
