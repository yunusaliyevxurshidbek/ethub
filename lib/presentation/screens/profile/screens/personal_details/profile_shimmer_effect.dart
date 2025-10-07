import 'package:ethub/core/constants/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'dart:ui';
import '../../../../../data/db/real/profile_first_part.dart';
import '../../../../../data/db/real/profile_second_part.dart';
import '../../../../../data/model/profile/profile_first_part_model.dart';

class ProfileShimmer extends StatefulWidget {
  const ProfileShimmer({super.key});

  @override
  State<ProfileShimmer> createState() => _ProfileShimmerState();
}

class _ProfileShimmerState extends State<ProfileShimmer> with SingleTickerProviderStateMixin {
  final List<ProfileModel> firstItems = List.from(firstPartItems);
  final List<ProfileModel> secondItems = List.from(secondPartItems);
  late AnimationController _shimmerController;
  late Animation<double> _shimmerAnimation;

  @override
  void initState() {
    super.initState();
    _shimmerController = AnimationController(
      duration: const Duration(milliseconds: 1500),
      vsync: this,
    );
    _shimmerAnimation = Tween<double>(
      begin: -1.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _shimmerController,
      curve: Curves.easeInOutSine,
    ));
    _shimmerController.repeat();
  }

  @override
  void dispose() {
    _shimmerController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _shimmerAnimation,
      builder: (context, child) {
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

            // Shimmer Content
            Scaffold(
              backgroundColor: Colors.transparent,
              appBar: AppBar(
                automaticallyImplyLeading: false,
                backgroundColor: Colors.transparent,
                surfaceTintColor: Colors.transparent,
                actions: [
                  // Balance shimmer
                  _buildShimmerContainer(
                    width: 100.w,
                    height: 35.h,
                    borderRadius: 8.r,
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
                          // Profile picture shimmer
                          _buildShimmerAvatar(),

                          // Name shimmer
                          _buildShimmerContainer(
                            width: 200.w,
                            height: 28.h,
                            borderRadius: 4.r,
                          ),

                          // Motivational text shimmer
                          Column(
                            spacing: 8.h,
                            children: [
                              _buildShimmerContainer(
                                width: 280.w,
                                height: 20.h,
                                borderRadius: 4.r,
                              ),
                              _buildShimmerContainer(
                                width: 200.w,
                                height: 20.h,
                                borderRadius: 4.r,
                              ),
                            ],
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
                                  context.push("/profile_personal_details");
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
                            return Row(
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
      },
    );
  }

  Widget _buildShimmerContainer({
    required double width,
    required double height,
    required double borderRadius,
  }) {
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(borderRadius),
        gradient: LinearGradient(
          begin: Alignment.centerLeft,
          end: Alignment.centerRight,
          stops: [
            _shimmerAnimation.value - 0.3,
            _shimmerAnimation.value,
            _shimmerAnimation.value + 0.3,
          ].map((e) => e.clamp(0.0, 1.0)).toList(),
          colors: [
            Colors.white.withAlpha(50),
            Colors.white.withAlpha(100),
            Colors.white.withAlpha(50),
          ],
        ),
      ),
    );
  }

  Widget _buildShimmerAvatar() {
    return Container(
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(
          width: 8.sp,
          color: Colors.white.withAlpha(120),
        ),
      ),
      child: Container(
        width: 120.r,
        height: 120.r,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          gradient: LinearGradient(
            begin: Alignment.centerLeft,
            end: Alignment.centerRight,
            stops: [
              _shimmerAnimation.value - 0.3,
              _shimmerAnimation.value,
              _shimmerAnimation.value + 0.3,
            ].map((e) => e.clamp(0.0, 1.0)).toList(),
            colors: [
              Colors.white.withAlpha(50),
              Colors.white.withAlpha(100),
              Colors.white.withAlpha(50),
            ],
          ),
        ),
      ),
    );
  }
}