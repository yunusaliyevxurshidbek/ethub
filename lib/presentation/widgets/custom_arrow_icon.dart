import 'package:ethub/core/constants/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

class CustomArrowIcon extends StatelessWidget {
  final String icon;
  final VoidCallback onTap;
  const CustomArrowIcon({super.key, required this.icon, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(8.r),
      child: Container(
        decoration: BoxDecoration(
          color: context.colors.onPrimary,
          borderRadius: BorderRadius.circular(8.r),
          border: Border.all(width: 1,color: context.colors.primary)
        ),
        child: Center(
          child: SvgPicture.asset(
              icon,
            colorFilter: ColorFilter.mode(
              context.colors.primary,
              BlendMode.srcIn
            ),
          ),
        ),
      ),
    );
  }
}
