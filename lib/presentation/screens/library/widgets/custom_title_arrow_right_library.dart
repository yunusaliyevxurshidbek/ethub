import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';

class CustomTitleArrowRightLib extends StatelessWidget {
  final String title;
  final VoidCallback onTap;
  const CustomTitleArrowRightLib({super.key, required this.title, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          // title:
          Text(title, style: GoogleFonts.urbanist(
            fontWeight: FontWeight.w700,
            color: Colors.white.withAlpha(200),
            fontSize: 20.sp,
          ),),

          Icon(Icons.keyboard_arrow_right, color: Colors.white.withAlpha(200))

        ],
      ),
    );
  }
}
