import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter/material.dart';
import 'package:flutter_node_auth/services/local_storage.dart';
import 'package:flutter_node_auth/services/report_service.dart';
import 'package:flutter_node_auth/utils/constants.dart';
import 'package:flutter_node_auth/models/report_model.dart';

class SyncManager {
  final LocalStorage _storage = LocalStorage();
  final ReportService _api = ReportService(Constants.uri);

  Future<void> syncPendingReports() async {
    final connectivity = await Connectivity().checkConnectivity();
    if (connectivity == ConnectivityResult.none) return;

    final pending = await _storage.getPendingReports();
    for (int i = 0; i < pending.length; i++) {
      try {
        final report = pending[i];
        final result = await _api.sendReport(
          Report(
            id: report['id'] ?? '',
            shelterCode: report['shelterCode'] ?? '',
            majorTask: report['majorTask'] ?? '',
            subTasks: List<String>.from(report['subTasks'] ?? []),
            comment: report['comment'] ?? '',
            photoPaths: List<String>.from(report['photoPaths'] ?? []),
            photoCaptions: List<String>.from(report['photoCaptions'] ?? []),
            timestamp: DateTime.now(),
          ),
        );

        if (result['success']) await _storage.removePendingReport(i);
      } catch (e) {
        debugPrint('Failed to sync report $i: $e');
      }
    }
  }
}
