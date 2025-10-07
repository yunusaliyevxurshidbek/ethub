import 'package:ethub/core/constants/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:google_fonts/google_fonts.dart';

class UniversityContainer extends StatelessWidget {
  final String logo;
  final String name;
  final VoidCallback onTap;
  const UniversityContainer({
    super.key,
    required this.logo,
    required this.name, required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.all(16.sp),
        decoration: BoxDecoration(
          color: context.colors.greyShade,
          borderRadius: BorderRadius.circular(12.r),
        ),
        child: Row(
          spacing: 10.w,
          children: [
            // logo:
            Image.network(
                logo,
                height: 50.h,
                width: 50.w,
                fit: BoxFit.cover
            ),

            // name:
            Expanded(
              child: Text(
                name,
                style: GoogleFonts.urbanist(
                  fontWeight: FontWeight.w700,
                  color: context.colors.scrim,
                ),
              ),
            ),

            SvgPicture.asset("assets/icons/arrow_right.svg"),
          ],
        ),
      ),
    );
  }
}