class AvailableSlotModel {
  final String time;
  final bool isBooked;
  final String dayOfWeek;

  AvailableSlotModel({
    required this.time,
    required this.isBooked,
    required this.dayOfWeek,
  });

  factory AvailableSlotModel.fromJson(Map<String, dynamic> json) {
    return AvailableSlotModel(
      time: json['time']?.toString() ?? '',
      isBooked: json['is_booked'] as bool? ?? false,
      dayOfWeek: json['day_of_week']?.toString() ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'time': time,
      'is_booked': isBooked,
      'day_of_week': dayOfWeek,
    };
  }
}
