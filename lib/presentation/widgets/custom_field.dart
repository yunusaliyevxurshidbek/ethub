import 'package:ethub/core/constants/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

class CustomField extends StatefulWidget {
  final String title;
  final Color color;
  final bool isCircular;
  final TextEditingController controller;

  const CustomField({
    super.key,
    required this.title,
    required this.color,
    required this.isCircular,
    required this.controller,
  });

  @override
  State<CustomField> createState() => _CustomFieldState();
}

class _CustomFieldState extends State<CustomField> {
  late FocusNode _focusNode;

  @override
  void initState() {
    super.initState();
    _focusNode = FocusNode();
    _focusNode.addListener(() {
      setState(() {});
    });
  }

  @override
  void dispose() {
    _focusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isFocused = _focusNode.hasFocus;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8),
      decoration: BoxDecoration(
        color: widget.color,
        border: isFocused
            ? Border.all(width: 1, color: context.colors.blue)
            : null,
        borderRadius: widget.isCircular
            ? BorderRadius.circular(100)
            : BorderRadius.circular(12.r),
      ),
      child: TextField(
        controller: widget.controller,
        focusNode: _focusNode,
        decoration: InputDecoration(
          contentPadding:  EdgeInsets.symmetric(horizontal: 16.w, vertical: 16),
          border: InputBorder.none,
          hintText: widget.title,
          hintStyle: GoogleFonts.urbanist(
            fontSize: 16.sp,
            color: context.colors.grey500,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }
}

