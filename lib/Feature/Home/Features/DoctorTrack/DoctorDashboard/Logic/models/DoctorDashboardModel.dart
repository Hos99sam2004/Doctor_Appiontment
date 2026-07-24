class DoctorDashboardModel {
  final String doctorName;
  final String? avatarUrl;
  final String specialty;
  final int experienceYears;
  final double consultationPrice;
  final double rating;
  final int totalReviews;
  final int todayAppointments;
  final int upcomingAppointments;
  final int completedAppointments;
  final int notificationsCount;

  const DoctorDashboardModel({
    required this.doctorName,
    this.avatarUrl,
    required this.specialty,
    required this.experienceYears,
    required this.consultationPrice,
    required this.rating,
    required this.totalReviews,
    required this.todayAppointments,
    required this.upcomingAppointments,
    required this.completedAppointments,
    required this.notificationsCount,
  });

  factory DoctorDashboardModel.fromJson(Map<String, dynamic> json) {
    final profile = json['profiles'] as Map<String, dynamic>? ?? {};
    final specialtyObj = json['specialties'] as Map<String, dynamic>? ?? {};

    return DoctorDashboardModel(
      doctorName: profile['full_name'] as String? ?? 'Dr. Unknown',
      avatarUrl: profile['avatar_url'] as String?,
      specialty: specialtyObj['name'] as String? ?? 'General Doctor',
      experienceYears: (json['experience_years'] as num?)?.toInt() ?? 0,
      consultationPrice: (json['consultation_price'] as num?)?.toDouble() ?? 0.0,
      rating: (json['rating'] as num?)?.toDouble() ?? 0.0,
      totalReviews: (json['total_reviews'] as num?)?.toInt() ?? 0,
      todayAppointments: (json['today_appointments'] as num?)?.toInt() ?? 0,
      upcomingAppointments: (json['upcoming_appointments'] as num?)?.toInt() ?? 0,
      completedAppointments: (json['completed_appointments'] as num?)?.toInt() ?? 0,
      notificationsCount: (json['notifications_count'] as num?)?.toInt() ?? 0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'doctorName': doctorName,
      'avatarUrl': avatarUrl,
      'specialty': specialty,
      'experienceYears': experienceYears,
      'consultationPrice': consultationPrice,
      'rating': rating,
      'totalReviews': totalReviews,
      'todayAppointments': todayAppointments,
      'upcomingAppointments': upcomingAppointments,
      'completedAppointments': completedAppointments,
      'notificationsCount': notificationsCount,
    };
  }
}
