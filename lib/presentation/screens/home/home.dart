import 'dart:ui';
import 'package:ethub/core/constants/app_colors.dart';
import 'package:ethub/core/services/log_service.dart';
import 'package:ethub/main.dart';
import 'package:ethub/presentation/screens/home/widgets/custom_title_arrow_right.dart';
import 'package:ethub/presentation/screens/home/widgets/news_circle_container.dart';
import 'package:ethub/presentation/screens/home/widgets/subject/subjects.dart';
import 'package:ethub/presentation/screens/home/widgets/subject_books/subject_books.dart';
import 'package:ethub/presentation/screens/home/widgets/tests/test_types.dart';
import 'package:ethub/presentation/screens/home/widgets/university/university_list_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:shimmer/shimmer.dart';
import '../../bloc/get_user_profile_details/user_profile_bloc.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {

  @override
  void initState() {
    super.initState();
    Future.delayed(Duration(seconds: 3), () {
      context.read<UserProfileBloc>().add(FetchUserProfileDetails());
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: context.colors.onPrimary,
      body: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          spacing: 12.sp,
          children: [
            // app_bar:
            Container(
              width: double.infinity,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.only(
                    bottomRight: Radius.circular(15.r),
                    bottomLeft: Radius.circular(15.r)
                ),
                // bg_image:
                image: DecorationImage(
                  image: AssetImage(
                    "assets/images/home_appbar_cropped.png",
                  ),
                  fit: BoxFit.cover,
                  alignment: Alignment.center,
                ),
              ),
              child: Padding(
                padding:  EdgeInsets.symmetric(horizontal: 20.w, vertical: 16.h),
                child: Column(
                  spacing: 20.sp,
                  mainAxisSize: MainAxisSize.min,
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    // app_bar:
                    Padding(
                      padding:  EdgeInsets.only(top: 20.h),
                      child: Row(
                        spacing: 10,
                        children: [
                          // app_bar_coin:
                          Image.asset(
                            "assets/images/coin.png",
                            height: 35.h,
                            width: 35.w,
                          ),
        
                          // balance:
                          BlocBuilder<UserProfileBloc, UserProfileState>(
                            builder: (context, state) {
                              if (state is UserProfileLoading) {
                                return _shimmerBalanceChip();
                              } else if (state is UserProfileLoaded) {
                                LogService.i("Profile Data Fetched: ${state.profile}");
                                return ClipRRect(
                                  borderRadius: BorderRadius.circular(8.r),
                                  child: BackdropFilter(
                                    filter: ImageFilter.blur(sigmaX: 15, sigmaY: 15),
                                    child: Container(
                                      padding: EdgeInsets.symmetric(horizontal: 15.w, vertical: 3.h),
                                      decoration: BoxDecoration(
                                        border: Border.all(width: 1, color: context.colors.onPrimary.withAlpha(100)),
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
                                );
                              }
                              return const SizedBox.shrink();
                            },
                          ),


                          // notification_button:
                          Spacer(),
                          InkWell(
                            onTap: () {},
                            child: Container(
                              padding: EdgeInsets.all(8.sp),
                              decoration: BoxDecoration(
                                  color: context.colors.onPrimary.withAlpha(50),
                                  shape: BoxShape.circle
                              ),
                              child: SvgPicture.asset(
                                "assets/icons/notification.svg",
                              ),
                            ),
                          )
                        ],
                      ),
                    ),
        
                    // news:
                    SizedBox(
                      height: 70.w,
                      child: ListView.separated(
                        scrollDirection: Axis.horizontal,
                        itemCount: 7,
                        separatorBuilder: (context, index) {
                          return SizedBox(width: 15.w);
                        },
                        itemBuilder: (context, index) {
                          return NewsCircleContainerResponsive(
                              image: "assets/images/user_${index + 1}.jpg"
                          );
                        },
                      ),
                    ),
        
                    // search_field:
                    ClipRRect(
                      borderRadius: BorderRadius.circular(12.r),
                      child: BackdropFilter(
                        filter: ImageFilter.blur(sigmaX: 15,sigmaY: 15),
                        child: Container(
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(12.r),
                            gradient: LinearGradient(
                              begin: Alignment.topLeft,
                              end: Alignment.topCenter,
                              colors: [
                                Colors.grey.withAlpha(60),
                                Colors.grey.withAlpha(60)
                              ],
                            ),
                          ),
                          child: TextField(
                            style: GoogleFonts.urbanist(
                              fontSize: 16.sp,
                              color: context.colors.onPrimary,
                              fontWeight: FontWeight.w500,
                            ),
                            decoration: InputDecoration(
                              border: InputBorder.none,
                              prefixIcon: Padding(
                                padding: EdgeInsets.all(12.sp),
                                child: SvgPicture.asset(
                                  "assets/icons/search.svg",
                                  width: 20,
                                  height: 20,
                                  colorFilter: ColorFilter.mode(
                                    context.colors.onPrimary.withAlpha(200),
                                    BlendMode.srcIn,
                                  ),
                                ),
                              ),
                              prefixIconConstraints: BoxConstraints(
                                minWidth: 45.w,
                                minHeight: 45.h,
                              ),
                              hintText: "search...",
                              hintStyle: GoogleFonts.urbanist(
                                  fontSize: 15.sp,
                                  color: context.colors.onPrimary.withAlpha(180),
                                  fontWeight: FontWeight.w400
                              ),
                              counterText: "",
                              focusedBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(12),
                                borderSide: BorderSide(color: context.colors.grey500, width: 1),
                              ),
                            ),
                            maxLength: 30,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),

            // body_part:
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 20.w,vertical: 16.h),
              child: Column(
                spacing: 20.h,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
        
                  // test_types:
                  TestTypes(),
        
                  // universities:
                  Column(
                    spacing: 12.sp,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      CustomTitleArrowRight(
                        title: "Universities",
                        onTap: () {
                          tabNotifier.value = 2;
                        },
                      ),
                      UniversityListScreen(),
                    ],
                  ),
        
                  // subjects:
                  Column(
                    spacing: 12.h,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      CustomTitleArrowRight(
                        title: "Subjects",
                        onTap: () {},
                      ),
                      Subjects(),
                    ],
                  ),

                  //subjec_books:
                  Column(
                    spacing: 12.sp,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      CustomTitleArrowRight(
                        title: "Books",
                        onTap: () {
                          tabNotifier.value = 3;
                        },
                      ),
                      SubjectBooks(),
                    ],
                  ),
                ],
              ),
            ),
        
          ],
        ),
      ),
    );
  }
  Widget _shimmerBalanceChip() {
    return Shimmer.fromColors(
      baseColor: Colors.grey.shade700.withAlpha(150),
      highlightColor: Colors.grey.shade500.withAlpha(180),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(8.r),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 15, sigmaY: 15),
          child: Container(
            padding: EdgeInsets.symmetric(horizontal: 15.w, vertical: 6.h),
            decoration: BoxDecoration(
              border: Border.all(
                width: 1,
                color: Colors.white.withAlpha(60),
              ),
              borderRadius: BorderRadius.circular(8.r),
              gradient: LinearGradient(
                colors: [
                  Colors.grey.shade800.withAlpha(102),
                  Colors.grey.shade600.withAlpha(60),
                ],
                begin: Alignment.topLeft,
                end: Alignment.bottomCenter,
              ),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 16.w,
                  height: 16.w,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(4.r),
                  ),
                ),
                SizedBox(width: 8.w),
                Container(
                  width: 60.w,
                  height: 14.h,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(4.r),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

}


