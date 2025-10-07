class Region {
  final int id;
  final String name;
  final String code;
  final int? country_id;

  Region({
    required this.id,
    required this.name,
    required this.code,
    this.country_id,
});

  factory Region.fromJson(Map<String, dynamic> json) {
    return Region(
      id: json["id"] ?? 0,
      name: json["name"] ?? "",
      code: json["code"] ?? "",
      country_id: json["country_id"] ?? 0,
    );
  }

  List<Object?> get props => [id, name, code, country_id];
}