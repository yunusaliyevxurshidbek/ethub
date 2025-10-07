import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

class CustomButton extends StatelessWidget {
  final String title;
  final Color color;
  final Color textColor;
  final VoidCallback onTap;
  final bool isCircular;
  const CustomButton({super.key, required this.title, required this.onTap, required this.color, required this.textColor, required this.isCircular});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: color,
          borderRadius: isCircular
            ? BorderRadius.circular(100)
            : BorderRadius.circular(12.r),
        ),
        child: Center(
          child: Text(title,style: GoogleFonts.urbanist(
            fontWeight: FontWeight.w700,
            color: textColor,
            fontSize: 16.sp,
          ),),
        ),
      ),
    );
  }
}
