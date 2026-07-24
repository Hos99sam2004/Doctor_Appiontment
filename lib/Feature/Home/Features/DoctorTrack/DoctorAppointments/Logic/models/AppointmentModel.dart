class AppointmentModel {
  final String appointmentId;
  final String patientId;
  final String patientName;
  final String? patientAvatar;
  final String appointmentDate;
  final String appointmentTime;
  final String status;
  final double consultationPrice;

  AppointmentModel({
    required this.appointmentId,
    required this.patientId,
    required this.patientName,
    this.patientAvatar,
    required this.appointmentDate,
    required this.appointmentTime,
    required this.status,
    required this.consultationPrice,
  });

  factory AppointmentModel.fromJson(Map<String, dynamic> json) {
    Map<String, dynamic> profile = {};
    if (json['profiles'] != null && json['profiles'] is Map) {
      profile = json['profiles'] as Map<String, dynamic>;
    }

    return AppointmentModel(
      appointmentId: json['id']?.toString() ?? '',
      patientId: json['patient_id']?.toString() ?? '',
      patientName:
          profile['full_name']?.toString() ??
          json['patient_name']?.toString() ??
          'Patient',
      patientAvatar:
          profile['avatar_url']?.toString() ??
          json['patient_avatar']?.toString(),
      appointmentDate:
          json['appointment_date']?.toString() ??
          json['appointment_time']?.toString()?.split('T')?.first ??
          '',
      appointmentTime: json['appointment_time']?.toString() ?? '',
      status: json['status']?.toString() ?? 'Pending',
      consultationPrice:
          (json['consultation_price'] as num?)?.toDouble() ??
          (json['price'] as num?)?.toDouble() ??
          150.0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': appointmentId,
      'patient_id': patientId,
      'patient_name': patientName,
      'patient_avatar': patientAvatar,
      'appointment_date': appointmentDate,
      'appointment_time': appointmentTime,
      'status': status,
      'consultation_price': consultationPrice,
    };
  }
}
