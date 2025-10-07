import 'package:ethub/core/constants/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';

class CustomTitleArrowRight extends StatelessWidget {
  final String title;
  final VoidCallback onTap;
  const CustomTitleArrowRight({super.key, required this.title, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        spacing: 10.w,
        children: [
          // title:
          Text(title, style: GoogleFonts.urbanist(
            fontWeight: FontWeight.w700,
            color: Color(0xFF14437A),
            fontSize: 25.sp,
          ),),

          SvgPicture.asset(
            height: 30,
              width: 30,
              "assets/icons/arrow_right.svg",
            colorFilter: ColorFilter.mode(
              Color(0xFF14437A),
              BlendMode.srcIn
            ),
          ),
        ],
      ),
    );
  }
}
