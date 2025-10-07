import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import '../models/task_model.dart';

class TasksService {
  final String baseUrl;

  TasksService({this.baseUrl = 'http://localhost:3000'});

  Future<String?> _getAuthToken() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString('x-auth-token');
  }

  Future<List<MajorTask>> fetchTasks() async {
    try {
      final token = await _getAuthToken();
      if (token == null) {
        throw Exception('No authentication token found');
      }

      final response = await http.get(
        Uri.parse('$baseUrl/api/tasks'),
        headers: {'x-auth-token': token},
      );

      if (response.statusCode == 200) {
        final List<dynamic> tasksData = jsonDecode(response.body);
        return tasksData.map((taskData) {
          final subTasks =
              (taskData['subTasks'] as List)
                  .map(
                    (subTask) => SubTask(
                      id: subTask['id'],
                      title: subTask['title'],
                      isSelected: false,
                    ),
                  )
                  .toList();

          return MajorTask(
            id: taskData['id'],
            title: taskData['title'],
            subTasks: subTasks,
          );
        }).toList();
      } else {
        final errorData = jsonDecode(response.body);
        throw Exception(errorData['error'] ?? 'Failed to fetch tasks');
      }
    } catch (e) {
      throw Exception('Failed to fetch tasks: ${e.toString()}');
    }
  }
}
