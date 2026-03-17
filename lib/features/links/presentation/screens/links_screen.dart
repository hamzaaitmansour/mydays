import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../../core/theme/app_theme.dart';
import '../../domain/entities/link.dart';
import '../viewmodels/links_viewmodel.dart';
import '../widgets/link_card.dart';
import '../widgets/link_group_card.dart';

class LinksScreen extends StatefulWidget {
  const LinksScreen({super.key});

  @override
  State<LinksScreen> createState() => _LinksScreenState();
}

class _LinksScreenState extends State<LinksScreen> {
  final TextEditingController _urlController = TextEditingController();

  void _addLink() {
    final url = _urlController.text.trim();
    if (url.isEmpty || !url.startsWith('http')) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Please enter a valid URL including http:// or https://')));
      return;
    }
    context.read<LinksViewModel>().saveLink(url);
    _urlController.clear();
    FocusScope.of(context).unfocus();
  }

  void _showAddGroupDialog(BuildContext context) {
    final TextEditingController nameController = TextEditingController();
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('New Group'),
        content: TextField(
          controller: nameController,
          decoration: const InputDecoration(hintText: 'Group Name'),
        ),
        actions: [
          TextButton(onPressed: () => Navigator.of(ctx).pop(), child: const Text('Cancel')),
          ElevatedButton(
            onPressed: () {
              final name = nameController.text.trim();
              if (name.isNotEmpty) {
                context.read<LinksViewModel>().createGroup(name);
              }
              Navigator.of(ctx).pop();
            },
            child: const Text('Create'),
          ),
        ],
      ),
    );
  }

  Widget _buildPlatformTabs(LinksViewModel viewModel) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Row(
        children: LinkPlatform.values.map((platform) {
          final isSelected = viewModel.currentPlatform == platform;
          return Padding(
            padding: const EdgeInsets.only(right: 12),
            child: ChoiceChip(
              label: Text(platform.label),
              selected: isSelected,
              selectedColor: platform.color,
              showCheckmark: false,
              labelStyle: TextStyle(
                color: isSelected ? Colors.white : AppColors.textPrimary,
                fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
              ),
              onSelected: (selected) {
                if (selected) viewModel.setPlatform(platform);
              },
            ),
          );
        }).toList(),
      ),
    );
  }

  Widget _buildGroupsList(LinksViewModel viewModel) {
    return Container(
      height: 50,
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        children: [
          GestureDetector(
            onTap: () => viewModel.setGroup(null),
            child: Container(
              margin: const EdgeInsets.only(right: 12),
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              decoration: BoxDecoration(
                color: viewModel.currentGroupId == null ? AppColors.links : Colors.grey.withOpacity(0.2),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Center(
                child: Text(
                  'All',
                  style: TextStyle(
                    color: viewModel.currentGroupId == null ? Colors.white : Colors.black87,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ),
          Expanded(
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: viewModel.groups.length,
              itemBuilder: (context, index) {
                final group = viewModel.groups[index];
                return LinkGroupCard(
                  group: group,
                  isSelected: viewModel.currentGroupId == group.id,
                  onTap: () => viewModel.setGroup(group.id),
                  onLongPress: () {
                    if (group.id != null) {
                      showDialog(
                        context: context,
                        builder: (ctx) => AlertDialog(
                          title: const Text('Delete Group'),
                          content: const Text('Are you sure you want to delete this group? Links inside will be ungrouped.'),
                          actions: [
                            TextButton(onPressed: () => Navigator.of(ctx).pop(), child: const Text('Cancel')),
                            TextButton(
                              onPressed: () {
                                viewModel.deleteGroup(group.id!);
                                Navigator.of(ctx).pop();
                              },
                              child: const Text('Delete', style: TextStyle(color: Colors.red)),
                            ),
                          ],
                        ),
                      );
                    }
                  },
                );
              },
            ),
          ),
          IconButton(
            icon: const Icon(Icons.add_circle, color: AppColors.links),
            onPressed: () => _showAddGroupDialog(context),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Links')),
      body: Consumer<LinksViewModel>(
        builder: (context, viewModel, child) {
          return Column(
            children: [
              _buildPlatformTabs(viewModel),
              if (viewModel.groups.isNotEmpty) _buildGroupsList(viewModel),
              
              // Add Link Input
              Padding(
                padding: const EdgeInsets.all(16),
                child: Row(
                  children: [
                    Expanded(
                      child: Container(
                        decoration: BoxDecoration(
                          color: Colors.grey.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: TextField(
                          controller: _urlController,
                          decoration: const InputDecoration(
                            hintText: 'Paste link here...',
                            border: InputBorder.none,
                            contentPadding: EdgeInsets.symmetric(horizontal: 16),
                          ),
                          onSubmitted: (_) => _addLink(),
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    IconButton(
                      icon: const Icon(Icons.send, color: AppColors.links),
                      onPressed: _addLink,
                    ),
                  ],
                ),
              ),

              if (viewModel.isLoading)
                const LinearProgressIndicator(),

              // Links List
              Expanded(
                child: viewModel.links.isEmpty
                    ? Center(
                        child: Text(
                          'No links in this view.',
                          style: TextStyle(color: AppColors.textSecondary),
                        ),
                      )
                    : ListView.builder(
                        itemCount: viewModel.links.length,
                        itemBuilder: (context, index) {
                          final link = viewModel.links[index];
                          return LinkCard(
                            link: link,
                            onDelete: () {
                              if (link.id != null) {
                                showDialog(
                                  context: context,
                                  builder: (ctx) => AlertDialog(
                                    title: const Text('Delete Link'),
                                    content: const Text('Are you sure you want to delete this link?'),
                                    actions: [
                                      TextButton(onPressed: () => Navigator.of(ctx).pop(), child: const Text('Cancel')),
                                      TextButton(
                                        onPressed: () {
                                          viewModel.deleteLink(link.id!);
                                          Navigator.of(ctx).pop();
                                        },
                                        child: const Text('Delete', style: TextStyle(color: Colors.red)),
                                      ),
                                    ],
                                  ),
                                );
                              }
                            },
                          );
                        },
                      ),
              ),
            ],
          );
        },
      ),
    );
  }
}
