import 'dart:ui';
import 'package:ethub/presentation/widgets/custom_snacbar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';

class CustomBookContainer extends StatefulWidget {
  final String image;
  final String title;
  final String? author;
  final VoidCallback? onTap;

  const CustomBookContainer({
    super.key,
    required this.image,
    required this.title,
    this.author,
    this.onTap,
  });

  @override
  State<CustomBookContainer> createState() => _CustomBookContainerState();
}


class _CustomBookContainerState extends State<CustomBookContainer> {
  bool isFav = false;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: widget.onTap,
      child: Container(
        width: MediaQuery.of(context).size.width * 0.4.w,
        margin: EdgeInsets.only(bottom: 10),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12.r),

          color: Colors.white.withOpacity(0.3),

          border: Border.all(color: Colors.white.withOpacity(0.2), width: 1),

        ),
        child: Column(
          children: [
            Expanded(
              flex: 6,
              child: ClipRRect(
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(12.r),
                  topRight: Radius.circular(12.r),
                ),
                child: Stack(
                  children: [
                    Container(
                      width: double.infinity,
                      color: Colors.black.withOpacity(0.1),
                      child: ColorFiltered(
                        colorFilter: ColorFilter.mode(
                          Colors.black.withOpacity(0.2),
                          BlendMode.srcATop,
                        ),
                        child: Image.network(
                          widget.image,
                          fit: BoxFit.cover,
                          width: double.infinity,
                          height: double.infinity,
                          loadingBuilder: (context, child, loadingProgress) {
                            if (loadingProgress == null) return child;
                            return Container(
                              alignment: Alignment.center,
                              child: CircularProgressIndicator(
                                strokeWidth: 2,
                                color: Colors.white,
                              ),
                            );
                          },
                          errorBuilder: (context, error, stackTrace) {
                            return Container(
                              alignment: Alignment.center,
                              child: Icon(
                                Icons.book,
                                size: 32.sp,
                                color: Colors.white.withOpacity(0.4),
                              ),
                            );
                          },
                        ),
                      ),
                    ),

                    Positioned(
                      top: 5.h,
                      right: 5.w,
                      child: GestureDetector(
                        onTap: () {
                          if (isFav) {
                            setState(() { isFav = false; });
                            CustomSnacbar.show(context, text: "Removed from Favorites", isError: true);
                          } else {
                            setState(() { isFav = true; });
                            CustomSnacbar.show(context, text: "Added to Favorites", isError: false);
                          }
                        },
                        child: Container(
                          height: 40.h,
                          width: 40.w,
                          padding: EdgeInsets.all(3),
                          decoration: BoxDecoration(
                            color: Colors.black.withOpacity(0.3),
                            shape: BoxShape.circle,
                          ),
                          child: Center(
                            child: SvgPicture.asset(
                              isFav
                                  ? "assets/icons/heart_filled.svg"
                                  : "assets/icons/heart.svg",
                              colorFilter: ColorFilter.mode(
                                Colors.white,
                                BlendMode.srcIn,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),

                    Positioned(
                      bottom: 5.h,
                      right: 2.w,
                      child: GestureDetector(
                        onTap: () {},
                        child: Container(
                          height: 40.h,
                          width: 40.w,
                          padding: EdgeInsets.all(3),
                          child: Center(
                            child: SvgPicture.asset(
                              "assets/icons/download.svg",
                              colorFilter: ColorFilter.mode(
                                Colors.white.withOpacity(0.8),
                                BlendMode.srcIn,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),

            Container(
              width: double.infinity,
              padding: EdgeInsets.all(8.w),
              child: Column(
                spacing: 4.h,
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    widget.title,
                    style: GoogleFonts.urbanist(
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w600,
                      color: Colors.white,
                      height: 1.2,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),

                  Text(
                    widget.author ?? "Abdulla Qahhor",
                    style: GoogleFonts.urbanist(
                      fontSize: 11.sp,
                      fontWeight: FontWeight.w400,
                      color: Colors.white.withOpacity(0.7),
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

