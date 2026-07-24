class PrescriptionMedicineModel {
  final String medicineId;
  final String medicineName;
  final String dosage;
  final String frequency;
  final String duration;
  final String? instructions;

  PrescriptionMedicineModel({
    required this.medicineId,
    required this.medicineName,
    required this.dosage,
    required this.frequency,
    required this.duration,
    this.instructions,
  });

  factory PrescriptionMedicineModel.fromJson(Map<String, dynamic> json) {
    return PrescriptionMedicineModel(
      medicineId: json['id']?.toString() ?? '',
      medicineName: json['medicine_name']?.toString() ?? '',
      dosage: json['dosage']?.toString() ?? '',
      frequency: json['frequency']?.toString() ?? '',
      duration: json['duration']?.toString() ?? '',
      instructions: json['instructions']?.toString(),
    );
  }

  Map<String, dynamic> toJson() => {
        if (medicineId.isNotEmpty) 'id': medicineId,
        'medicine_name': medicineName,
        'dosage': dosage,
        'frequency': frequency,
        'duration': duration,
        if (instructions != null) 'instructions': instructions,
      };

  PrescriptionMedicineModel copyWith({
    String? medicineId,
    String? medicineName,
    String? dosage,
    String? frequency,
    String? duration,
    String? instructions,
  }) {
    return PrescriptionMedicineModel(
      medicineId: medicineId ?? this.medicineId,
      medicineName: medicineName ?? this.medicineName,
      dosage: dosage ?? this.dosage,
      frequency: frequency ?? this.frequency,
      duration: duration ?? this.duration,
      instructions: instructions ?? this.instructions,
    );
  }
}
