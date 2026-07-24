class PatientBookingModel {
  final String id;
  final String doctorId;
  final String doctorName;
  final String doctorSpecialty;
  final String? doctorAvatar;
  final String appointmentDate;
  final String appointmentTime;
  final String status;
  final double price;
  final String? clinicAddress;
  final DateTime? createdAt;

  PatientBookingModel({
    required this.id,
    required this.doctorId,
    required this.doctorName,
    required this.doctorSpecialty,
    this.doctorAvatar,
    required this.appointmentDate,
    required this.appointmentTime,
    required this.status,
    required this.price,
    this.clinicAddress,
    this.createdAt,
  });

  factory PatientBookingModel.fromJson(Map<String, dynamic> json) {
    Map<String, dynamic> doctor = {};
    if (json['doctors'] is Map) {
      doctor = json['doctors'] as Map<String, dynamic>;
    }

    Map<String, dynamic> profile = {};
    if (doctor['profiles'] is Map) {
      profile = doctor['profiles'] as Map<String, dynamic>;
    }

    Map<String, dynamic> specialty = {};
    if (doctor['specialties'] is Map) {
      specialty = doctor['specialties'] as Map<String, dynamic>;
    }

    return PatientBookingModel(
      id: json['id']?.toString() ?? '',
      doctorId: json['doctor_id']?.toString() ?? '',
      doctorName: profile['full_name']?.toString() ?? json['doctor_name']?.toString() ?? 'Doctor',
      doctorSpecialty: specialty['name']?.toString() ?? json['doctor_specialty']?.toString() ?? 'General',
      doctorAvatar: profile['avatar_url']?.toString() ?? json['doctor_avatar']?.toString(),
      appointmentDate: json['appointment_date']?.toString() ?? '',
      appointmentTime: json['appointment_time']?.toString() ?? json['start_time']?.toString() ?? '',
      status: json['status']?.toString() ?? 'pending',
      price: (json['consultation_price'] as num?)?.toDouble() ?? (doctor['consultation_price'] as num?)?.toDouble() ?? 150.0,
      clinicAddress: json['clinic_address']?.toString() ?? 'Medical Clinic Center',
      createdAt: json['created_at'] != null ? DateTime.tryParse(json['created_at'].toString()) : null,
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'doctor_id': doctorId,
        'doctor_name': doctorName,
        'doctor_specialty': doctorSpecialty,
        'doctor_avatar': doctorAvatar,
        'appointment_date': appointmentDate,
        'appointment_time': appointmentTime,
        'status': status,
        'consultation_price': price,
        'clinic_address': clinicAddress,
        'created_at': createdAt?.toIso8601String(),
      };
}
