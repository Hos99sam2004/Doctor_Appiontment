class AppointmentDetailsModel {
  final String appointmentId;
  final String patientId;
  final String patientName;
  final String? patientAvatar;
  final String? patientPhone;
  final String? patientGender;
  final int? patientAge;
  final String appointmentDate;
  final String appointmentTime;
  final String status;
  final double consultationPrice;
  final String? clinicAddress;
  final String? medicalNotes;
  final DateTime? createdAt;

  AppointmentDetailsModel({
    required this.appointmentId,
    required this.patientId,
    required this.patientName,
    this.patientAvatar,
    this.patientPhone,
    this.patientGender,
    this.patientAge,
    required this.appointmentDate,
    required this.appointmentTime,
    required this.status,
    required this.consultationPrice,
    this.clinicAddress,
    this.medicalNotes,
    this.createdAt,
  });

  factory AppointmentDetailsModel.fromJson(Map<String, dynamic> json) {
    Map<String, dynamic> profile = {};
    if (json['profiles'] != null && json['profiles'] is Map) {
      profile = json['profiles'] as Map<String, dynamic>;
    }

    Map<String, dynamic> clinic = {};
    if (json['doctor_clinics'] != null && json['doctor_clinics'] is Map) {
      clinic = json['doctor_clinics'] as Map<String, dynamic>;
    }

    return AppointmentDetailsModel(
      appointmentId: json['id']?.toString() ?? '',
      patientId: json['patient_id']?.toString() ?? '',
      patientName: profile['full_name']?.toString() ??
          json['patient_name']?.toString() ??
          'Patient',
      patientAvatar: profile['avatar_url']?.toString() ??
          json['patient_avatar']?.toString(),
      patientPhone: profile['phone']?.toString() ?? json['patient_phone']?.toString(),
      patientGender: profile['gender']?.toString(),
      patientAge: (profile['age'] as num?)?.toInt(),
      appointmentDate: json['appointment_date']?.toString() ??
          json['appointment_time']?.toString()?.split('T')?.first ??
          '',
      appointmentTime: json['appointment_time']?.toString() ?? '',
      status: json['status']?.toString() ?? 'Pending',
      consultationPrice:
          (json['consultation_price'] as num?)?.toDouble() ?? 150.0,
      clinicAddress: clinic['address']?.toString() ?? json['clinic_address']?.toString(),
      medicalNotes: json['notes']?.toString() ?? json['medical_notes']?.toString() ?? 'No medical notes provided.',
      createdAt: json['created_at'] != null
          ? DateTime.tryParse(json['created_at'].toString())
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': appointmentId,
      'patient_id': patientId,
      'patient_name': patientName,
      'patient_avatar': patientAvatar,
      'patient_phone': patientPhone,
      'appointment_date': appointmentDate,
      'appointment_time': appointmentTime,
      'status': status,
      'consultation_price': consultationPrice,
      'clinic_address': clinicAddress,
      'notes': medicalNotes,
    };
  }
}
