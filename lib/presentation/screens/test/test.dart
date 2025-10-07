import 'package:ethub/core/constants/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';

class Test extends StatelessWidget {
  Test({super.key});

  final Map<String, Color> tests = {
    "Aralash testlar": Colors.deepOrange,       // Orange
    "IELTS Mock Exam": Colors.amber,            // Yellow/Orange
    "Prezident maktabi testlari": Colors.purple,// Purple
    "OTM testlari": Colors.red,                 // Red
    "SAT testlari": Colors.blue,                // Blue
    "Olimpiada savollari": Colors.green,        // Green
    "Fanlar bo‘yicha testlar": Colors.grey,     // Grey
    "Milliy testlar": Colors.deepOrangeAccent,  // Orange/Red
  };

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: context.colors.onPrimary,
      appBar: AppBar(
        backgroundColor: context.colors.onPrimary,
        surfaceTintColor: context.colors.onPrimary,
        title: Text("Tests",style: GoogleFonts.urbanist(
          fontSize: 25.sp,
          fontWeight: FontWeight.w700,
          color: context.colors.scrim,
        )),
        centerTitle: true,
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 20.w,vertical: 16.h),
        child: GridView.builder(
          shrinkWrap: true,
          scrollDirection: Axis.vertical,
          itemCount: tests.length,
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 15.w,
            mainAxisSpacing: 15.h,
            childAspectRatio: 1,
          ),
          itemBuilder: (context, index) {
            final entry = tests.entries.elementAt(index);
            final title = entry.key;
            final baseColor = entry.value;

            return GestureDetector(
              onTap: () {
                if (index == 3) {
                  context.push("/otm_test");
                }
              },
              child: Container(
                padding: EdgeInsets.all(12.sp),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(16.r),
                  gradient: LinearGradient(
                    colors: [
                      baseColor,
                      baseColor.withAlpha(150),
                      baseColor.withAlpha(50),
                    ],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  boxShadow: [
                    BoxShadow(
                        color: Colors.black.withOpacity(0.2),
                        blurRadius: 4,
                        offset: Offset(0, 2),
                        spreadRadius: 4
                    ),
                  ],
                ),
                child: Center(
                  child: Text(
                    title,
                    style: GoogleFonts.urbanist(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.w700,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}