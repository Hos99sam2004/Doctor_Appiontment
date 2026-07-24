enum NotificationType { appointment, review, prescription, payment, general }

class NotificationModel {
  final String notificationId;
  final String title;
  final String body;
  final NotificationType type;
  final bool isRead;
  final DateTime? createdAt;

  NotificationModel({
    required this.notificationId,
    required this.title,
    required this.body,
    required this.type,
    required this.isRead,
    this.createdAt,
  });

  factory NotificationModel.fromJson(Map<String, dynamic> json) {
    NotificationType parseType(String? t) {
      switch (t?.toLowerCase()) {
        case 'appointment':
          return NotificationType.appointment;
        case 'review':
          return NotificationType.review;
        case 'prescription':
          return NotificationType.prescription;
        case 'payment':
          return NotificationType.payment;
        default:
          return NotificationType.general;
      }
    }

    return NotificationModel(
      notificationId: json['id']?.toString() ?? '',
      title: json['title']?.toString() ?? 'Notification',
      body: json['body']?.toString() ?? '',
      type: parseType(json['type']?.toString()),
      isRead: json['is_read'] as bool? ?? false,
      createdAt: json['created_at'] != null ? DateTime.tryParse(json['created_at'].toString()) : null,
    );
  }

  Map<String, dynamic> toJson() => {
        if (notificationId.isNotEmpty) 'id': notificationId,
        'title': title,
        'body': body,
        'type': type.name,
        'is_read': isRead,
      };

  NotificationModel copyWith({
    String? notificationId,
    String? title,
    String? body,
    NotificationType? type,
    bool? isRead,
    DateTime? createdAt,
  }) {
    return NotificationModel(
      notificationId: notificationId ?? this.notificationId,
      title: title ?? this.title,
      body: body ?? this.body,
      type: type ?? this.type,
      isRead: isRead ?? this.isRead,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
