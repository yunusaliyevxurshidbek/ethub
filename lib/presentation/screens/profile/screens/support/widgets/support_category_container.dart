import 'package:ethub/core/constants/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

class SupportCategoryContainer extends StatefulWidget {
  final String title;
  final bool isSelected;
  final VoidCallback onTap;

  const SupportCategoryContainer({
    super.key,
    required this.title,
    required this.isSelected,
    required this.onTap
  });

  @override
  State<SupportCategoryContainer> createState() => _SupportCategoryContainerState();
}

class _SupportCategoryContainerState extends State<SupportCategoryContainer> {
  bool _isPressed = false;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        HapticFeedback.lightImpact();
        widget.onTap();
      },
      onTapDown: (details) {
        setState(() {
          _isPressed = true;
        });
      },
      onTapUp: (details) {
        setState(() {
          _isPressed = false;
        });
      },
      onTapCancel: () {
        setState(() {
          _isPressed = false;
        });
      },
      child: AnimatedScale(
        scale: _isPressed ? 0.95 : 1.0,
        duration: const Duration(milliseconds: 100),
        curve: Curves.easeInOut,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          curve: Curves.easeInOut,
          decoration: BoxDecoration(
            color: widget.isSelected
                ? context.colors.primary
                : context.colors.onPrimary,
            border: Border.all(
              width: widget.isSelected ? 2 : 1,
              color: widget.isSelected
                  ? Colors.transparent
                  : context.colors.primary,
            ),
            borderRadius: BorderRadius.circular(16.r),
            boxShadow: widget.isSelected
                ? [
              BoxShadow(
                color: context.colors.primary.withOpacity(0.25),
                blurRadius: 6,
                offset: const Offset(0, 3),
              )
            ]
                : null,
          ),
          child: Center(
            child: AnimatedDefaultTextStyle(
              duration: const Duration(milliseconds: 200),
              style: GoogleFonts.urbanist(
                fontWeight: widget.isSelected ? FontWeight.w800 : FontWeight.w700,
                color: widget.isSelected
                    ? context.colors.onPrimary
                    : context.colors.primary,
                fontSize: widget.isSelected ? 21.sp : 20.sp,
              ),
              child: Text(widget.title),
            ),
          ),
        ),
      ),
    );
  }
}