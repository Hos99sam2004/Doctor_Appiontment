class PatientSpecialtyModel {
  final String id;
  final String name;
  final String? description;
  final String? imageUrl;

  PatientSpecialtyModel({
    required this.id,
    required this.name,
    this.description,
    this.imageUrl,
  });

  factory PatientSpecialtyModel.fromJson(Map<String, dynamic> json) {
    return PatientSpecialtyModel(
      id: json['id']?.toString() ?? '',
      name: json['name']?.toString() ?? '',
      description: json['description']?.toString(),
      imageUrl: json['image_url']?.toString(),
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'description': description,
        'image_url': imageUrl,
      };
}
