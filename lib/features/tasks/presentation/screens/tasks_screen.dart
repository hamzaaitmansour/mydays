import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../../core/theme/app_theme.dart';
import '../viewmodels/tasks_viewmodel.dart';
import '../widgets/task_tile.dart';

class TasksScreen extends StatefulWidget {
  const TasksScreen({super.key});

  @override
  State<TasksScreen> createState() => _TasksScreenState();
}

class _TasksScreenState extends State<TasksScreen> {
  final TextEditingController _taskController = TextEditingController();
  final TextEditingController _dueTimeController = TextEditingController();
  String _selectedPriority = 'medium';
  bool _showDone = false;

  void _addTask() {
    final title = _taskController.text.trim();
    if (title.isEmpty) return;
    
    context.read<TasksViewModel>().createTask(title, _selectedPriority, _dueTimeController.text.trim());
    _taskController.clear();
    _dueTimeController.clear();
    FocusScope.of(context).unfocus();
  }

  Widget _buildPriorityPill(String priority, Color color) {
    final isSelected = _selectedPriority == priority;
    return GestureDetector(
      onTap: () => setState(() => _selectedPriority = priority),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        decoration: BoxDecoration(
          color: isSelected ? color.withOpacity(0.2) : Colors.transparent,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: isSelected ? color : Colors.grey.withOpacity(0.3)),
        ),
        child: Text(
          priority[0].toUpperCase() + priority.substring(1),
          style: TextStyle(
            color: isSelected ? color : Colors.grey,
            fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
          ),
        ),
      ),
    );
  }

  @override
  void dispose() {
    _taskController.dispose();
    _dueTimeController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Tasks')),
      body: Column(
        children: [
          // Add Task Header
          Container(
            padding: const EdgeInsets.all(16),
            color: AppColors.surface,
            child: Column(
              children: [
                Row(
                  children: [
                    Expanded(
                      child: TextField(
                        controller: _taskController,
                        decoration: const InputDecoration(
                          hintText: 'Add a new task...',
                          border: InputBorder.none,
                          icon: Icon(Icons.add_circle_outline, color: AppColors.tasks),
                        ),
                        onSubmitted: (_) => _addTask(),
                      ),
                    ),
                    IconButton(
                      icon: const Icon(Icons.send, color: AppColors.tasks),
                      onPressed: _addTask,
                    ),
                  ],
                ),
                Row(
                  children: [
                    const SizedBox(width: 40), // indent
                    _buildPriorityPill('high', Colors.red),
                    const SizedBox(width: 8),
                    _buildPriorityPill('medium', Colors.amber),
                    const SizedBox(width: 8),
                    _buildPriorityPill('low', Colors.grey),
                  ],
                ),
              ],
            ),
          ),
          
          Expanded(
            child: Consumer<TasksViewModel>(
              builder: (context, viewModel, child) {
                if (viewModel.state == TasksState.loading) {
                  return const Center(child: CircularProgressIndicator());
                }
                
                if (viewModel.state == TasksState.error && viewModel.errorMessage != null) {
                  WidgetsBinding.instance.addPostFrameCallback((_) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text(viewModel.errorMessage!)),
                    );
                    viewModel.errorMessage = null;
                  });
                }

                if (viewModel.pendingTasks.isEmpty && viewModel.doneTasks.isEmpty) {
                  return const Center(
                    child: Text('No tasks yet.', style: TextStyle(color: AppColors.textSecondary)),
                  );
                }

                return ListView(
                  children: [
                    const SizedBox(height: 8),
                    // Pending Tasks
                    ...viewModel.pendingTasks.map((task) => TaskTile(
                          task: task,
                          onToggle: (val) {
                            if (task.id != null) viewModel.toggleTask(task.id!, val ?? true);
                          },
                          onDelete: () {
                            if (task.id != null) viewModel.deleteTask(task.id!);
                          },
                        )),
                        
                    // Done Tasks Section
                    if (viewModel.doneTasks.isNotEmpty) ...[
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
                        child: InkWell(
                          onTap: () => setState(() => _showDone = !_showDone),
                          child: Row(
                            children: [
                              Text(
                                'Done (${viewModel.doneTasks.length})',
                                style: Theme.of(context).textTheme.titleSmall?.copyWith(color: AppColors.textSecondary),
                              ),
                              Icon(
                                _showDone ? Icons.keyboard_arrow_up : Icons.keyboard_arrow_down,
                                color: AppColors.textSecondary,
                              ),
                            ],
                          ),
                        ),
                      ),
                      if (_showDone)
                        ...viewModel.doneTasks.map((task) => TaskTile(
                              task: task,
                              onToggle: (val) {
                                if (task.id != null) viewModel.toggleTask(task.id!, val ?? false);
                              },
                              onDelete: () {
                                if (task.id != null) viewModel.deleteTask(task.id!);
                              },
                            )),
                    ],
                    const SizedBox(height: 80), // Bottom padding
                  ],
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
