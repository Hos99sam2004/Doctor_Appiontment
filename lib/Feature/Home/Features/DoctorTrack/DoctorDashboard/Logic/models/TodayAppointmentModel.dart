class TodayAppointmentModel {
  final String appointmentId;
  final String patientName;
  final String? patientAvatar;
  final String appointmentTime;
  final String status;

  const TodayAppointmentModel({
    required this.appointmentId,
    required this.patientName,
    this.patientAvatar,
    required this.appointmentTime,
    required this.status,
  });

  factory TodayAppointmentModel.fromJson(Map<String, dynamic> json) {
    final patientProfile = json['profiles'] as Map<String, dynamic>? ??
        json['patient'] as Map<String, dynamic>? ??
        {};

    return TodayAppointmentModel(
      appointmentId: json['id']?.toString() ?? '',
      patientName: patientProfile['full_name'] as String? ?? 'Patient',
      patientAvatar: patientProfile['avatar_url'] as String?,
      appointmentTime: json['appointment_time'] as String? ??
          json['created_at'] as String? ??
          '00:00 AM',
      status: json['status'] as String? ?? 'Confirmed',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'appointmentId': appointmentId,
      'patientName': patientName,
      'patientAvatar': patientAvatar,
      'appointmentTime': appointmentTime,
      'status': status,
    };
  }
}
