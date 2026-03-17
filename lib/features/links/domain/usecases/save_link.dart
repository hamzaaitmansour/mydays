import '../entities/link.dart';
import '../repositories/links_repository.dart';

class SaveLink {
  final LinksRepository repository;
  SaveLink(this.repository);

  Future<Link> call(Link link) {
    return repository.saveLink(link);
  }
}
