import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../../../main.dart';
import '../custom_title_arrow_right.dart';

class TestTypes extends StatefulWidget {
  const TestTypes({super.key});

  @override
  State<TestTypes> createState() => _TestTypesState();
}

class _TestTypesState extends State<TestTypes> {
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
    final double screenHeight = MediaQuery.of(context).size.height;
    final double screenWidth = MediaQuery.of(context).size.width;

    return Column(
      spacing: 10,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        CustomTitleArrowRight(
          title: "Tests",
            onTap: () {
              tabNotifier.value = 1;
            }
            ),

        SizedBox(
          height: screenHeight * 0.11,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            itemCount: tests.length,
            separatorBuilder: (context, index) => SizedBox(width: 15.sp),
            itemBuilder: (context, index) {
              final entry = tests.entries.elementAt(index);
              final title = entry.key;
              final baseColor = entry.value;

              return Container(
                padding: EdgeInsets.all(12.sp),
                width: screenWidth * 0.5,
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
                      color: baseColor.withOpacity(0.3),
                      blurRadius: 10,
                      offset: Offset(0, 4),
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
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}

