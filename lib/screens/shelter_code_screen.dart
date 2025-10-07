import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../models/unique_shelter_code_model.dart';
import '../services/shelter_code_service.dart';
import 'dashboard_screen.dart';

class ShelterCodeScreen extends StatefulWidget {
  const ShelterCodeScreen({Key? key}) : super(key: key);

  @override
  State<ShelterCodeScreen> createState() => _ShelterCodeScreenState();
}

class _ShelterCodeScreenState extends State<ShelterCodeScreen> {
  final _controller = TextEditingController();
  final _service = ShelterCodeService();

  List<UniqueShelterCode> _all = [];
  List<UniqueShelterCode> _filtered = [];

  bool _loading = true;
  String? _error;

  @override
  void initState() {
    super.initState();
    _fetchCodes();
  }

  Future<void> _fetchCodes() async {
    setState(() {
      _loading = true;
      _error = null;
    });
    try {
      _all = await _service.fetchAll();
      _filtered = List.from(_all);
    } catch (e) {
      _error = e.toString();
    }
    setState(() => _loading = false);
  }

  void _onSearch(String q) {
    q = q.trim().toLowerCase();
    setState(
      () =>
          _filtered =
              q.isEmpty
                  ? List.from(_all)
                  : _all
                      .where((c) => c.code.toLowerCase().contains(q))
                      .toList(),
    );
  }

  Future<void> _select(UniqueShelterCode c) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('shelterCode', c.code);
    if (!mounted) return;
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => const DashboardScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(title: const Text('Select Shelter Code')),
      body:
          _loading
              ? const Center(child: CircularProgressIndicator())
              : _error != null
              ? _ErrorView(message: _error!, onRetry: _fetchCodes)
              : Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.all(16),
                    child: TextField(
                      controller: _controller,
                      decoration: const InputDecoration(
                        prefixIcon: Icon(Icons.search),
                        hintText: 'Search shelter code…',
                        border: OutlineInputBorder(),
                      ),
                      onChanged: _onSearch,
                    ),
                  ),
                  Expanded(
                    child:
                        _filtered.isEmpty
                            ? const Center(child: Text('No results'))
                            : ListView.builder(
                              itemCount: _filtered.length,
                              itemBuilder: (_, i) {
                                final code = _filtered[i];
                                return ListTile(
                                  title: Text(
                                    code.code,
                                    style: theme.textTheme.titleMedium,
                                  ),
                                  subtitle: Text(
                                    'Lat: ${code.latitude}, Lon: ${code.longitude}',
                                  ),
                                  onTap: () => _select(code),
                                );
                              },
                            ),
                  ),
                ],
              ),
    );
  }
}

/* ---------- small helper widget for the error state ---------- */

class _ErrorView extends StatelessWidget {
  const _ErrorView({required this.message, required this.onRetry});

  final String message;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) => Center(
    child: Padding(
      padding: const EdgeInsets.all(24),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(Icons.error_outline, size: 64, color: Colors.redAccent),
          const SizedBox(height: 16),
          Text(
            message,
            textAlign: TextAlign.center,
            style: const TextStyle(fontSize: 16),
          ),
          const SizedBox(height: 24),
          ElevatedButton(onPressed: onRetry, child: const Text('Retry')),
        ],
      ),
    ),
  );
}
