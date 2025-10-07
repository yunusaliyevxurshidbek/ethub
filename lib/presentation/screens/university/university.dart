import 'package:ethub/core/constants/app_colors.dart';
import 'package:ethub/presentation/screens/university/international_university_tab/international_university_tab.dart';
import 'package:ethub/presentation/screens/university/non_state_university_tab/non_state_university_tab.dart';
import 'package:ethub/presentation/screens/university/state_university_tab/state_university_tab.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';


class University extends StatefulWidget {
  const University({super.key});

  @override
  State<University> createState() => _UniversityState();
}

class _UniversityState extends State<University> with SingleTickerProviderStateMixin {

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        backgroundColor: context.colors.onPrimary,
        appBar: AppBar(
          backgroundColor: context.colors.onPrimary,
          surfaceTintColor: context.colors.onPrimary,
          title: Text(
            "Universities",
            style: GoogleFonts.urbanist(
              fontWeight: FontWeight.w700,
              color: context.colors.scrim,
              fontSize: 25.sp,
            ),
          ),
          centerTitle: true,
          elevation: 0,
          bottom: PreferredSize(
            preferredSize: Size.fromHeight(80.h),
            child: Container(
              margin: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
              decoration: BoxDecoration(
                color: context.colors.greyShade,
                borderRadius: BorderRadius.circular(12.r),
              ),
              child: TabBar(
                isScrollable: false,
                indicator: BoxDecoration(
                  color: context.colors.primary,
                  borderRadius: BorderRadius.circular(12.r),
                ),
                indicatorSize: TabBarIndicatorSize.tab,
                labelColor: context.colors.onPrimary,
                unselectedLabelColor: context.colors.scrim,
                dividerColor: Colors.transparent,
                tabs: [
                  Tab(text: "State"),
                  Tab(text: "Non-state"),
                  Tab(text: "International"),
                ],
              ),
            ),
          ),
        ),
        body: Padding(
          padding: EdgeInsets.symmetric(horizontal: 20.w,vertical: 16.h),
          child: TabBarView(
            children: [

              StateUniversityTab(),

              NonStateUniversityTab(),

              InternationalUniversityTab(),
            ],
          ),
        ),
      ),
    );
  }
}
