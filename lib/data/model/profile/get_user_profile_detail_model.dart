class GetUserProfileDetailModel {
  final int id;
  final String phone_number;
  final String language;
  final bool is_registered;
  final String full_name;
  final bool is_logged_in;
  final bool is_admin;
  final String date_of_birth;
  final String profile_picture_url;
  final int profile_picture_id;
  final num wallet;
  final int region_id;
  final String region;
  final int district_id;
  final String district;
  final String address;
  final String last_login;
  final String created_datetime;
  final String modified_datetime;

  GetUserProfileDetailModel({
    required this.id,
    required this.region_id,
    required this.modified_datetime,
    required this.created_datetime,
    required this.wallet,
    required this.address,
    required this.language,
    required this.date_of_birth,
    required this.district,
    required this.district_id,
    required this.full_name,
    required this.is_admin,
    required this.is_logged_in,
    required this.is_registered,
    required this.last_login,
    required this.phone_number,
    required this.profile_picture_id,
    required this.profile_picture_url,
    required this.region,
});

  factory GetUserProfileDetailModel.fromJson(Map<String, dynamic> json) {
    return GetUserProfileDetailModel(
      id: json["id"],
      phone_number: json["phone_number"],
      language: json["language"],
      is_registered: json["is_registered"],
      full_name: json["full_name"],
      is_logged_in: json["is_logged_in"],
      is_admin: json["is_admin"],
      date_of_birth: json["date_of_birth"],
      profile_picture_url: json["profile_picture_url"],
      profile_picture_id: json["profile_picture_id"],
      wallet: json["wallet"],
      region_id: json["region_id"],
      region: json["region"],
      district_id: json["district_id"],
      district: json["district"],
      address: json["address"],
      last_login: json["last_login"],
      created_datetime: json["created_datetime"],
      modified_datetime: json["modified_datetime"]
    );
  }
}