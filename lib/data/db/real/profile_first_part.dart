import 'package:ethub/data/model/profile/profile_first_part_model.dart';

final List<ProfileModel> firstPartItems = [
  ProfileModel(
    icon: "assets/icons/person.svg",
    title: "Personal details",
    route: "/profile_personal_details"
  ),
  ProfileModel(
      icon: "assets/icons/location.svg",
      title: "My address",
      route: "/profile_my_address"
  ),
];