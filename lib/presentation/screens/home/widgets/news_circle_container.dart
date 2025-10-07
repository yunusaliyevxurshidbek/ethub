import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class NewsCircleContainerResponsive extends StatelessWidget {
  final String image;

  const NewsCircleContainerResponsive({super.key, required this.image});

  @override
  Widget build(BuildContext context) {
    final double size = 70.w;

    return Container(
      width: size,
      height: size,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(size / 2),
        child: Stack(
          children: [
            Positioned.fill(
              child: BackdropFilter(
                filter: ImageFilter.blur(sigmaX: 15, sigmaY: 15),
                child: Container(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomCenter,
                      colors: [
                        Colors.white.withAlpha(150),
                        Colors.white.withAlpha(25),
                      ],
                    ),
                  ),
                ),
              ),
            ),
            Padding(
              padding: EdgeInsets.all(5.w),
              child: CircleAvatar(
                radius: (size - 10.w) / 2,
                backgroundImage: AssetImage(image),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
