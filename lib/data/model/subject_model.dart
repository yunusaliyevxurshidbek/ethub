class SubjectModel {
  final int id;
  final String name;
  final String description;
  final int? image_id;
  final String? image_url;

  SubjectModel({
    required this.id,
    required this.name,
    required this.description,
    this.image_id,
    this.image_url,
  });

  factory SubjectModel.fromJson(Map<String, dynamic> json) {
    return SubjectModel(
      id: json["id"] ?? 0,
      name: json["name"] ?? "",
      description: json["description"] ?? "",
      image_id: json["image_id"],
      image_url: json["image_url"],
    );
  }
}