
class CityModel {
  final int? id;
  final String name;
  final String adminName;
  final String country;
  final double latitude;
  final double longitude;
  final bool isFavorite;

  CityModel({
    this.id,
    required this.name,
    required this.adminName,
    this.country = 'Pakistan',
    required this.latitude,
    required this.longitude,
    this.isFavorite = false,
  });

  // Convert JSON into CityModel
  factory CityModel.fromJson(Map<String, dynamic> json) {
    return CityModel(
      id: json['id'],
      name: json['name'] ?? '',
      adminName: json['adminName'] ?? '',
      country: json['country'] ?? 'Pakistan',
      latitude: (json['latitude'] as num).toDouble(),
      longitude: (json['longitude'] as num).toDouble(),
      isFavorite: json['isFavorite'] == 1 ||
          json['isFavorite'] == true,
    );
  }

  // Convert CityModel into JSON
  Map<String, dynamic> toJson() {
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

  // Create updated copy of city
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
}
