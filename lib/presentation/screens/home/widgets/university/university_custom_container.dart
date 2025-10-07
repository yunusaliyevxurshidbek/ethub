import 'package:ethub/core/constants/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'dart:ui' as ui;
import 'package:google_fonts/google_fonts.dart';

class UniversityCustomContainer extends StatelessWidget {
  final String backgroundImage;
  final String university_short;
  final String university_name;
  final String logo;
  final VoidCallback onTap;
  const UniversityCustomContainer({
    super.key,
    required this.backgroundImage,
    required this.university_short,
    required this.university_name,
    required this.logo, required this.onTap
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: MediaQuery.of(context).size.width * 0.8,
        height: 160.h,
        decoration: BoxDecoration(
          color: context.colors.onPrimary,
          borderRadius: BorderRadius.circular(16.r),
        ),
        child: Row(
          children: [
            Expanded(
              flex: 3,
              child: ClipRRect(
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(16.r),
                  bottomLeft: Radius.circular(16.r),
                ),
                child: Stack(
                  children: [
                    Positioned.fill(
                      child: ImageFiltered(
                        imageFilter: ui.ImageFilter.blur(
                          sigmaX: 1.5,
                          sigmaY: 1.5,
                        ),
                        child: Image.network(
                          backgroundImage,
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),

                    Positioned.fill(
                      child: Container(
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            begin: Alignment.centerLeft,
                            end: Alignment.centerRight,
                            colors: [
                              Colors.black.withAlpha(150),
                              Colors.black.withAlpha(50),
                            ],
                          ),
                        ),
                      ),
                    ),

                    Padding(
                      padding: const EdgeInsets.all(16.0),
                      child: Column(
                        spacing: 5.sp,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                              university_short,
                              style: GoogleFonts.urbanist(
                                  fontWeight: FontWeight.w700,
                                  color: context.colors.onPrimary,
                                  fontSize: 25.sp
                              )
                          ),

                          Expanded(
                            child: Text(
                                university_name,
                                maxLines: 3,
                                overflow: TextOverflow.ellipsis,
                                style: GoogleFonts.urbanist(
                                    fontWeight: FontWeight.w500,
                                    color: context.colors.onPrimary,
                                    fontSize: 15.sp
                                )
                            ),
                          ),

                          // more_button:
                          InkWell(
                            onTap: () {},
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.end,
                              spacing: 8.sp,
                              children: [
                                Text(
                                  'Batafsil',
                                  style: TextStyle(color: Colors.white),
                                ),
                                SvgPicture.asset("assets/icons/more.svg"),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),

            Expanded(
              flex: 1,
              child: Container(
                decoration: BoxDecoration(
                  color: Color(0xFF003DA5),
                  borderRadius: BorderRadius.only(
                    topRight: Radius.circular(16.r),
                    bottomRight: Radius.circular(16.r),
                  ),
                ),
                child: Center(
                  child: Image.network(
                    logo,
                    width: 70.w,
                    height: 70.h,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
