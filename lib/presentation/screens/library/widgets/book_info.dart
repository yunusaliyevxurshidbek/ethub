import 'package:ethub/core/constants/app_colors.dart';
import 'package:ethub/presentation/widgets/custom_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_rating_stars/flutter_rating_stars.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../widgets/custom_arrow_icon.dart';
import 'custom_title_arrow_right_library.dart';
import 'novels.dart';

import 'package:flutter/material.dart';
import 'package:flutter_rating_stars/flutter_rating_stars.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class BookInfo extends StatefulWidget {
  final String bookId;

  const BookInfo({Key? key, required this.bookId}) : super(key: key);

  @override
  State<BookInfo> createState() => _BookInfoState();
}

class _BookInfoState extends State<BookInfo> {
  double value = 3.5;

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;
    final screenWidth = MediaQuery.of(context).size.width;

    return Scaffold(
      backgroundColor: Colors.white,
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: screenHeight * 0.45, 
            pinned: true,
            floating: false,
            backgroundColor: Colors.deepPurple.shade400,
            elevation: 0,
            surfaceTintColor: Colors.transparent,
            leading: Padding(
              padding: const EdgeInsets.all(8.0),
              child: InkWell(
                onTap: () => Navigator.of(context).pop(),
                child: CircleAvatar(
                  backgroundColor: Colors.black.withOpacity(0.3),
                  child: Icon(Icons.arrow_back, color: Colors.white),
                ),
              ),
            ),
            actions: [
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: InkWell(
                  onTap: () {},
                  child: CircleAvatar(
                    backgroundColor: Colors.black.withAlpha(80),
                    child: Icon(Icons.favorite_border, color: Colors.white),
                  ),
                ),
              ),
              SizedBox(width: 10.w),
            ],
            flexibleSpace: FlexibleSpaceBar(
              background: Hero(
                tag: widget.bookId,
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    Image.asset(
                      "assets/images/book_cover.jpg",
                      fit: BoxFit.cover,
                    ),
                    Container(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                          colors: [
                            Colors.transparent,
                            Colors.black.withAlpha(160),
                          ],
                          stops: [0.5, 1.0],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),

          SliverToBoxAdapter(
            child: Container(
              transform: Matrix4.translationValues(0.0, -24.0, 0.0),
              decoration: BoxDecoration(
                color: context.colors.onPrimary,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(24.r),
                  topRight: Radius.circular(24.r),
                ),
              ),
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 24.h),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "A Year of Positive Thinking",
                      style: GoogleFonts.urbanist(
                        fontWeight: FontWeight.w800,
                        color: Colors.black87,
                        fontSize: 25.sp,
                      ),
                    ),

                    SizedBox(height: 8.h),

                    Text(
                      "by Cyndie Spiegel",
                      style: GoogleFonts.urbanist(
                        fontWeight: FontWeight.w500,
                        color: Colors.grey.shade600,
                        fontSize: 16.sp,
                      ),
                    ),

                    SizedBox(height: 16.h),


                    RatingStars(
                  value: value,
                  onValueChanged: (v) {
                    setState(() {
                      value = v;
                    });
                  },
                  starBuilder: (index, color) => Icon(
                    Icons.star,
                    color: color,
                  ),
                  starCount: 5,
                  starSize: 40.sp,
                  maxValue: 5,
                  starSpacing: 2,
                  maxValueVisibility: false,
                  valueLabelVisibility: false,
                  animationDuration: Duration(milliseconds: 1000),
                  valueLabelPadding:
                  const EdgeInsets.symmetric(vertical: 1, horizontal: 8),
                  valueLabelMargin: const EdgeInsets.only(right: 8),
                  starOffColor: const Color(0xffe7e8ea),
                  starColor: Colors.orange,
                ),


                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        _buildInfoChip(
                            icon: Icons.star_rounded,
                            label: "Rating",
                            value: "3.5 / 5.0"),
                        _buildInfoChip(
                            icon: Icons.book_outlined,
                            label: "Pages",
                            value: "386"),
                        _buildInfoChip(
                            icon: Icons.language_rounded,
                            label: "Language",
                            value: "ENG"),
                      ],
                    ),

                    SizedBox(height: 24.h),

                    _buildSectionTitle("Synopsis"),

                    SizedBox(height: 10.h),

                    Text(
                      "A Year of Positive Thinking is a book by Cyndie Spiegel that offers a year-long, daily journey of self-discovery and personal growth through positive psychology... (bu yerda matnni readmore/readless qilish mumkin)",
                      style: GoogleFonts.urbanist(
                        fontSize: 15.sp,
                        color: Colors.grey.shade700,
                        fontWeight: FontWeight.w500,
                        height: 1.6,
                      ),
                    ),

                    SizedBox(height: 30.h),

                    _buildSectionTitle("You May Also Like This:"),

                    SizedBox(height: 16.h),

                    SizedBox(
                      height: 260.h,
                      child: Novels(),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
      bottomNavigationBar: Container(
        padding: EdgeInsets.symmetric(horizontal: 20.w,vertical: 16.h),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            CustomButton(
                title: "Start Reading",
                onTap: () {},
                color: context.colors.primary,
                textColor: context.colors.onPrimary,
                isCircular: false
            ),
          ],
        ),
      )
    );
  }

  Widget _buildSectionTitle(String title) {
    return Text(
      title,
      style: GoogleFonts.urbanist(
        fontSize: 20.sp,
        color: Colors.black87,
        fontWeight: FontWeight.w700,
      ),
    );
  }

  Widget _buildInfoChip(
      {required IconData icon, required String label, required String value}) {
    return Column(
      children: [
        Icon(icon, color: context.colors.blue, size: 28.sp),

        SizedBox(height: 8.h),

        Text(
          value,
          style: GoogleFonts.urbanist(
            fontWeight: FontWeight.bold,
            fontSize: 16.sp,
            color: Colors.black87,
          ),
        ),
        SizedBox(height: 4.h),
        Text(
          label,
          style: GoogleFonts.urbanist(
            fontWeight: FontWeight.w500,
            fontSize: 14.sp,
            color: Colors.grey.shade600,
          ),
        ),
      ],
    );
  }
}
