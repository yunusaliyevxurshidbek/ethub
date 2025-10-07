class UniversityModel {
  final int id;
  final String name;
  final String address;
  final String website;
  final String category;
  final String description;
  final List<int> imageIds;
  final List<String> imageUrls;
  final int? logoId;
  final String logoUrl;
  final int facultiesCount;

  UniversityModel({
    required this.id,
    required this.name,
    required this.address,
    required this.website,
    required this.category,
    required this.description,
    required this.imageIds,
    required this.imageUrls,
    required this.logoId,
    required this.logoUrl,
    required this.facultiesCount,
});

  factory UniversityModel.fromJson(Map<String, dynamic> json) {
    return UniversityModel(
      id: json['id'] ?? 0,
      name: json['name'] ?? '',
      address: json['address'] ?? '',
      website: json['website'] ?? '',
      category: json['category'] ?? '',
      description: json['description'] ?? '',
      imageIds: (json['image_ids'] as List? ?? []).map((e) => e as int).toList(),
      imageUrls: (json['image_urls'] as List? ?? []).map((e) => e as String).toList(),
      logoId: json['logo_id'] as int?,
      logoUrl: json['logo_url'] ?? '',
      facultiesCount: json['faculties_count'] ?? 0,
    );
  }
}