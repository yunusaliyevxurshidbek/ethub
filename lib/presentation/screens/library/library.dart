import 'dart:ui';
import 'package:ethub/core/constants/app_colors.dart';
import 'package:ethub/presentation/screens/library/widgets/custom_title_arrow_right_library.dart';
import 'package:ethub/presentation/screens/library/widgets/filters.dart';
import 'package:ethub/presentation/screens/library/widgets/novels.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';

class Library extends StatefulWidget {
  const Library({super.key});

  @override
  State<Library> createState() => _LibraryState();
}

class _LibraryState extends State<Library> {

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Positioned.fill(
          child: Image.asset(
            "assets/images/library_bg_3.jpg",
            fit: BoxFit.cover,
          ),
        ),

        Positioned.fill(
          child: BackdropFilter(
            filter: ImageFilter.blur(
              sigmaX: 3,
              sigmaY: 3,
            ),
            child: Container(
              color: Colors.black.withOpacity(0.2),
            ),
          ),
        ),

        Scaffold(
          backgroundColor: Colors.transparent,
          appBar: AppBar(
            backgroundColor: Colors.transparent,
            surfaceTintColor: Colors.transparent,
            title: Text("Library",style: GoogleFonts.urbanist(
              fontWeight: FontWeight.w700,
              color: context.colors.onPrimary.withAlpha(180),
              fontSize: 25.sp,
            ),),
            centerTitle: true,
            leading: Padding(
              padding: const EdgeInsets.all(10),
              child: InkWell(
                onTap: () {
                  context.go("/splash");
                },
                borderRadius: BorderRadius.circular(8.r),
                child: Container(
                  decoration: BoxDecoration(
                    color: Colors.transparent,
                    borderRadius: BorderRadius.circular(8.r),
                    border: Border.all(width: 1,color: context.colors.onPrimary),
                  ),
                  child: Center(
                    child: SvgPicture.asset(
                      "assets/icons/arrow_left.svg",
                      colorFilter: ColorFilter.mode(
                          context.colors.onPrimary,
                          BlendMode.srcIn
                      ),
                    ),
                  ),
                ),
              ),
            ),
            actions: [
              IconButton(
                onPressed: () {},
                icon: SvgPicture.asset(
                  "assets/icons/heart.svg",
                  height: 35.h,
                  width: 35.w,
                  colorFilter: ColorFilter.mode(
                    context.colors.onPrimary.withAlpha(180),
                    BlendMode.srcIn,
                  ),
                ),
              ),
        
              SizedBox(width: 10.w),
        
            ],
          ),
          body: SingleChildScrollView(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 16.h),
              child: Column(
                spacing: 15.h,
                children: [

                  // search_bar:
                  ClipRRect(
                    borderRadius: BorderRadius.circular(16.r),
                    child: BackdropFilter(
                      filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
                      child: Container(
                        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 10.h),
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.2),
                          borderRadius: BorderRadius.circular(16.r),
                          border: Border.all(color: Colors.white.withOpacity(0.3), width: 1),
                        ),
                        child: Row(
                          children: [
                            Padding(
                              padding: EdgeInsets.only(right: 12.w),
                              child: SvgPicture.asset(
                                "assets/icons/search.svg",
                                width: 22.w,
                                height: 22.w,
                                colorFilter: ColorFilter.mode(
                                  Colors.white.withOpacity(0.8),
                                  BlendMode.srcIn,
                                ),
                              ),
                            ),

                            Expanded(
                              child: TextField(
                                style: GoogleFonts.urbanist(
                                  fontSize: 16.sp,
                                  fontWeight: FontWeight.w500,
                                  color: Colors.white,
                                ),
                                decoration: InputDecoration(
                                  hintText: "What are you looking for?",
                                  hintStyle: GoogleFonts.urbanist(
                                    fontSize: 16.sp,
                                    fontWeight: FontWeight.w400,
                                    color: Colors.white.withOpacity(0.6),
                                  ),
                                  border: InputBorder.none,
                                  contentPadding: EdgeInsets.zero,
                                  isDense: true,
                                ),
                                cursorColor: Colors.white,
                                cursorHeight: 20.h,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),


                  // filters:
                  Filters(),
            
                  // novels:
                  Column(
                    spacing: 10.h,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      CustomTitleArrowRightLib(
                        title: "Novels",
                        onTap: () {},
                      ),
                      SizedBox(
                        height: 260.h,
                          child: Novels()
                      ),
                    ],
                  ),
            
                  // romance:
                  Column(
                    spacing: 10.h,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      CustomTitleArrowRightLib(
                        title: "Romance",
                        onTap: () {},
                      ),
                      SizedBox(
                          height: 260.h,
                          child: Novels()
                      ),
                    ],
                  ),
            
                  // story:
                  Column(
                    spacing: 10.h,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      CustomTitleArrowRightLib(
                        title: "Short Story",
                        onTap: () {},
                      ),
                      SizedBox(
                          height: 260.h,
                          child: Novels()
                      ),
                    ],
                  ),
            
                  // science:
                  Column(
                    spacing: 10.h,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      CustomTitleArrowRightLib(
                        title: "Science Fiction",
                        onTap: () {},
                      ),
                      SizedBox(
                          height: 260.h,
                          child: Novels()
                      ),
                    ],
                  ),
            
                ],
              ),
            ),
          ),
        ),
        
      ],
    );
  }
}
