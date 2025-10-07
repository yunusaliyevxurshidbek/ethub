import 'dart:ui';
import 'package:ethub/core/constants/app_colors.dart';
import 'package:ethub/core/utils/my_shared_preferences.dart';
import 'package:ethub/data/model/profile/profile_first_part_model.dart';
import 'package:ethub/presentation/bloc/get_user_profile_details/user_profile_bloc.dart';
import 'package:ethub/presentation/bloc/theme/theme_cubit.dart';
import 'package:ethub/presentation/screens/profile/screens/logout/logout_sheet.dart';
import 'package:ethub/presentation/screens/profile/screens/personal_details/profile_shimmer_effect.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../data/db/real/profile_first_part.dart';
import '../../../data/db/real/profile_second_part.dart';


class Profile extends StatefulWidget {
  const Profile({super.key});

  @override
  State<Profile> createState() => _ProfileState();
}

class _ProfileState extends State<Profile> {
  final List<ProfileModel> firstItems = List.from(firstPartItems);
  final List<ProfileModel> secondItems = List.from(secondPartItems);

  @override
  void initState() {
    super.initState();
    context.read<UserProfileBloc>().add(FetchUserProfileDetails());
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<UserProfileBloc, UserProfileState>(
      builder: (context, state) {
        if (state is UserProfileLoading) {
          return const ProfileShimmer();
        } else if (state is UserProfileLoaded) {
          MySharedPreferences.setUserId(state.profile.id.toString());
          return _buildLoadedProfile(state);
        } else if (state is UserProfileError) {
          return _buildErrorState(state);
        }
        return const SizedBox.shrink();
      },
    );
  }

  Widget _buildLoadedProfile(UserProfileLoaded state) {
    return Stack(
      children: [
        SizedBox(
          width: double.infinity,
          height: MediaQuery.of(context).size.height * 0.4.h,
          child: Image.asset("assets/images/profile_bg.jpg", fit: BoxFit.cover),
        ),

        BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 3, sigmaY: 3),
          child: Container(
            width: double.infinity,
            height: MediaQuery.of(context).size.height * 0.4,
            color: Colors.black.withAlpha(40),
          ),
        ),

        Scaffold(
          backgroundColor: Colors.transparent,
          appBar: AppBar(
            backgroundColor: Colors.transparent,
            surfaceTintColor: Colors.transparent,
            automaticallyImplyLeading: false,
            actions: [
              // balance:
              ClipRRect(
                borderRadius: BorderRadius.circular(8.r),
                child: BackdropFilter(
                  filter: ImageFilter.blur(sigmaX: 15, sigmaY: 15),
                  child: Container(
                    padding: EdgeInsets.symmetric(
                      horizontal: 15.w,
                      vertical: 3.h,
                    ),
                    decoration: BoxDecoration(
                      border: Border.all(
                        width: 1,
                        color: context.colors.onPrimary.withAlpha(100),
                      ),
                      borderRadius: BorderRadius.circular(8.r),
                      gradient: LinearGradient(
                        colors: [
                          Colors.green.withAlpha(120),
                          Colors.green.withAlpha(20),
                        ],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomCenter,
                      ),
                    ),
                    child: Text(
                      "${state.profile.wallet.toInt()} coin",
                      style: GoogleFonts.urbanist(
                        fontWeight: FontWeight.w600,
                        color: Color(0xFF8EFFBF),
                        fontSize: 16.sp,
                      ),
                    ),
                  ),
                ),
              ),
              SizedBox(width: 15.w),
            ],
          ),
          body: SingleChildScrollView(
            child: Padding(
              padding: EdgeInsets.symmetric(
                horizontal: 20.w,
                vertical: 16.h,
              ),
              child: Column(
                spacing: 15.h,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Column(
                    spacing: 10.h,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      // profile_picture:
                      Container(
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(
                            width: 8.sp,
                            color: Colors.white.withAlpha(100),
                          ),
                        ),
                        child: CircleAvatar(
                          radius: 60.r,
                          backgroundImage: NetworkImage(state.profile.profile_picture_url),
                        ),
                      ),

                      // name:
                      Text(
                        state.profile.full_name,
                        style: GoogleFonts.urbanist(
                          fontWeight: FontWeight.w700,
                          fontSize: 22.sp,
                          color: context.colors.onPrimary,
                        ),
                      ),

                      // motivational_text_daily:
                      Text(
                        "Work hard in silence. Let your \nsuccess be the noise",
                        style: GoogleFonts.urbanist(
                          fontWeight: FontWeight.w500,
                          fontSize: 18.sp,
                          color: context.colors.onPrimary.withAlpha(180),
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ],
                  ),

                  // first_part:
                  Container(
                    padding: EdgeInsets.all(16.sp),
                    decoration: BoxDecoration(
                      color: context.colors.onPrimary,
                      borderRadius: BorderRadius.circular(12.r),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withAlpha(50),
                          blurRadius: 6,
                          spreadRadius: 2,
                          offset: Offset(0, 0),
                        ),
                      ],
                    ),
                    child: ListView.separated(
                      shrinkWrap: true,
                      physics: NeverScrollableScrollPhysics(),
                      itemCount: firstItems.length,
                      separatorBuilder: (context, index) {
                        return Divider(
                          thickness: 1,
                          color: context.colors.dividerLight,
                        );
                      },
                      itemBuilder: (context, index) {
                        final item = firstItems[index];
                        return Material(
                          color: Colors.transparent,
                          child: GestureDetector(
                            onTap: () {
                              context.push(item.route).then((value) {
                                if (value == true) {
                                  context.read<UserProfileBloc>().add(FetchUserProfileDetails());
                                }
                              });
                            },
                            child: Row(
                              spacing: 10.w,
                              children: [
                                // icon:
                                SvgPicture.asset(
                                  item.icon,
                                  height: 30.h,
                                  width: 30.w,
                                  colorFilter: ColorFilter.mode(
                                    context.colors.grey500,
                                    BlendMode.srcIn,
                                  ),
                                ),

                                // title:
                                Text(
                                  item.title,
                                  style: GoogleFonts.urbanist(
                                    fontWeight: FontWeight.w600,
                                    color: context.colors.greyScale700,
                                    fontSize: 18.sp,
                                  ),
                                ),

                                Spacer(),
                                SvgPicture.asset(
                                  "assets/icons/arrow_right_2.svg",
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
                  ),

                BlocBuilder<ThemeCubit, ThemeMode>(
                  builder: (context, themeMode) {
                    final isDarkModeEnabled = themeMode == ThemeMode.dark;
                    final isSystemMode = themeMode == ThemeMode.system;
                    final subtitle = isSystemMode
                        ? 'Following your device setting'
                        : isDarkModeEnabled
                            ? 'Dark theme enabled'
                            : 'Light theme enabled';

                    return Container(
                      padding: EdgeInsets.symmetric(horizontal: 12.w),
                      decoration: BoxDecoration(
                        color: context.colors.onPrimary,
                        borderRadius: BorderRadius.circular(12.r),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withAlpha(50),
                            blurRadius: 6,
                            spreadRadius: 2,
                            offset: const Offset(0, 0),
                          ),
                        ],
                      ),
                      child: SwitchListTile.adaptive(
                        value: isDarkModeEnabled,
                        onChanged: (value) =>
                            context.read<ThemeCubit>().toggleDarkMode(value),
                        title: Text(
                          'Dark mode',
                          style: GoogleFonts.urbanist(
                            fontWeight: FontWeight.w600,
                            fontSize: 18.sp,
                            color: context.colors.greyScale700,
                          ),
                        ),
                        subtitle: Text(
                          subtitle,
                          style: GoogleFonts.urbanist(
                            fontWeight: FontWeight.w500,
                            fontSize: 14.sp,
                            color: context.colors.grey400,
                          ),
                        ),
                        activeColor: context.colors.primary,
                        secondary: Icon(
                          isDarkModeEnabled
                              ? Icons.dark_mode_rounded
                              : Icons.light_mode_rounded,
                          color: context.colors.greyScale700,
                        ),
                        contentPadding: EdgeInsets.zero,
                      ),
                    );
                  },
                ),

                // second_part:
                Container(
                  margin: EdgeInsets.only(top: 10.h),
                  padding: EdgeInsets.all(16.sp),
                  decoration: BoxDecoration(
                    color: context.colors.onPrimary,
                    borderRadius: BorderRadius.circular(12.r),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withAlpha(50),
                        blurRadius: 6,
                        spreadRadius: 2,
                        offset: Offset(0, 0),
                      ),
                    ],
                  ),
                  child: ListView.separated(
                    shrinkWrap: true,
                    physics: NeverScrollableScrollPhysics(),
                    itemCount: secondPartItems.length,
                    separatorBuilder: (context, index) {
                      return Padding(
                          padding: EdgeInsets.symmetric(vertical: 5.h),
                          child: Divider(
                            thickness: 1,
                            color: context.colors.dividerLight,
                          ),
                        );
                      },
                      itemBuilder: (context, index) {
                        final item = secondPartItems[index];
                        return GestureDetector(
                          onTap: () {
                            if (index != secondItems.length - 1) {
                              context.push(item.route);
                            } else {
                              LogoutBottomSheet.show(context);
                            }
                          },
                          child: Row(
                            spacing: 10.w,
                            children: [
                              // icon:
                              SvgPicture.asset(
                                item.icon,
                                height: 30.h,
                                width: 30.w,
                                colorFilter: ColorFilter.mode(
                                  item.title.toLowerCase() != "logout"
                                      ? context.colors.greyScale700
                                      : context.colors.alert,
                                  BlendMode.srcIn,
                                ),
                              ),

                              // title:
                              Text(
                                item.title,
                                style: GoogleFonts.urbanist(
                                  fontWeight: FontWeight.w600,
                                  color: item.title.toLowerCase() != "logout"
                                      ? context.colors.greyScale700
                                      : context.colors.alert,
                                  fontSize: 18.sp,
                                ),
                              ),

                              Spacer(),
                              if (item.title.toLowerCase() != "logout")
                                SvgPicture.asset(
                                  "assets/icons/arrow_right_2.svg",
                                ),
                            ],
                          ),
                        );
                      },
                    ),
                  ),

                ],
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildErrorState(UserProfileError state) {
    return Stack(
      children: [
        SizedBox(
          width: double.infinity,
          height: MediaQuery.of(context).size.height * 0.4.h,
          child: Image.asset("assets/images/profile_bg.jpg", fit: BoxFit.cover),
        ),
        BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 3, sigmaY: 3),
          child: Container(
            width: double.infinity,
            height: MediaQuery.of(context).size.height * 0.4,
            color: Colors.black.withAlpha(40),
          ),
        ),
        Center(
          child: Text(
            state.error,
            style: GoogleFonts.urbanist(
              color: Colors.white,
              fontSize: 16.sp,
            ),
          ),
        ),
      ],
    );
  }
}


