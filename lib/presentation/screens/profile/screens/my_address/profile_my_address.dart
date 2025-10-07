import 'package:ethub/core/constants/app_colors.dart';
import 'package:ethub/presentation/bloc/get_user_profile_details/user_profile_bloc.dart';
import 'package:ethub/presentation/bloc/update_user_profile/update_address/update_user_address_bloc.dart';
import 'package:ethub/presentation/widgets/custom_arrow_icon.dart';
import 'package:ethub/presentation/widgets/custom_button.dart';
import 'package:ethub/presentation/widgets/custom_field.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:shimmer/shimmer.dart';
import '../../../../../core/services/log_service.dart';
import '../../../../bloc/get_districts/districts_bloc.dart';
import '../../../../bloc/get_districts/districts_event.dart';
import '../../../../bloc/get_districts/districts_state.dart';
import '../../../../bloc/get_regions/region_bloc.dart';
import '../../../../bloc/get_regions/region_state.dart';
import '../../../../widgets/custom_snacbar.dart';
import 'animted_custom_dropdown_value.dart';

class ProfileMyAddress extends StatefulWidget {
  const ProfileMyAddress({super.key});

  @override
  State<ProfileMyAddress> createState() => _ProfileMyAddressState();
}

class _ProfileMyAddressState extends State<ProfileMyAddress> {
  final TextEditingController targetController = TextEditingController();

  int? _selectedRegionId;
  int? _selectedDistrictId;
  bool _districtsRequested = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final us = context
          .read<UserProfileBloc>()
          .state;
      if (us is UserProfileLoaded && !_districtsRequested) {
        _districtsRequested = true;
        _selectedRegionId = us.profile.region_id;
        _selectedDistrictId = us.profile.district_id;
        context.read<DistrictsBloc>().add(LoadDistricts(us.profile.region_id));
        if (targetController.text.isEmpty) {
          targetController.text = us.profile.address;
        }
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: true,
      backgroundColor: context.colors.onPrimary,
      appBar: AppBar(
        backgroundColor: context.colors.onPrimary,
        surfaceTintColor: context.colors.onPrimary,
        title: Text(
          "My Address",
          style: GoogleFonts.urbanist(
            fontWeight: FontWeight.w700,
            color: context.colors.scrim,
            fontSize: 25.sp,
          ),
        ),
        centerTitle: true,
        leading: Padding(
          padding: EdgeInsets.all(10),
          child: CustomArrowIcon(
            icon: "assets/icons/arrow_left.svg",
            onTap: () => context.pop(context),
          ),
        ),
      ),
      body: BlocListener<UserProfileBloc, UserProfileState>(
        listener: (context, state) {
          if (state is UserProfileLoaded && !_districtsRequested) {
            _districtsRequested = true;
            _selectedRegionId = state.profile.region_id;
            _selectedDistrictId = state.profile.district_id;
            context.read<DistrictsBloc>().add(
              LoadDistricts(state.profile.region_id),
            );
            if (targetController.text.isEmpty) {
              targetController.text = state.profile.address;
            }
          }
        },
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 15.h),
          child: BlocBuilder<UserProfileBloc, UserProfileState>(
            builder: (context, userState) {
              if (userState is! UserProfileLoaded)
                return const SizedBox.shrink();
              final profile = userState.profile;

              _selectedRegionId ??= profile.region_id;
              _selectedDistrictId ??= profile.district_id;

              return Column(
                mainAxisSize: MainAxisSize.min,
                spacing: 30.h,
                children: [
                  // region:
                  Column(
                    spacing: 8.h,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Your Region",
                        style: GoogleFonts.urbanist(
                          fontWeight: FontWeight.w600,
                          color: context.colors.greyScale700,
                          fontSize: 18.sp,
                        ),
                      ),

                      BlocBuilder<RegionBloc, RegionState>(
                        builder: (context, regionState) {
                          if (regionState is! RegionLoaded) {
                            return _loadingEffect(context);
                          }
                          final regions = regionState.regions;
                          if (regions.isEmpty) {
                            return AnimatedCustomDropdownValue(
                              hintText: "Region",
                              options: const [],
                              value: null,
                              onChanged: (_) {},
                            );
                          }

                          final regionValueName = (() {
                            try {
                              return regions
                                  .firstWhere((r) => r.id == _selectedRegionId)
                                  .name;
                            } catch (_) {
                              return regions.first.name;
                            }
                          })();

                          return AnimatedCustomDropdownValue(
                            hintText: "Region",
                            options: regions.map((e) => e.name).toList(),
                            value: regionValueName,
                            onChanged: (regionName) {
                              final region = regions.firstWhere(
                                    (r) => r.name == regionName,
                              );
                              setState(() {
                                _selectedRegionId = region.id;
                                _selectedDistrictId = null;
                              });
                              context.read<DistrictsBloc>().add(
                                LoadDistricts(region.id),);
                            },
                          );
                        },
                      ),
                    ],
                  ),

                  // state:
                  Column(
                    spacing: 8.h,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Your State",
                        style: GoogleFonts.urbanist(
                          fontWeight: FontWeight.w600,
                          color: context.colors.greyScale700,
                          fontSize: 18.sp,
                        ),
                      ),
                      BlocBuilder<DistrictsBloc, DistrictState>(
                        builder: (context, districtState) {
                          if (districtState is DistrictLoading) {
                            return _loadingEffect(context);
                          }
                          if (districtState is! DistrictLoaded) {
                            return const SizedBox.shrink();
                          }

                          final districts = districtState.districts;
                          if (districts.isEmpty) {
                            return AnimatedCustomDropdownValue(
                              hintText: "State",
                              options: const [],
                              value: null,
                              onChanged: (_) {},
                            );
                          }

                          final bool sameRegionAsProfile =
                          (_selectedRegionId == profile.region_id);
                          final districtValueName = (() {
                            if (_selectedDistrictId != null) {
                              final found = districts.where(
                                    (d) => d.id == _selectedDistrictId,
                              );
                              if (found.isNotEmpty) return found.first.name;
                            }
                            if (sameRegionAsProfile) {
                              final found = districts.where(
                                    (d) => d.id == profile.district_id,
                              );
                              if (found.isNotEmpty) return found.first.name;
                            }
                            return districts.first.name;
                          })();

                          return AnimatedCustomDropdownValue(
                            hintText: "State",
                            options: districts.map((e) => e.name).toList(),
                            value: districtValueName,
                            onChanged: (districtName) {
                              final chosen = districts.firstWhere(
                                    (d) => d.name == districtName,
                              );
                              setState(() {
                                _selectedDistrictId = chosen.id;
                              });
                            },
                          );
                        },
                      ),
                    ],
                  ),

                  // address:
                  Column(
                    spacing: 8.h,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Your Address",
                        style: GoogleFonts.urbanist(
                          fontWeight: FontWeight.w600,
                          color: context.colors.greyScale700,
                          fontSize: 18.sp,
                        ),
                      ),
                      CustomField(
                        title: "Address",
                        color: context.colors.greyShade,
                        isCircular: false,
                        controller: targetController,
                      ),
                    ],
                  ),
                ],
              );
            },
          ),
        ),
      ),
      bottomNavigationBar: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          BlocConsumer<UpdateUserAddressBloc, UpdateUserAddressState>(
            listener: (context, state) {
              if (state is UpdateUserAddressSuccess) {
                CustomSnacbar.show(
                  context,
                  text: "All changes saved",
                  isError: false,
                );
                context.read<UserProfileBloc>().add(FetchUserProfileDetails());

              } else if (state is UpdateUserAddressFailure) {
                CustomSnacbar.show(
                  context,
                  text: state.error,
                  isError: true,
                );
              }
            },
            builder: (context, state) {
              return Container(
                padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 16.h),
                color: context.colors.onPrimary,
                child: CustomButton(
                  title: "Save Changes",
                  onTap:  () {
                    LogService.i("Saving region_id=$_selectedRegionId, district_id=$_selectedDistrictId");

                    context.read<UpdateUserAddressBloc>().add(
                        UpdateAddress(
                          region_id: _selectedRegionId,
                          district_id: _selectedDistrictId,
                          address: targetController.text.trim(),
                    ));
                  },
                  color: context.colors.primary,
                  textColor: context.colors.onPrimary,
                  isCircular: false,
                ),
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _loadingEffect(BuildContext context) {
    return Shimmer.fromColors(
      baseColor: Colors.grey.shade300,
      highlightColor: Colors.grey.shade100,
      child: Container(
        padding: EdgeInsets.symmetric(vertical: 12.h),
        width: double.infinity,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12.r),
        ),
        child: Text(""),
      ),
    );
  }
}
