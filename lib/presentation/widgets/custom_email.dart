// import 'package:chegirmax/core/constants/app_colors.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:flutter_svg/flutter_svg.dart';
// import 'package:google_fonts/google_fonts.dart';
//
// class CustomEmail extends StatefulWidget {
//   final String title;
//   final String icon;
//   final Color color;
//   final bool isCircular;
//   final bool hasBorder;
//   final Color borderColor;
//   final TextEditingController controller;
//
//   const CustomEmail({
//     super.key,
//     required this.title,
//     required this.color,
//     required this.isCircular,
//     required this.icon,
//     required this.controller,
//     required this.hasBorder,
//     required this.borderColor,
//   });
//
//   @override
//   State<CustomEmail> createState() => _CustomEmailState();
// }
//
// class _CustomEmailState extends State<CustomEmail> {
//   late Color _currentBorderColor;
//
//   @override
//   void initState() {
//     super.initState();
//     _currentBorderColor = widget.borderColor;
//     widget.controller.addListener(_updateBorderColor);
//   }
//
//   @override
//   void didUpdateWidget(covariant CustomEmail oldWidget) {
//     super.didUpdateWidget(oldWidget);
//     if (oldWidget.controller != widget.controller) {
//       oldWidget.controller.removeListener(_updateBorderColor);
//       widget.controller.addListener(_updateBorderColor);
//       _updateBorderColor();
//     }
//   }
//
//   @override
//   void dispose() {
//     widget.controller.removeListener(_updateBorderColor);
//     super.dispose();
//   }
//
//   void _updateBorderColor() {
//     if (!mounted) return;
//
//     final text = widget.controller.text;
//     Color next;
//     if (text.isEmpty) {
//       next = widget.borderColor;
//     } else if (text.endsWith("@gmail.com")) {
//       next = context.colors.primary;
//     } else {
//       next = context.colors.alert;
//     }
//
//     if (next != _currentBorderColor) {
//       setState(() {
//         _currentBorderColor = next;
//       });
//     }
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       padding: EdgeInsets.symmetric(horizontal: 8),
//       decoration: BoxDecoration(
//         color: widget.color,
//         border: widget.hasBorder ? Border.all(width: 2, color: _currentBorderColor) : null,
//         borderRadius: widget.isCircular ? BorderRadius.circular(100) : BorderRadius.circular(12.r),
//       ),
//       child: TextField(
//         controller: widget.controller,
//         decoration: InputDecoration(
//           contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 16),
//           border: InputBorder.none,
//           hintText: widget.title,
//           hintStyle: GoogleFonts.urbanist(
//             fontSize: 15.sp,
//             color: context.colors.grey500,
//             fontWeight: FontWeight.w400,
//           ),
//           prefixIcon: Padding(
//             padding: const EdgeInsets.all(12),
//             child: SvgPicture.asset(
//               widget.icon,
//               colorFilter: ColorFilter.mode(
//                 context.colors.grey500,
//                 BlendMode.srcIn,
//               ),
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }
//
