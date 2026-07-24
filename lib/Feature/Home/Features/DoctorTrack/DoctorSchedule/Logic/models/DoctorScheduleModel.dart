class DoctorScheduleModel {
  final String id;
  final String doctorId;
  final String dayOfWeek;
  final String startTime;
  final String endTime;
  final int slotDuration;
  final bool isAvailable;
  final DateTime? createdAt;

  DoctorScheduleModel({
    required this.id,
    required this.doctorId,
    required this.dayOfWeek,
    required this.startTime,
    required this.endTime,
    required this.slotDuration,
    required this.isAvailable,
    this.createdAt,
  });

  factory DoctorScheduleModel.fromJson(Map<String, dynamic> json) {
    return DoctorScheduleModel(
      id: json['id']?.toString() ?? '',
      doctorId: json['doctor_id']?.toString() ?? '',
      dayOfWeek: json['day_of_week']?.toString() ?? '',
      startTime: json['start_time']?.toString() ?? '09:00',
      endTime: json['end_time']?.toString() ?? '17:00',
      slotDuration: (json['slot_duration'] as num?)?.toInt() ?? 30,
      isAvailable: json['is_available'] as bool? ?? true,
      createdAt: json['created_at'] != null
          ? DateTime.tryParse(json['created_at'].toString())
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      if (id.isNotEmpty) 'id': id,
      'doctor_id': doctorId,
      'day_of_week': dayOfWeek,
      'start_time': startTime,
      'end_time': endTime,
      'slot_duration': slotDuration,
      'is_available': isAvailable,
    };
  }

  DoctorScheduleModel copyWith({
    String? id,
    String? doctorId,
    String? dayOfWeek,
    String? startTime,
    String? endTime,
    int? slotDuration,
    bool? isAvailable,
    DateTime? createdAt,
  }) {
    return DoctorScheduleModel(
      id: id ?? this.id,
      doctorId: doctorId ?? this.doctorId,
      dayOfWeek: dayOfWeek ?? this.dayOfWeek,
      startTime: startTime ?? this.startTime,
      endTime: endTime ?? this.endTime,
      slotDuration: slotDuration ?? this.slotDuration,
      isAvailable: isAvailable ?? this.isAvailable,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
