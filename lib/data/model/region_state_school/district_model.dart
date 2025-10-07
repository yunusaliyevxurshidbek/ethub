class DistrictModel {
  final int id;
  final String name;
  final String code;
  final int region_id;
  final String region_name;

  DistrictModel({
    required this.id,
    required this.name,
    required this.region_id,
    required this.region_name,
    required this.code,
});

  factory DistrictModel.fromJson(Map<String, dynamic> json) {
    return DistrictModel(
      id: json["id"] ?? 0,
      name: json["name"] ?? "",
      code: json["code"] ?? "",
      region_id: json["region_id"] ?? 0,
      region_name: json["region_name"] ?? "",
    );
  }

  List<Object?> get props => [id, name, code, region_id, region_name];
}