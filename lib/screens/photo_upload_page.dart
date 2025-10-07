import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:io';
import 'package:flutter_node_auth/models/report_model.dart';
import 'package:flutter_node_auth/services/report_storage.dart';
import 'package:flutter_node_auth/services/report_service.dart';
import 'package:flutter_node_auth/utils/constants.dart';
import 'package:flutter_node_auth/screens/send_report_screen.dart';

class PhotoUploadPage extends StatefulWidget {
  const PhotoUploadPage({
    super.key,
    required String taskTitle,
    required List<String> subtasks,
  });

  @override
  State<PhotoUploadPage> createState() => _PhotoUploadPageState();
}

class _PhotoUploadPageState extends State<PhotoUploadPage> {
  final ImagePicker _picker = ImagePicker();
  final List<File> _images = [];
  final List<TextEditingController> _captionControllers = [];
  bool _isSubmitting = false;
  final ReportStorage _reportStorage = ReportStorage();
  final ReportService _reportService = ReportService(Constants.uri);

  Future<void> _addPhoto(ImageSource source) async {
    try {
      final XFile? image = await _picker.pickImage(source: source);
      if (image != null) {
        setState(() {
          _images.add(File(image.path));
          _captionControllers.add(TextEditingController());
        });
      }
    } catch (e) {
      _showError('Error: ${e.toString()}');
    }
  }

  Future<void> _submitAllData() async {
    if (_images.isEmpty) {
      _showError('Please add at least one photo');
      return;
    }

    setState(() => _isSubmitting = true);

    try {
      final prefs = await SharedPreferences.getInstance();
      final report = Report(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        shelterCode: prefs.getString('selectedShelterCode') ?? '',
        majorTask: prefs.getString('majorTaskId') ?? '',
        subTasks: prefs.getStringList('subTaskIds') ?? [],
        comment: prefs.getString('taskComment') ?? '',
        photoPaths: _images.map((img) => img.path).toList(),
        photoCaptions: _captionControllers.map((c) => c.text).toList(),
        timestamp: DateTime.now(),
      );

      final result = await _reportService.sendReport(report);
      if (!result['success']) {
        throw Exception(result['message'] ?? 'Failed to send report');
      }

      // Optionally keep local copy if you want offline history
      await _reportStorage.saveReport(report);
      await _clearLocalData();

      if (mounted) {
        _navigateToReportsList();
        _showSuccess('Report saved successfully!');
      }
    } catch (e) {
      _showError('Failed to save report: ${e.toString()}');
    } finally {
      if (mounted) setState(() => _isSubmitting = false);
    }
  }

  Future<void> _clearLocalData() async {
    final prefs = await SharedPreferences.getInstance();
    await Future.wait([
      prefs.remove('selectedShelterCode'),
      prefs.remove('majorTask'),
      prefs.remove('subTasks'),
      prefs.remove('taskComment'),
    ]);
  }

  void _navigateToReportsList() {
    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(builder: (context) => const SendReportScreen()),
      (route) => false,
    );
  }

  void _showSuccess(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message), backgroundColor: Colors.green),
    );
  }

  void _showError(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message), backgroundColor: Colors.red),
    );
  }

  @override
  void dispose() {
    for (var controller in _captionControllers) {
      controller.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Upload Photos'),
        actions: [
          IconButton(
            icon: const Icon(Icons.check),
            onPressed: _isSubmitting ? null : _submitAllData,
            tooltip: 'Submit Report',
          ),
        ],
      ),
      body: _buildBody(),
    );
  }

  Widget _buildBody() {
    return Stack(
      children: [
        Column(
          children: [
            Expanded(
              child: _images.isEmpty ? _buildEmptyState() : _buildPhotoList(),
            ),
            _buildActionButtons(),
          ],
        ),
        if (_isSubmitting) _buildLoadingOverlay(),
      ],
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(Icons.photo_library, size: 64, color: Colors.grey),
          const SizedBox(height: 16),
          Text(
            'No photos added yet',
            style: Theme.of(
              context,
            ).textTheme.titleMedium?.copyWith(color: Colors.grey),
          ),
        ],
      ),
    );
  }

  Widget _buildPhotoList() {
    return ListView.builder(
      itemCount: _images.length,
      itemBuilder: (context, index) {
        return Card(
          margin: const EdgeInsets.all(8),
          child: Column(
            children: [
              Stack(
                alignment: Alignment.topRight,
                children: [
                  Image.file(
                    _images[index],
                    width: double.infinity,
                    height: 200,
                    fit: BoxFit.cover,
                  ),
                  IconButton(
                    icon: const Icon(Icons.close, color: Colors.red),
                    onPressed: _isSubmitting ? null : () => _removePhoto(index),
                  ),
                ],
              ),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: TextField(
                  controller: _captionControllers[index],
                  decoration: InputDecoration(
                    hintText: 'Caption for Photo ${index + 1}',
                    border: const OutlineInputBorder(),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  void _removePhoto(int index) {
    setState(() {
      _images.removeAt(index);
      _captionControllers[index].dispose();
      _captionControllers.removeAt(index);
    });
  }

  Widget _buildActionButtons() {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          ElevatedButton.icon(
            icon: const Icon(Icons.camera_alt),
            label: const Text('Camera'),
            onPressed:
                _isSubmitting ? null : () => _addPhoto(ImageSource.camera),
          ),
          ElevatedButton.icon(
            icon: const Icon(Icons.photo_library),
            label: const Text('Gallery'),
            onPressed:
                _isSubmitting ? null : () => _addPhoto(ImageSource.gallery),
          ),
        ],
      ),
    );
  }

  Widget _buildLoadingOverlay() {
    return Container(
      color: Colors.black.withOpacity(0.5),
      child: const Center(child: CircularProgressIndicator()),
    );
  }
}
