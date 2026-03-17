import 'package:flutter/foundation.dart';
import '../../domain/entities/link.dart';
import '../../domain/entities/link_group.dart';
import '../../domain/usecases/get_links_by_platform.dart';
import '../../domain/usecases/get_links_by_group.dart';
import '../../domain/usecases/save_link.dart';
import '../../domain/usecases/delete_link.dart';
import '../../domain/usecases/create_group.dart';
import '../../domain/usecases/get_groups_by_platform.dart';

class LinksViewModel extends ChangeNotifier {
  List<Link> links = [];
  List<LinkGroup> groups = [];
  String? errorMessage;
  bool isLoading = false;
  
  LinkPlatform currentPlatform = LinkPlatform.linkedin;
  int? currentGroupId;

  final GetLinksByPlatform getLinksByPlatformUseCase;
  final GetLinksByGroup getLinksByGroupUseCase;
  final SaveLink saveLinkUseCase;
  final DeleteLink deleteLinkUseCase;
  final CreateGroup createGroupUseCase;
  final GetGroupsByPlatform getGroupsByPlatformUseCase;

  LinksViewModel({
    required this.getLinksByPlatformUseCase,
    required this.getLinksByGroupUseCase,
    required this.saveLinkUseCase,
    required this.deleteLinkUseCase,
    required this.createGroupUseCase,
    required this.getGroupsByPlatformUseCase,
  });

  Future<void> loadData() async {
    isLoading = true;
    notifyListeners();
    try {
      if (currentGroupId == null) {
        links = await getLinksByPlatformUseCase(currentPlatform.name);
      } else {
        links = await getLinksByGroupUseCase(currentGroupId!);
      }
      groups = await getGroupsByPlatformUseCase(currentPlatform.name);
    } catch (e) {
      errorMessage = e.toString();
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  void setPlatform(LinkPlatform platform) {
    currentPlatform = platform;
    currentGroupId = null;
    loadData();
  }

  void setGroup(int? groupId) {
    currentGroupId = groupId;
    loadData();
  }

  Future<void> saveLink(String url, {int? groupId}) async {
    isLoading = true;
    notifyListeners();
    try {
      final platform = LinkPlatform.fromUrl(url);
      final link = Link(
        url: url,
        platform: platform.name,
        groupId: groupId ?? currentGroupId,
        createdAt: DateTime.now(),
      );
      await saveLinkUseCase(link);
      
      if (platform == currentPlatform) {
        await loadData();
      } else {
        isLoading = false;
        notifyListeners();
      }
    } catch (e) {
      errorMessage = e.toString();
      isLoading = false;
      notifyListeners();
    }
  }

  Future<void> deleteLink(int id) async {
    try {
      await deleteLinkUseCase(id);
      await loadData();
    } catch (e) {
      errorMessage = e.toString();
      notifyListeners();
    }
  }

  Future<void> createGroup(String name) async {
    try {
      final group = LinkGroup(
        platform: currentPlatform.name,
        name: name,
        createdAt: DateTime.now(),
      );
      await createGroupUseCase(group);
      await loadData();
    } catch (e) {
      errorMessage = e.toString();
      notifyListeners();
    }
  }

  Future<void> deleteGroup(int id) async {
    try {
      if (currentGroupId == id) {
        currentGroupId = null;
      }
      final repo = getGroupsByPlatformUseCase.repository;
      await repo.deleteGroup(id);
      await loadData();
    } catch (e) {
      errorMessage = e.toString();
      notifyListeners();
    }
  }
}
