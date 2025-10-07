import 'package:ethub/core/constants/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../../widgets/custom_arrow_icon.dart';
import 'davlat_tab/davlat_tab.dart';
import 'nodavlat_tab/nodavlat_tab.dart';

class OtmTest extends StatefulWidget {
  const OtmTest({super.key});

  @override
  State<OtmTest> createState() => _OtmTestState();
}

class _OtmTestState extends State<OtmTest> with SingleTickerProviderStateMixin {
  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        backgroundColor: context.colors.onPrimary,
        appBar: AppBar(
          backgroundColor: context.colors.onPrimary,
          surfaceTintColor: context.colors.onPrimary,
          title: Text(
            "University entrance exams",
            style: GoogleFonts.urbanist(
              fontWeight: FontWeight.w700,
              color: context.colors.scrim,
              fontSize: 22.sp,
            ),
          ),
          centerTitle: true,
          leading: Padding(
            padding: const EdgeInsets.all(10),
            child: CustomArrowIcon(
              onTap: () => context.pop(context),
              icon: "assets/icons/arrow_left.svg",
            ),
          ),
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
                  Tab(text: "State Universities"),
                  Tab(text: "Non-state universities"),
                ],
              ),
            ),
          ),
        ),
        body: Padding(
          padding: EdgeInsets.symmetric(horizontal: 20.w,vertical: 16.h),
          child: TabBarView(
            children: [

              DavlatTab(),

              NodavlatTab(),

            ],),
        ),
      ),
    );
  }
}


