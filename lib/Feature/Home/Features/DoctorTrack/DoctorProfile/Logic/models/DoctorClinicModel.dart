class DoctorClinicModel {
  final String clinicId;
  final String? clinicName;
  final String? address;
  final String? city;
  final String? clinicPhone;
  final double? latitude;
  final double? longitude;

  DoctorClinicModel({
    required this.clinicId,
    this.clinicName,
    this.address,
    this.city,
    this.clinicPhone,
    this.latitude,
    this.longitude,
  });

  factory DoctorClinicModel.fromJson(Map<String, dynamic> json) {
    return DoctorClinicModel(
      clinicId: json['id']?.toString() ?? '',
      clinicName: json['clinic_name']?.toString(),
      address: json['address']?.toString(),
      city: json['city']?.toString(),
      clinicPhone: json['clinic_phone']?.toString(),
      latitude: (json['latitude'] as num?)?.toDouble(),
      longitude: (json['longitude'] as num?)?.toDouble(),
    );
  }

  Map<String, dynamic> toJson() => {
        if (clinicId.isNotEmpty) 'id': clinicId,
        if (clinicName != null) 'clinic_name': clinicName,
        if (address != null) 'address': address,
        if (city != null) 'city': city,
        if (clinicPhone != null) 'clinic_phone': clinicPhone,
        if (latitude != null) 'latitude': latitude,
        if (longitude != null) 'longitude': longitude,
        'updated_at': DateTime.now().toIso8601String(),
      };

  DoctorClinicModel copyWith({
    String? clinicId,
    String? clinicName,
    String? address,
    String? city,
    String? clinicPhone,
    double? latitude,
    double? longitude,
  }) {
    return DoctorClinicModel(
      clinicId: clinicId ?? this.clinicId,
      clinicName: clinicName ?? this.clinicName,
      address: address ?? this.address,
      city: city ?? this.city,
      clinicPhone: clinicPhone ?? this.clinicPhone,
      latitude: latitude ?? this.latitude,
      longitude: longitude ?? this.longitude,
    );
  }
}
