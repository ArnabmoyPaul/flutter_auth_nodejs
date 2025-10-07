import 'package:flutter/material.dart';
import 'package:flutter_node_auth/models/task_model.dart';
import 'package:flutter_node_auth/services/tasks_service.dart';
//import 'package:flutter_node_auth/screens/dashboard_screen.dart';
import 'package:flutter_node_auth/screens/task_comments_page.dart';
import 'package:shared_preferences/shared_preferences.dart';

// tasks_screen.dart
class TasksScreen extends StatefulWidget {
  const TasksScreen({super.key});

  @override
  State<TasksScreen> createState() => _TasksScreenState();
}

class _TasksScreenState extends State<TasksScreen> {
  final List<SubTask> _selectedTasks = [];
  final TasksService _tasksService = TasksService();
  late Future<List<MajorTask>> _futureTasks;

  @override
  void initState() {
    super.initState();
    _futureTasks = _tasksService.fetchTasks();
  }

  void _showSubTasks(BuildContext context, MajorTask task) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder:
          (context) => StatefulBuilder(
            builder: (context, setSheetState) {
              return Container(
                padding: const EdgeInsets.all(20),
                child: Column(
                  children: [
                    Row(
                      children: [
                        IconButton(
                          icon: const Icon(Icons.arrow_back),
                          onPressed: () => Navigator.pop(context),
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Text(
                            task.title,
                            style: const TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                            ),
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 20),
                    Expanded(
                      child: ListView.builder(
                        itemCount: task.subTasks.length,
                        itemBuilder: (context, index) {
                          final subTask = task.subTasks[index];
                          return CheckboxListTile(
                            title: Text(subTask.title),
                            value: subTask.isSelected,
                            onChanged: (value) {
                              setSheetState(() {
                                subTask.isSelected = value!;
                                if (value) {
                                  _selectedTasks.add(subTask);
                                } else {
                                  _selectedTasks.removeWhere(
                                    (t) => t.id == subTask.id,
                                  );
                                }
                              });
                            },
                          );
                        },
                      ),
                    ),
                    // Replace the existing ElevatedButton in the bottom sheet with:
                    ElevatedButton(
                      onPressed: () async {
                        final selectedTitles =
                            _selectedTasks.map((t) => t.title).toList();
                        await _storeSelectedTasks(task, _selectedTasks);

                        Navigator.pop(context); // Close bottom sheet
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder:
                                (context) => TaskCommentsPage(
                                  taskTitle: task.title,
                                  selectedSubtasks: selectedTitles,
                                ),
                          ),
                        );
                      },
                      child: const Text('Done'),
                    ),
                  ],
                ),
              );
            },
          ),
    );
  }

  // Store selected task data in SharedPreferences
  Future<void> _storeSelectedTasks(
    MajorTask task,
    List<SubTask> selected,
  ) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    final subTaskTitles = selected.map((e) => e.title).toList();
    final subTaskIds = selected.map((e) => e.id).toList();

    // Save both titles (for display) and ids (for API)
    await prefs.setStringList('majorTask', [task.title]);
    await prefs.setString('majorTaskId', task.id);
    await prefs.setStringList('subTasks', subTaskTitles);
    await prefs.setStringList('subTaskIds', subTaskIds);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Major Tasks')),
      body: FutureBuilder<List<MajorTask>>(
        future: _futureTasks,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          if (snapshot.hasError) {
            return Center(child: Text('Error: ${snapshot.error}'));
          }
          final tasks = snapshot.data ?? [];
          if (tasks.isEmpty) {
            return const Center(child: Text('No tasks found'));
          }
          return ListView.builder(
            itemCount: tasks.length,
            itemBuilder:
                (context, index) => Card(
                  child: ListTile(
                    title: Text(tasks[index].title),
                    onTap: () => _showSubTasks(context, tasks[index]),
                  ),
                ),
          );
        },
      ),
    );
  }
}
