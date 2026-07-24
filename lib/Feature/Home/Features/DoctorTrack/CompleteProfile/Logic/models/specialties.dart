class SpecialtyModel {
  final String id;
  final String name;
  final String? description; // علامة استفهام لأنه جاي null في الداتا
  final String? imageUrl;    // علامة استفهام لأنه جاي null في الداتا
  final String createdAt;

  SpecialtyModel({
    required this.id,
    required this.name,
    this.description,
    this.imageUrl,
    required this.createdAt,
  });

  // دالة التحويل من Map (سوبابيز) إلى Model (أوبجكت دارت)
  factory SpecialtyModel.fromJson(Map<String, dynamic> json) {
    return SpecialtyModel(
      id: json['id'] as String,
      name: json['name'] as String,
      description: json['description'] as String?,
      imageUrl: json['image_url'] as String?,
      createdAt: json['created_at'] as String,
    );
  }

  // دالة التحويل من Model إلى Map (لو هترفع أو تعدل داتا)
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'description': description,
      'image_url': imageUrl,
      'created_at': createdAt,
    };
  }
}