class PatientDetailsModel {
  final String patientId;
  final String fullName;
  final String? avatarUrl;
  final String? phone;
  final String? email;
  final String? lastVisit;
  final int appointmentsCount;
  final int completedAppointments;
  final int cancelledAppointments;
  final int medicalRecordsCount;

  PatientDetailsModel({
    required this.patientId,
    required this.fullName,
    this.avatarUrl,
    this.phone,
    this.email,
    this.lastVisit,
    required this.appointmentsCount,
    required this.completedAppointments,
    required this.cancelledAppointments,
    required this.medicalRecordsCount,
  });

  factory PatientDetailsModel.fromJson(Map<String, dynamic> json) {
    return PatientDetailsModel(
      patientId: json['id']?.toString() ?? '',
      fullName: json['full_name']?.toString() ?? 'Unknown Patient',
      avatarUrl: json['avatar_url']?.toString(),
      phone: json['phone']?.toString(),
      email: json['email']?.toString(),
      lastVisit: json['last_visit']?.toString(),
      appointmentsCount: (json['appointments_count'] as num?)?.toInt() ?? 0,
      completedAppointments:
          (json['completed_appointments'] as num?)?.toInt() ?? 0,
      cancelledAppointments:
          (json['cancelled_appointments'] as num?)?.toInt() ?? 0,
      medicalRecordsCount:
          (json['medical_records_count'] as num?)?.toInt() ?? 0,
    );
  }
}
