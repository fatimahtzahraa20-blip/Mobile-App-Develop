class CityModel {
  final int? id;
  final String name;
  final String adminName;
  final String country;
  final double latitude;
  final double longitude;
  final bool isFavorite;

  const CityModel({
    this.id,
    required this.name,
    required this.adminName,
    required this.country,
    required this.latitude,
    required this.longitude,
    this.isFavorite = false,
  });

  CityModel copyWith({
    int? id,
    String? name,
    String? adminName,
    String? country,
    double? latitude,
    double? longitude,
    bool? isFavorite,
  }) {
    return CityModel(
      id: id ?? this.id,
      name: name ?? this.name,
      adminName: adminName ?? this.adminName,
      country: country ?? this.country,
      latitude: latitude ?? this.latitude,
      longitude: longitude ?? this.longitude,
      isFavorite: isFavorite ?? this.isFavorite,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'adminName': adminName,
      'country': country,
      'latitude': latitude,
      'longitude': longitude,
      'isFavorite': isFavorite ? 1 : 0,
    };
  }

  Map<String, dynamic> toJson() => toMap();

  factory CityModel.fromMap(Map<String, dynamic> map) {
    return CityModel(
      id: map['id'] as int?,
      name: map['name']?.toString() ?? '',
      adminName: map['adminName']?.toString() ??
          map['admin_name']?.toString() ??
          '',
      country: map['country']?.toString() ?? 'Pakistan',
      latitude: (map['latitude'] as num?)?.toDouble() ?? 0.0,
      longitude: (map['longitude'] as num?)?.toDouble() ?? 0.0,
      isFavorite: map['isFavorite'] == 1 ||
          map['isFavorite'] == true ||
          map['is_favorite'] == 1 ||
          map['is_favorite'] == true,
    );
  }

  factory CityModel.fromJson(Map<String, dynamic> map) =>
      CityModel.fromMap(map);
}
