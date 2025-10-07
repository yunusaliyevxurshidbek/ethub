class FacultyModel {
  final int id;
  final int facultyId;
  final String facultyName;
  final String description;
  final int facultyImageId;
  final String facultyImageUrl;
  final int grantPlaces;
  final int contractPlaces;
  final String contractPricePerYear;
  final int totalAdmitted;

  FacultyModel({
    required this.id,
    required this.facultyId,
    required this.facultyName,
    required this.description,
    required this.facultyImageId,
    required this.facultyImageUrl,
    required this.grantPlaces,
    required this.contractPlaces,
    required this.contractPricePerYear,
    required this.totalAdmitted,
  });

  factory FacultyModel.fromJson(Map<String, dynamic> json) {
    return FacultyModel(
      id: json['id'] ?? 0,
      facultyId: json['faculty_id'] ?? 0,
      facultyName: json['faculty_name'] ?? '',
      description: json['description'] ?? '',
      facultyImageId: json['faculty_image_id'] ?? 0,
      facultyImageUrl: json['faculty_image_url'] ?? '',
      grantPlaces: json['grant_places'] ?? 0,
      contractPlaces: json['contract_places'] ?? 0,
      contractPricePerYear: json['contract_price_per_year'] ?? '',
      totalAdmitted: json['total_admitted'] ?? 0,
    );
  }
}

class UniversityDetailModel {
  final int id;
  final String name;
  final int countryId;
  final String countryName;
  final String address;
  final String website;
  final String category;
  final bool isAdmission;
  final bool isSubscribed;
  final int order;
  final String description;
  final int totalGrants;
  final int totalContract;
  final String location;
  final List<int> imageIds;
  final List<String> imageUrls;
  final int logoId;
  final String logoUrl;
  final List<FacultyModel> faculties;

  UniversityDetailModel({
    required this.id,
    required this.name,
    required this.countryId,
    required this.countryName,
    required this.address,
    required this.website,
    required this.category,
    required this.isAdmission,
    required this.isSubscribed,
    required this.order,
    required this.description,
    required this.totalGrants,
    required this.totalContract,
    required this.location,
    required this.imageIds,
    required this.imageUrls,
    required this.logoId,
    required this.logoUrl,
    required this.faculties,
  });

  factory UniversityDetailModel.fromJson(Map<String, dynamic> json) {
    return UniversityDetailModel(
      id: json['id'] ?? 0,
      name: json['name'] ?? '',
      countryId: json['country_id'] ?? 0,
      countryName: json['country_name'] ?? '',
      address: json['address'] ?? '',
      website: json['website'] ?? '',
      category: json['category'] ?? '',
      isAdmission: json['is_admission'] ?? false,
      isSubscribed: json['is_subscribed'] ?? false,
      order: json['order'] ?? 0,
      description: json['description'] ?? '',
      totalGrants: json['total_grants'] ?? 0,
      totalContract: json['total_contract'] ?? 0,
      location: json['location'] ?? '',
      imageIds: (json['image_ids'] as List? ?? []).map((e) => e as int).toList(),
      imageUrls: (json['image_urls'] as List? ?? []).map((e) => e as String).toList(),
      logoId: json['logo_id'] ?? 0,
      logoUrl: json['logo_url'] ?? '',
      faculties: (json['faculties'] as List? ?? [])
          .map((e) => FacultyModel.fromJson(e))
          .toList(),
    );
  }
}
