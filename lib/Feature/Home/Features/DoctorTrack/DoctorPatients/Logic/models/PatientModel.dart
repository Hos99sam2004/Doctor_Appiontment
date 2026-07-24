class PatientModel {
  final String patientId;
  final String fullName;
  final String? avatarUrl;
  final String? phone;
  final String? lastVisit;
  final int appointmentsCount;

  PatientModel({
    required this.patientId,
    required this.fullName,
    this.avatarUrl,
    this.phone,
    this.lastVisit,
    required this.appointmentsCount,
  });

  factory PatientModel.fromJson(Map<String, dynamic> json) {
    return PatientModel(
      patientId: json['id']?.toString() ?? '',
      fullName: json['full_name']?.toString() ?? 'Unknown Patient',
      avatarUrl: json['avatar_url']?.toString(),
      phone: json['phone']?.toString(),
      lastVisit: json['last_visit']?.toString(),
      appointmentsCount: (json['appointments_count'] as num?)?.toInt() ?? 0,
    );
  }
}
