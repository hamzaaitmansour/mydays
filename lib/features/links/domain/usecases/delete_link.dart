import '../repositories/links_repository.dart';

class DeleteLink {
  final LinksRepository repository;
  DeleteLink(this.repository);

  Future<void> call(int id) {
    return repository.deleteLink(id);
  }
}
