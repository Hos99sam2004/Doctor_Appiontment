class ReviewModel {
  final String reviewId;
  final String patientId;
  final String? patientName;
  final String? patientAvatar;
  final double rating;
  final String? comment;
  final DateTime? createdAt;

  ReviewModel({
    required this.reviewId,
    required this.patientId,
    this.patientName,
    this.patientAvatar,
    required this.rating,
    this.comment,
    this.createdAt,
  });

  factory ReviewModel.fromJson(Map<String, dynamic> json) {
    Map<String, dynamic> profile = {};
    if (json['profiles'] is Map) profile = json['profiles'] as Map<String, dynamic>;

    return ReviewModel(
      reviewId: json['id']?.toString() ?? '',
      patientId: json['patient_id']?.toString() ?? '',
      patientName: profile['full_name']?.toString() ?? json['patient_name']?.toString() ?? 'Anonymous',
      patientAvatar: profile['avatar_url']?.toString(),
      rating: (json['rating'] as num?)?.toDouble() ?? 5.0,
      comment: json['comment']?.toString(),
      createdAt: json['created_at'] != null ? DateTime.tryParse(json['created_at'].toString()) : null,
    );
  }
}
