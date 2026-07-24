class MedicalRecordModel {
  final String recordId;
  final String doctorId;
  final String patientId;
  final String? appointmentId;
  final String? patientName;
  final String? patientAvatar;
  final String? diagnosis;
  final String? symptoms;
  final String? treatmentPlan;
  final String? notes;
  final DateTime? createdAt;

  MedicalRecordModel({
    required this.recordId,
    required this.doctorId,
    required this.patientId,
    this.appointmentId,
    this.patientName,
    this.patientAvatar,
    this.diagnosis,
    this.symptoms,
    this.treatmentPlan,
    this.notes,
    this.createdAt,
  });

  factory MedicalRecordModel.fromJson(Map<String, dynamic> json) {
    Map<String, dynamic> profile = {};
    if (json['profiles'] is Map) profile = json['profiles'] as Map<String, dynamic>;

    return MedicalRecordModel(
      recordId: json['id']?.toString() ?? '',
      doctorId: json['doctor_id']?.toString() ?? '',
      patientId: json['patient_id']?.toString() ?? '',
      appointmentId: json['appointment_id']?.toString(),
      patientName: profile['full_name']?.toString() ?? json['patient_name']?.toString(),
      patientAvatar: profile['avatar_url']?.toString(),
      diagnosis: json['diagnosis']?.toString(),
      symptoms: json['symptoms']?.toString(),
      treatmentPlan: json['treatment_plan']?.toString(),
      notes: json['notes']?.toString(),
      createdAt: json['created_at'] != null ? DateTime.tryParse(json['created_at'].toString()) : null,
    );
  }

  Map<String, dynamic> toJson() => {
    if (recordId.isNotEmpty) 'id': recordId,
    'doctor_id': doctorId,
    'patient_id': patientId,
    if (appointmentId != null) 'appointment_id': appointmentId,
    if (diagnosis != null) 'diagnosis': diagnosis,
    if (symptoms != null) 'symptoms': symptoms,
    if (treatmentPlan != null) 'treatment_plan': treatmentPlan,
    if (notes != null) 'notes': notes,
  };

  MedicalRecordModel copyWith({
    String? recordId,
    String? doctorId,
    String? patientId,
    String? appointmentId,
    String? patientName,
    String? patientAvatar,
    String? diagnosis,
    String? symptoms,
    String? treatmentPlan,
    String? notes,
    DateTime? createdAt,
  }) => MedicalRecordModel(
    recordId: recordId ?? this.recordId,
    doctorId: doctorId ?? this.doctorId,
    patientId: patientId ?? this.patientId,
    appointmentId: appointmentId ?? this.appointmentId,
    patientName: patientName ?? this.patientName,
    patientAvatar: patientAvatar ?? this.patientAvatar,
    diagnosis: diagnosis ?? this.diagnosis,
    symptoms: symptoms ?? this.symptoms,
    treatmentPlan: treatmentPlan ?? this.treatmentPlan,
    notes: notes ?? this.notes,
    createdAt: createdAt ?? this.createdAt,
  );
}
