// unique_shelter_code_model.dart

class UniqueShelterCode {
  final int? id;
  final String code;
  final double latitude;
  final double longitude;
  final String? createdAt;
  final String? updatedAt;

  UniqueShelterCode({
    this.id,
    required this.code,
    required this.latitude,
    required this.longitude,
    this.createdAt,
    this.updatedAt,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'code': code,
      'latitude': latitude,
      'longitude': longitude,
      'created_at': createdAt,
      'updated_at': updatedAt,
    };
  }

  factory UniqueShelterCode.fromMap(Map<String, dynamic> map) {
    return UniqueShelterCode(
      id:
          map['id'] is int
              ? map['id']
              : int.tryParse(map['id']?.toString() ?? ''),
      code: map['code']?.toString() ?? '',
      latitude: _parseDouble(map['latitude']),
      longitude: _parseDouble(map['longitude']),
      createdAt: map['created_at']?.toString(),
      updatedAt: map['updated_at']?.toString(),
    );
  }

  // Helper method to safely parse double values
  static double _parseDouble(dynamic value) {
    if (value == null) return 0.0;

    if (value is double) return value;
    if (value is int) return value.toDouble();
    if (value is String) {
      return double.tryParse(value) ?? 0.0;
    }

    return 0.0;
  }

  @override
  String toString() =>
      'UniqueShelterCode(id: $id, code: $code, latitude: $latitude, longitude: $longitude)';
}
