import 'package:shared_preferences/shared_preferences.dart';
import '../models/report_model.dart';
import 'dart:convert';

class ReportStorage {
  static const String _reportsKey = 'saved_reports';

  Future<List<Report>> getReports() async {
    final prefs = await SharedPreferences.getInstance();
    final reportsJson = prefs.getStringList(_reportsKey) ?? [];
    return reportsJson.map((json) => Report.fromMap(jsonDecode(json))).toList();
  }

  Future<void> saveReport(Report report) async {
    final prefs = await SharedPreferences.getInstance();
    final reports = await getReports();
    reports.add(report);
    await prefs.setStringList(
      _reportsKey,
      reports.map((r) => jsonEncode(r.toMap())).toList(),
    );
  }

  Future<void> deleteReport(String id) async {
    final prefs = await SharedPreferences.getInstance();
    final reports = await getReports();
    reports.removeWhere((r) => r.id == id);
    await prefs.setStringList(
      _reportsKey,
      reports.map((r) => jsonEncode(r.toMap())).toList(),
    );
  }
}
