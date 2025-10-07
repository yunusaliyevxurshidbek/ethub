import 'package:ethub/core/constants/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';


class CustomSearchField extends StatelessWidget {
  final TextEditingController? controller;
  final String hintText;
  final ValueChanged<String>? onChanged;

  const CustomSearchField({
    super.key,
    this.controller,
    required this.hintText,
    this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    final primaryColor = Colors.blue;
    final greyShadeColor = Colors.grey.shade200;
    final grey500Color = Colors.grey.shade500;


    return Container(
      padding: EdgeInsets.only(
        left: 16.w,
        right: 8.w,
      ),
      decoration: BoxDecoration(
        color: greyShadeColor,
        borderRadius: BorderRadius.circular(12.r),
      ),
      child: TextField(
        controller: controller,
        onChanged: onChanged,
        textAlignVertical: TextAlignVertical.center,
        decoration: InputDecoration(
          hintText: hintText,
          hintStyle: GoogleFonts.urbanist(
            fontSize: 16.sp,
            fontWeight: FontWeight.w300,
            color: context.colors.grey500,
          ),
          border: InputBorder.none,
          isCollapsed: true,
          contentPadding: EdgeInsets.symmetric(vertical: 14.h),
          suffixIcon: Padding(
            padding: EdgeInsets.all(12.w),
            child: SvgPicture.asset(
              "assets/icons/search.svg",
              width: 25.w,
              height: 25.w,
              colorFilter: ColorFilter.mode(
                context.colors.greyScale600,
                BlendMode.srcIn,
              ),
            ),
          ),
        ),
      ),
    );
  }
}