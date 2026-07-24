import 'package:hossam_templete_for_apps/Feature/Home/Features/DoctorTrack/ElectronicPrescription/Logic/models/PrescriptionMedicineModel.dart';

class PrescriptionModel {
  final String prescriptionId;
  final String appointmentId;
  final String patientId;
  final String doctorId;
  final String? patientName;
  final String? patientAvatar;
  final String? notes;
  final String status;
  final DateTime? createdAt;
  final List<PrescriptionMedicineModel> medicines;

  PrescriptionModel({
    required this.prescriptionId,
    required this.appointmentId,
    required this.patientId,
    required this.doctorId,
    this.patientName,
    this.patientAvatar,
    this.notes,
    required this.status,
    this.createdAt,
    this.medicines = const [],
  });

  factory PrescriptionModel.fromJson(Map<String, dynamic> json) {
    Map<String, dynamic> profile = {};
    if (json['profiles'] is Map) profile = json['profiles'] as Map<String, dynamic>;

    List<PrescriptionMedicineModel> items = [];
    if (json['prescription_items'] is List) {
      items = (json['prescription_items'] as List)
          .map((e) => PrescriptionMedicineModel.fromJson(e as Map<String, dynamic>))
          .toList();
    }

    return PrescriptionModel(
      prescriptionId: json['id']?.toString() ?? '',
      appointmentId: json['appointment_id']?.toString() ?? '',
      patientId: json['patient_id']?.toString() ?? '',
      doctorId: json['doctor_id']?.toString() ?? '',
      patientName: profile['full_name']?.toString() ?? json['patient_name']?.toString(),
      patientAvatar: profile['avatar_url']?.toString(),
      notes: json['notes']?.toString(),
      status: json['status']?.toString() ?? 'active',
      createdAt: json['created_at'] != null ? DateTime.tryParse(json['created_at'].toString()) : null,
      medicines: items,
    );
  }

  Map<String, dynamic> toJson() => {
        if (prescriptionId.isNotEmpty) 'id': prescriptionId,
        'appointment_id': appointmentId,
        'patient_id': patientId,
        'doctor_id': doctorId,
        if (notes != null) 'notes': notes,
        'status': status,
      };

  PrescriptionModel copyWith({
    String? prescriptionId,
    String? appointmentId,
    String? patientId,
    String? doctorId,
    String? patientName,
    String? patientAvatar,
    String? notes,
    String? status,
    DateTime? createdAt,
    List<PrescriptionMedicineModel>? medicines,
  }) {
    return PrescriptionModel(
      prescriptionId: prescriptionId ?? this.prescriptionId,
      appointmentId: appointmentId ?? this.appointmentId,
      patientId: patientId ?? this.patientId,
      doctorId: doctorId ?? this.doctorId,
      patientName: patientName ?? this.patientName,
      patientAvatar: patientAvatar ?? this.patientAvatar,
      notes: notes ?? this.notes,
      status: status ?? this.status,
      createdAt: createdAt ?? this.createdAt,
      medicines: medicines ?? this.medicines,
    );
  }
}
