import 'package:flutter/material.dart';
import 'package:flutter_node_auth/screens/report_detail_screen.dart';
import 'package:flutter_node_auth/screens/dashboard_screen.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/report_model.dart';
import '../services/report_storage.dart';
import 'dart:io';

class ReportsListScreen extends StatefulWidget {
  const ReportsListScreen({super.key});

  @override
  State<ReportsListScreen> createState() => _ReportsListScreenState();
}

class _ReportsListScreenState extends State<ReportsListScreen> {
  late Future<List<Report>> _reportsFuture;
  final ReportStorage _storage = ReportStorage();

  @override
  void initState() {
    super.initState();
    _refreshReports();
  }

  void _refreshReports() {
    setState(() {
      _reportsFuture = _storage.getReports();
    });
  }

  Future<void> _prepareAndNavigate(BuildContext context, Report report) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('selectedShelterCode', report.shelterCode);
    await prefs.setStringList('majorTask', [report.majorTask]);
    await prefs.setStringList('subTasks', report.subTasks);
    await prefs.setString('taskComment', report.comment);
    await prefs.setStringList('photoPaths', report.photoPaths);
    await prefs.setStringList('photoCaptions', report.photoCaptions);

    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const DashboardScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Saved Reports')),
      body: FutureBuilder<List<Report>>(
        future: _reportsFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (snapshot.hasError ||
              !snapshot.hasData ||
              snapshot.data!.isEmpty) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.list_alt, size: 50, color: Colors.grey),
                  const SizedBox(height: 16),
                  const Text('No reports saved yet'),
                  TextButton(
                    onPressed: _refreshReports,
                    child: const Text('Refresh'),
                  ),
                ],
              ),
            );
          }

          return ListView.builder(
            itemCount: snapshot.data!.length,
            itemBuilder: (context, index) {
              final report = snapshot.data![index];
              return Card(
                margin: const EdgeInsets.all(8),
                child: ListTile(
                  leading: _buildReportThumbnail(report),
                  title: Text(
                    report.majorTask.isNotEmpty ? report.majorTask : 'No Task',
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                  subtitle: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        report.shelterCode.isNotEmpty
                            ? report.shelterCode
                            : 'No Shelter Code',
                        style: TextStyle(color: Colors.grey[600]),
                      ),
                      if (report.subTasks.isNotEmpty)
                        Text(
                          report.subTasks.join(", "),
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            fontSize: 12,
                            color: Colors.grey[500],
                          ),
                        ),
                      Text(
                        _formatDate(report.timestamp),
                        style: TextStyle(fontSize: 12, color: Colors.grey[500]),
                      ),
                    ],
                  ),
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      IconButton(
                        icon: const Icon(Icons.delete),
                        onPressed: () => _deleteReport(report.id),
                        tooltip: 'Delete report',
                      ),
                      IconButton(
                        icon: const Icon(Icons.send),
                        onPressed: () => _prepareAndNavigate(context, report),
                        tooltip: 'Send report',
                      ),
                    ],
                  ),
                  onTap:
                      () => Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder:
                              (context) =>
                                  ReportDetailScreen(report: report.toMap()),
                        ),
                      ),
                ),
              );
            },
          );
        },
      ),
    );
  }

  Future<void> _deleteReport(String id) async {
    await _storage.deleteReport(id);
    _refreshReports();
  }

  Widget _buildReportThumbnail(Report report) {
    final hasPhotos = report.photoPaths.isNotEmpty;

    return Container(
      width: 50,
      height: 50,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8),
        color: Colors.grey[200],
      ),
      child:
          hasPhotos
              ? ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: Image.file(
                  File(report.photoPaths.first),
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) {
                    return const Center(
                      child: Icon(
                        Icons.broken_image,
                        color: Colors.grey,
                        size: 20,
                      ),
                    );
                  },
                ),
              )
              : const Icon(Icons.description, size: 20, color: Colors.grey),
    );
  }

  String _formatDate(DateTime timestamp) {
    return '${timestamp.day}/${timestamp.month}/${timestamp.year} ${timestamp.hour}:${timestamp.minute.toString().padLeft(2, '0')}';
  }
}
