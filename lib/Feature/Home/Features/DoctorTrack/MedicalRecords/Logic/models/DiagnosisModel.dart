class DiagnosisModel {
  final String diagnosis;
  final String? symptoms;
  final String? treatmentPlan;
  final String? notes;

  DiagnosisModel({
    required this.diagnosis,
    this.symptoms,
    this.treatmentPlan,
    this.notes,
  });
}

class VitalSignsModel {
  final String? bloodPressure;
  final String? heartRate;
  final String? temperature;
  final String? weight;
  final String? height;
  final String? oxygenSaturation;

  VitalSignsModel({
    this.bloodPressure,
    this.heartRate,
    this.temperature,
    this.weight,
    this.height,
    this.oxygenSaturation,
  });

  Map<String, dynamic> toJson() => {
    if (bloodPressure != null) 'blood_pressure': bloodPressure,
    if (heartRate != null) 'heart_rate': heartRate,
    if (temperature != null) 'temperature': temperature,
    if (weight != null) 'weight': weight,
    if (height != null) 'height': height,
    if (oxygenSaturation != null) 'oxygen_saturation': oxygenSaturation,
  };
}
