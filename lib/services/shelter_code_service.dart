import 'dart:convert';
import 'package:http/http.dart' as http;
import '../utils/constants.dart';
import '../models/unique_shelter_code_model.dart';

class ShelterCodeService {
  final String _base = Constants.uri;

  Future<List<UniqueShelterCode>> fetchAll() async {
    final res = await http.get(Uri.parse('$_base/api/shelter-codes'));
    if (res.statusCode != 200) {
      throw Exception('Failed to load shelter codes: ${res.statusCode}');
    }
    final List data = json.decode(res.body);
    return data
        .map((e) => UniqueShelterCode(
              id: e['id'] is int ? e['id'] : int.tryParse(e['id'].toString()),
              code: e['code'],
              latitude: e['latitude'],
              longitude: e['longitude'],
            ))
        .toList();
  }
}
