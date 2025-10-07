import 'package:flutter/material.dart';
import 'dart:io';
import 'package:flutter_node_auth/services/auth_services.dart';
import 'package:flutter_node_auth/screens/dashboard_screen.dart';
import 'package:flutter_node_auth/utils/utils.dart';
import 'photo_gallery_screen.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:flutter_node_auth/services/report_service.dart';
import 'package:flutter_node_auth/utils/constants.dart';

class ReportDetailScreen extends StatelessWidget {
  final Map<String, dynamic> report;

  const ReportDetailScreen({super.key, required this.report});

  Future<void> _sendReport(BuildContext context) async {
    try {
      // Build API-shaped payload: must use IDs for major task and sub tasks
      final authService = AuthService();
      final reportService = ReportService(Constants.uri);

      // Try to read IDs from provided report; if missing, fall back to SharedPreferences
      final prefs = await SharedPreferences.getInstance();

      final String shelterCode =
          (report['shelterCode']?.toString() ??
              prefs.getString('selectedShelterCode') ??
              '');

      final String majorTaskIdRaw =
          (report['majorTaskId']?.toString() ??
              prefs.getString('majorTaskId') ??
              '');

      final List<String> subTaskIdsRaw =
          (report['subTaskIds'] is List
              ? List<String>.from(report['subTaskIds'])
              : (prefs.getStringList('subTaskIds') ?? <String>[]));

      // Normalize: keep only numeric characters for FK IDs
      final String majorTaskId =
          RegExp(r'\d+').stringMatch(majorTaskIdRaw)?.toString() ?? '';
      final List<String> subTaskIds =
          subTaskIdsRaw
              .map((id) => RegExp(r'\d+').stringMatch(id)?.toString() ?? '')
              .where((id) => id.isNotEmpty)
              .toList();

      final List<String> photoPaths =
          (report['photoPaths'] is List)
              ? List<String>.from(report['photoPaths'])
              : <String>[];

      final List<String> photoCaptions =
          (report['photoCaptions'] is List)
              ? List<String>.from(report['photoCaptions'])
              : <String>[];

      final String comment =
          report['comment']?.toString() ??
          (prefs.getString('taskComment') ?? '');

      final payload = {
        'shelterCode': shelterCode,
        'majorTaskId': majorTaskId,
        'subTaskIds': subTaskIds,
        'comment': comment,
        'photoPaths': photoPaths,
        'photoCaptions': photoCaptions,
        'gps': report['gps']?.toString() ?? '',
      };

      final result = await reportService.sendReportMap(payload);
      if (!(result['success'] == true)) {
        throw Exception(result['message'] ?? 'Failed');
      }

      if (context.mounted) {
        showSnackBar(context, 'Report sent successfully!');
        Navigator.pushAndRemoveUntil(
          context,
          MaterialPageRoute(builder: (context) => const DashboardScreen()),
          (route) => false,
        );
      }
    } catch (e) {
      if (context.mounted) {
        showSnackBar(context, 'Failed to send report: ${e.toString()}');
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(report['majorTask']?.toString() ?? 'Report Details'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _buildDetailCard('Shelter Information', [
            _buildDetailRow('Shelter Code', report['shelterCode']),
            _buildDetailRow('GPS', report['gps'] ?? 'Not captured'),
          ]),
          _buildDetailCard('Task Details', [
            _buildDetailRow('Major Task', report['majorTask']),
            _buildDetailRow(
              'Sub Tasks',
              (report['subTasks'] as List<dynamic>?)?.join(', '),
            ),
          ]),
          _buildDetailCard('Comments', [
            _buildDetailRow('Notes', report['comment']),
          ]),
          _buildPhotoSection(context),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _sendReport(context),
        child: const Icon(Icons.send),
      ),
    );
  }

  Widget _buildDetailCard(String title, List<Widget> children) {
    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 16,
                color: Colors.blue,
              ),
            ),
            const Divider(),
            ...children,
          ],
        ),
      ),
    );
  }

  Widget _buildDetailRow(String label, dynamic value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 100,
            child: Text(
              '$label:',
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
          ),
          Expanded(child: Text(value?.toString() ?? 'Not provided')),
        ],
      ),
    );
  }

  Widget _buildPhotoSection(BuildContext context) {
    final photos = report['photoPaths'] as List<dynamic>?;
    final captions = report['photoCaptions'] as List<dynamic>?;

    if (photos == null || photos.isEmpty) {
      return const SizedBox.shrink();
    }

    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Attached Photos',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                    color: Colors.blue,
                  ),
                ),
                Text(
                  '${photos.length} photo${photos.length > 1 ? 's' : ''}',
                  style: TextStyle(fontSize: 12, color: Colors.grey[600]),
                ),
              ],
            ),
            const Divider(),
            ...photos.asMap().entries.map((entry) {
              final index = entry.key;
              final path = entry.value.toString();
              final caption =
                  captions != null && captions.length > index
                      ? captions[index].toString()
                      : '';

              return Padding(
                padding: const EdgeInsets.only(bottom: 16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    GestureDetector(
                      onTap: () => _showPhotoGallery(context, photos, index),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(8),
                        child: Image.file(
                          File(path),
                          width: double.infinity,
                          height: 200,
                          fit: BoxFit.cover,
                          errorBuilder: (context, error, stackTrace) {
                            return Container(
                              width: double.infinity,
                              height: 200,
                              color: Colors.grey[300],
                              child: const Center(
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Icon(
                                      Icons.broken_image,
                                      size: 48,
                                      color: Colors.grey,
                                    ),
                                    SizedBox(height: 8),
                                    Text(
                                      'Failed to load image',
                                      style: TextStyle(color: Colors.grey),
                                    ),
                                  ],
                                ),
                              ),
                            );
                          },
                        ),
                      ),
                    ),
                    if (caption.isNotEmpty) ...[
                      const SizedBox(height: 8),
                      Text(
                        caption,
                        style: const TextStyle(
                          fontStyle: FontStyle.italic,
                          color: Colors.grey,
                        ),
                      ),
                    ],
                  ],
                ),
              );
            }),
          ],
        ),
      ),
    );
  }

  void _showPhotoGallery(
    BuildContext context,
    List<dynamic> photos,
    int initialIndex,
  ) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder:
            (context) => PhotoGalleryScreen(
              photos: photos,
              initialIndex: initialIndex,
              captions: report['photoCaptions'] as List<dynamic>?,
            ),
      ),
    );
  }
}
