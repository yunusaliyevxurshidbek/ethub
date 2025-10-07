import 'package:ethub/core/constants/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';

class NewChatButton extends StatelessWidget {
  final VoidCallback onTap;
  const NewChatButton({super.key, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 6.h),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(24.r),
          gradient: LinearGradient(
            colors: [
              context.colors.primary,
              context.colors.primary.withAlpha(180).withRed(180),
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withAlpha(31),
              blurRadius: 6,
              spreadRadius: 2,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        child: Row(
          spacing: 6.w,
          children: [
            SvgPicture.asset(
              "assets/icons/new_chat.svg",
              height: 22.h,
              width: 22.w,
              colorFilter: ColorFilter.mode(
                context.colors.onPrimary,
                BlendMode.srcIn,
              ),
            ),

            Text(
              "New Chat",
              style: GoogleFonts.urbanist(
                fontWeight: FontWeight.w700,
                fontSize: 14.sp,
                color: Colors.white,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
