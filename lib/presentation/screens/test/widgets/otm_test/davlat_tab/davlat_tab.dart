import 'package:ethub/core/constants/app_colors.dart';
import 'package:ethub/core/services/log_service.dart';
import 'package:ethub/presentation/screens/test/widgets/otm_test/davlat_tab/show_alert_dialog.dart';
import 'package:ethub/presentation/widgets/custom_snacbar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lottie/lottie.dart';
import 'package:slide_to_act/slide_to_act.dart';
import 'custom_dropdown_border.dart';

class DavlatTab extends StatefulWidget {
  const DavlatTab({super.key});

  @override
  State<DavlatTab> createState() => _DavlatTabState();
}

class _DavlatTabState extends State<DavlatTab> {
  final subjects = ["Math", "English", "Mother Tongue", "Physics"];
  final universities = ["Toshkent Davlat Iqtisodiyot Universiteti", "O'zbekiston Milliy Universiteti", "TIFT", "Turin Politexnika Universiteti"];
  final majors = ["Major 1", "Major 2", "Major 3", "Major 4"];
  final specializations = ["Specialization 1", "Specialization 2", "Specialization 3", "Specialization 4"];

  bool hasFirstCertificate = false;
  bool selectedFirstSubject = false;

  bool hasSecondCertificate = false;
  bool selectedSecondSubject = false;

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
      spacing: 20.h,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [

        // main_subjects:
        Column(
          spacing: 20.h,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Text("Select Main Subjects",style: GoogleFonts.urbanist(
              fontWeight: FontWeight.w700,
              color: Colors.indigo,
              fontSize: 20.sp,
            ),),

            // first_subject:
            Row(
              spacing: 10.w,
              children: [
                Expanded(
                  child: CustomDropDownBorder(
                      hintText: "Select Subject",
                      options: subjects,
                      onChanged: (value) {
                        setState(() {
                          selectedFirstSubject = true;
                        });
                        LogService.i(value!);
                      }
                  ),
                ),

                Expanded(
                  child: CustomDropDownBorder(
                      hintText: "Select Subject",
                      options: subjects,
                      onChanged: (value) {
                        setState(() {
                          selectedSecondSubject = true;
                        });
                        LogService.i(value!);
                      }
                  ),
                ),

              ],
            ),

            // second_subject:
            Row(
              spacing: 10.w,
              children: [
                Expanded(
                  child: Container(
                    decoration: BoxDecoration(
                      color: context.colors.greyShade,
                      borderRadius: BorderRadius.circular(12.r),
                      border: Border.all(
                          width: 1,
                          color: hasFirstCertificate
                              ? context.colors.primary
                              : Colors.transparent
                      ),
                    ),
                    child: CheckboxListTile(
                      title: Text("Certificate",style: GoogleFonts.urbanist(
                          fontSize: 16.sp,
                          fontWeight: FontWeight.w500,
                          color:  hasFirstCertificate
                              ? context.colors.primary
                              : context.colors.grey500
                      ),
                      ),
                      value: hasFirstCertificate,
                      controlAffinity: ListTileControlAffinity.leading,
                      onChanged: (value) {
                        if (!selectedFirstSubject) {
                          CustomSnacbar.show(
                            context,
                            text: "First select subject",
                            isError: true,
                          );
                          return;
                        }
                        setState(() {
                          hasFirstCertificate = value!;
                        });
                      },
                    ),
                  ),
                ),

                Expanded(
                  child: Container(
                    decoration: BoxDecoration(
                      color: context.colors.greyShade,
                      borderRadius: BorderRadius.circular(12.r),
                      border: Border.all(
                          width: 1,
                          color: hasSecondCertificate
                              ? context.colors.primary
                              : Colors.transparent
                      ),
                    ),
                    child: CheckboxListTile(
                      title: Text("Certificate",style: GoogleFonts.urbanist(
                          fontSize: 16.sp,
                          fontWeight: FontWeight.w500,
                          color:  hasSecondCertificate
                              ? context.colors.primary
                              : context.colors.grey500
                      ),
                      ),
                      value: hasSecondCertificate,
                      controlAffinity: ListTileControlAffinity.leading,
                      onChanged: (value) {
                        if (!selectedSecondSubject) {
                          CustomSnacbar.show(
                            context,
                            text: "First select subject",
                            isError: true,
                          );
                          return;
                        }
                        setState(() {
                          hasSecondCertificate = value!;
                        });
                      },
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),

        // majburiy_fanlar:
        Column(
          spacing: 20.h,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Text("Compulsory subjects",style: GoogleFonts.urbanist(
              fontWeight: FontWeight.w700,
              color: Colors.indigo,
              fontSize: 20.sp,
            ),),

            MajburiyFanlar(),

            // select_university:
            CustomDropDownBorder(
              hintText: "Select University",
              options: universities,
              onChanged: (value) {
              },
            ),

            // select_major:
            CustomDropDownBorder(
              hintText: "Select major",
              options: majors,
              onChanged: (value) {
              },
            ),

            // select_specialization:
            CustomDropDownBorder(
              hintText: "Select specialization",
              options: specializations,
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

class MajburiyFanlar extends StatelessWidget {
  MajburiyFanlar({super.key});

  final subjects = ["Math", "History of Uzbekistan", "Mother Tongue"];

  @override
  Widget build(BuildContext context) {
    return Row(
      spacing: 15.w,
      children: List.generate(subjects.length, (index) {
        final subject = subjects[index];
        return Expanded(
          child: Container(
            height: 90.h,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: context.colors.greyShade,
              borderRadius: BorderRadius.circular(12.r),
              border: Border.all(width: 1, color: context.colors.primary),
            ),
            child: Text(
              subject,
              style: GoogleFonts.urbanist(
                fontWeight: FontWeight.w600,
                fontSize: 18.sp,
                color: context.colors.lowDarkBlue,
              ),
              textAlign: TextAlign.center,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              softWrap: true,
            ),
          ),
        );
      }),
    );

  }
}


