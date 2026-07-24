class DoctorProfileModel {
  final String userId;
  final String doctorId;
  final String fullName;
  final String? email;
  final String? phone;
  final String? avatarUrl;
  final String? role;
  final bool profileCompleted;
  final String? specialtyId;
  final String? specialtyName;
  final String? licenseNumber;
  final int? experienceYears;
  final double? consultationPrice;
  final String? about;
  final String status;
  final double rating;
  final int totalReviews;
  final int totalAppointments;
  final int completedAppointments;
  final DateTime? createdAt;

  DoctorProfileModel({
    required this.userId,
    required this.doctorId,
    required this.fullName,
    this.email,
    this.phone,
    this.avatarUrl,
    this.role,
    this.profileCompleted = false,
    this.specialtyId,
    this.specialtyName,
    this.licenseNumber,
    this.experienceYears,
    this.consultationPrice,
    this.about,
    required this.status,
    this.rating = 0.0,
    this.totalReviews = 0,
    this.totalAppointments = 0,
    this.completedAppointments = 0,
    this.createdAt,
  });

  factory DoctorProfileModel.fromJson(Map<String, dynamic> json) {
    final profile = json['profiles'] is Map
        ? json['profiles'] as Map<String, dynamic>
        : <String, dynamic>{};
    final specialty = json['specialties'] is Map
        ? json['specialties'] as Map<String, dynamic>
        : <String, dynamic>{};

    return DoctorProfileModel(
      userId: profile['id']?.toString() ?? json['user_id']?.toString() ?? '',
      doctorId: json['id']?.toString() ?? '',
      fullName: profile['full_name']?.toString() ?? 'Doctor',
      email: profile['email']?.toString(),
      phone: profile['phone']?.toString(),
      avatarUrl: profile['avatar_url']?.toString(),
      role: profile['role']?.toString(),
      profileCompleted: profile['profile_completed'] as bool? ?? false,
      specialtyId: json['specialty_id']?.toString(),
      specialtyName:
          specialty['name']?.toString() ?? json['specialty_name']?.toString(),
      licenseNumber: json['license_number']?.toString(),
      experienceYears: (json['experience_years'] as num?)?.toInt(),
      consultationPrice: (json['consultation_price'] as num?)?.toDouble(),
      about: json['about']?.toString(),
      status: json['status']?.toString() ?? 'pending',
      rating: (json['rating'] as num?)?.toDouble() ?? 0.0,
      totalReviews: (json['total_reviews'] as num?)?.toInt() ?? 0,
      totalAppointments: (json['total_appointments'] as num?)?.toInt() ?? 0,
      completedAppointments:
          (json['completed_appointments'] as num?)?.toInt() ?? 0,
      createdAt: json['created_at'] != null
          ? DateTime.tryParse(json['created_at'].toString())
          : null,
    );
  }

  Map<String, dynamic> toDoctorJson() => {
    if (licenseNumber != null) 'license_number': licenseNumber,
    if (experienceYears != null) 'experience_years': experienceYears,
    if (consultationPrice != null) 'consultation_price': consultationPrice,
    if (about != null) 'about': about,
    'updated_at': DateTime.now().toIso8601String(),
  };

  Map<String, dynamic> toProfileJson() => {
    if (fullName.isNotEmpty) 'full_name': fullName,
    if (phone != null) 'phone': phone,
    if (avatarUrl != null) 'avatar_url': avatarUrl,
    'updated_at': DateTime.now().toIso8601String(),
  };

  DoctorProfileModel copyWith({
    String? userId,
    String? doctorId,
    String? fullName,
    String? email,
    String? phone,
    String? avatarUrl,
    String? role,
    bool? profileCompleted,
    String? specialtyId,
    String? specialtyName,
    String? licenseNumber,
    int? experienceYears,
    double? consultationPrice,
    String? about,
    String? status,
    double? rating,
    int? totalReviews,
    int? totalAppointments,
    int? completedAppointments,
    DateTime? createdAt,
  }) {
    return DoctorProfileModel(
      userId: userId ?? this.userId,
      doctorId: doctorId ?? this.doctorId,
      fullName: fullName ?? this.fullName,
      email: email ?? this.email,
      phone: phone ?? this.phone,
      avatarUrl: avatarUrl ?? this.avatarUrl,
      role: role ?? this.role,
      profileCompleted: profileCompleted ?? this.profileCompleted,
      specialtyId: specialtyId ?? this.specialtyId,
      specialtyName: specialtyName ?? this.specialtyName,
      licenseNumber: licenseNumber ?? this.licenseNumber,
      experienceYears: experienceYears ?? this.experienceYears,
      consultationPrice: consultationPrice ?? this.consultationPrice,
      about: about ?? this.about,
      status: status ?? this.status,
      rating: rating ?? this.rating,
      totalReviews: totalReviews ?? this.totalReviews,
      totalAppointments: totalAppointments ?? this.totalAppointments,
      completedAppointments:
          completedAppointments ?? this.completedAppointments,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
