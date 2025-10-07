import 'package:ethub/core/constants/app_colors.dart';
import 'package:ethub/presentation/screens/test/widgets/otm_test/davlat_tab/show_alert_dialog.dart';
import 'package:ethub/presentation/widgets/custom_snacbar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:slide_to_act/slide_to_act.dart';
import '../davlat_tab/custom_dropdown_border.dart';

class NodavlatTab extends StatefulWidget {
  const NodavlatTab({super.key});

  @override
  State<NodavlatTab> createState() => _NodavlatTabState();
}

class _NodavlatTabState extends State<NodavlatTab> {
  final majors = ["Major 1", "Major 2", "Major 3", "Major 4"];


  void _showDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => ShowAlertDialog(
        onConfirm: () {
          CustomSnacbar.show(
            context,
            text: "Test has started",
            isError: false,
          );
        },
        mainSubjects: 'Math, English',
        compulsorySubjects: 'Math, Mother tongue, History',
        coin: '1 000',
        duration: '140 minutes',
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Column(
          spacing: 20.h,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [

            // search_universities:
            Container(
              padding: EdgeInsets.only(left: 16.w,right: 8.w,top: 6.h,bottom: 6.h),
              decoration: BoxDecoration(
                color: context.colors.greyShade,
                borderRadius: BorderRadius.circular(12.r),
              ),
              child: TextField(
                decoration: InputDecoration(
                  hintText: "Search for universities",
                  hintStyle: GoogleFonts.urbanist(
                    fontSize: 18.sp,
                    fontWeight: FontWeight.w400,
                    color: context.colors.grey500,
                  ),
                  border: InputBorder.none,
                  suffixIcon: Padding(
                    padding: EdgeInsets.all(12.w),
                    child: SvgPicture.asset(
                      "assets/icons/search.svg",
                      width: 25.w,
                      height: 25.w,
                      colorFilter: ColorFilter.mode(
                        context.colors.primary,
                        BlendMode.srcIn,
                      ),
                    ),
                  ),
                ),
              ),
            ),

            // select_major:
            CustomDropDownBorder(
              hintText: "Select major",
              options: majors,
              onChanged: (value) {
              },
            ),
          ],
        ),

        Spacer(),
        SlideAction(
          text: "Slide to Confirm",
          textStyle: GoogleFonts.urbanist(
            color: context.colors.onPrimary,
            fontSize: 20.sp,
            fontWeight: FontWeight.w700,
          ),
          outerColor: context.colors.primary,
          innerColor: context.colors.onPrimary,
          onSubmit: () async {
            Future.delayed(Duration(seconds: 2), () {
              _showDialog(context);
            });
          },
        ),

      ],
    );
  }
}



