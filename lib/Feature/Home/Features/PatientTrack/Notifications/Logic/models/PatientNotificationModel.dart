class PatientNotificationModel {
  final String id;
  final String title;
  final String body;
  final bool isRead;
  final String createdAt;

  PatientNotificationModel({
    required this.id,
    required this.title,
    required this.body,
    required this.isRead,
    required this.createdAt,
  });

  factory PatientNotificationModel.fromJson(Map<String, dynamic> json) {
    return PatientNotificationModel(
      id: json['id']?.toString() ?? '',
      title: json['title']?.toString() ?? 'Notification',
      body: json['message']?.toString() ?? json['body']?.toString() ?? '',
      isRead: json['is_read'] as bool? ?? false,
      createdAt: json['created_at']?.toString() ?? '',
    );
  }
}
