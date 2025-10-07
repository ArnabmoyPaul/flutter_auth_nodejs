import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import '../models/report_model.dart';

class ReportService {
  final String baseUrl;

  ReportService(this.baseUrl);

  Future<String?> _getAuthToken() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString('x-auth-token');
  }

  Future<Map<String, dynamic>> sendReport(Report report) async {
    final token = await _getAuthToken();
    if (token == null) {
      return {'success': false, 'message': 'No authentication token found'};
    }

    final reportData = {
      'shelterCode': report.shelterCode,
      'majorTaskId': report.majorTask,
      'subTaskIds': report.subTasks,
      'comment': report.comment,
      'photoPaths': report.photoPaths,
      'photoCaptions': report.photoCaptions,
      'gps': '',
    };

    try {
      final response = await http.post(
        Uri.parse('$baseUrl/api/reports'),
        headers: {'Content-Type': 'application/json', 'x-auth-token': token},
        body: jsonEncode(reportData),
      );

      if (response.statusCode == 201) {
        final responseData = jsonDecode(response.body);
        return {
          'success': true,
          'message': responseData['message'],
          'submissionId': responseData['submissionId'],
        };
      }

      final dynamic parsed =
          response.body.isNotEmpty ? jsonDecode(response.body) : null;
      final String message =
          (parsed is Map &&
                  (parsed['message'] != null || parsed['error'] != null))
              ? (parsed['message'] ?? parsed['error']).toString()
              : 'HTTP ${response.statusCode}';
      return {
        'success': false,
        'message': message,
        'status': response.statusCode,
      };
    } catch (e) {
      return {'success': false, 'message': e.toString()};
    }
  }

  Future<Map<String, dynamic>> sendReportMap(
    Map<String, dynamic> reportData,
  ) async {
    final token = await _getAuthToken();
    if (token == null) {
      return {'success': false, 'message': 'No authentication token found'};
    }

    try {
      final response = await http.post(
        Uri.parse('$baseUrl/api/reports'),
        headers: {
          'Content-Type': 'application/json; charset=UTF-8',
          'x-auth-token': token,
        },
        body: jsonEncode(reportData),
      );

      if (response.statusCode == 201) {
        final responseData = jsonDecode(response.body);
        return {
          'success': true,
          'message': responseData['message'],
          'submissionId': responseData['submissionId'],
        };
      }

      final dynamic parsed =
          response.body.isNotEmpty ? jsonDecode(response.body) : null;
      final String message =
          (parsed is Map &&
                  (parsed['message'] != null || parsed['error'] != null))
              ? (parsed['message'] ?? parsed['error']).toString()
              : (response.body.isNotEmpty
                  ? response.body
                  : 'HTTP ${response.statusCode}');
      return {
        'success': false,
        'message': message,
        'status': response.statusCode,
      };
    } catch (e) {
      return {'success': false, 'message': e.toString()};
    }
  }

  Future<List<Map<String, dynamic>>> getReports() async {
    try {
      final token = await _getAuthToken();
      if (token == null) {
        throw Exception('No authentication token found');
      }

      final response = await http.get(
        Uri.parse('$baseUrl/api/reports'),
        headers: {'x-auth-token': token},
      );

      if (response.statusCode == 200) {
        final List<dynamic> reportsData = jsonDecode(response.body);
        return reportsData
            .map((report) => report as Map<String, dynamic>)
            .toList();
      } else {
        final errorData = jsonDecode(response.body);
        throw Exception(errorData['error'] ?? 'Failed to fetch reports');
      }
    } catch (e) {
      throw Exception('Failed to fetch reports: ${e.toString()}');
    }
  }
}
