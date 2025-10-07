import 'package:ethub/core/constants/app_colors.dart';
import 'package:ethub/presentation/widgets/custom_arrow_icon.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';

class Language extends StatefulWidget {
  const Language({super.key});

  @override
  State<Language> createState() => _LanguageState();
}

class _LanguageState extends State<Language> {
  int _selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    final languages = {
      "uz": "O'zbek",
      "ru": "Русский",
      "en": "English",
    };
    final languageCodes = languages.keys.toList();
    return Scaffold(
      backgroundColor: context.colors.onPrimary,
      appBar: AppBar(
        backgroundColor: context.colors.onPrimary,
        surfaceTintColor: context.colors.onPrimary,
        leading: Padding(
          padding: EdgeInsets.all(10.sp),
          child: CustomArrowIcon(
            icon: "assets/icons/arrow_left.svg",
            onTap: () => context.pop(context),
          ),
        ),
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 16.h),
        child: Center(
          child: SizedBox(
            height: 160.h,
            child: Stack(
              alignment: Alignment.center,
              children: [
                ListWheelScrollView.useDelegate(
                  onSelectedItemChanged: (index) {
                    setState(() {
                      _selectedIndex = index;
                    });
                  },
                  itemExtent: 50,
                  physics: const FixedExtentScrollPhysics(),
                  perspective: 0.002,
                  diameterRatio: 2.5,
                  childDelegate: ListWheelChildBuilderDelegate(
                    builder: (context, index) {
                      if (index < 0 || index >= languageCodes.length) return null;

                      final languageCode = languageCodes[index];
                      final languageName = languages[languageCode]!;
                      final bool isSelected = index == _selectedIndex;

                      final style = GoogleFonts.urbanist(
                        fontSize: isSelected ? 22.sp : 20.sp,
                        fontWeight: FontWeight.w700,
                        color: isSelected
                            ? context.colors.primary
                            : Colors.grey.withAlpha(200),
                      );

                      return AnimatedDefaultTextStyle(
                        duration: const Duration(milliseconds: 200),
                        curve: Curves.easeInOut,
                        style: style,
                        child: Center(
                          child: Text(languageName),
                        ),
                      );
                    },
                    childCount: languageCodes.length,
                  ),
                ),
                Positioned(
                  top: 50,
                  left: 50,
                  right: 50,
                  child: Container(
                    height: 1,
                    decoration: const BoxDecoration(
                      gradient: LinearGradient(
                        colors: [
                          Color(0x1B808080),
                          Color(0xFF808080),
                          Color(0x1B808080),
                        ],
                      ),
                    ),
                  ),
                ),
                Positioned(
                  bottom: 50,
                  left: 50,
                  right: 50,
                  child: Container(
                    height: 1,
                    decoration: const BoxDecoration(
                      gradient: LinearGradient(
                        colors: [
                          Color(0x1B808080),
                          Color(0xFF808080),
                          Color(0x1B808080),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}