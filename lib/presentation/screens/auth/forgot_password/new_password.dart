import 'package:ethub/core/constants/app_colors.dart';
import 'package:ethub/core/services/api_service.dart';
import 'package:ethub/core/services/log_service.dart';
import 'package:ethub/core/utils/my_shared_preferences.dart';
import 'package:ethub/presentation/widgets/custom_snacbar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lottie/lottie.dart';
import '../../../widgets/custom_arrow_icon.dart';
import '../../../widgets/custom_button.dart';
import '../../../widgets/custom_password.dart';

class NewPassword extends StatefulWidget {
  const NewPassword({super.key});

  @override
  State<NewPassword> createState() => _NewPasswordState();
}

class _NewPasswordState extends State<NewPassword> {
  final TextEditingController newPasswordController = TextEditingController();
  final TextEditingController cnewPasswordController = TextEditingController();
  bool isLoading = false;
  late String email;
  String? phoneNumber = MySharedPreferences.getUserPhoneNumber();
  String? code = MySharedPreferences.getCode();


  Future<void> setNewPassword() async {
    if (isLoading) return;
    final newPassword = newPasswordController.text.trim();
    final cnewPassword = cnewPasswordController.text.trim();

    if (newPassword.isEmpty || cnewPassword.isEmpty) {
      CustomSnacbar.show(
        context,
        text: "Please, fill all required fields",
        isError: true,
      );
    } else if (newPassword != cnewPassword) {
      CustomSnacbar.show(
        context,
        text: "Passwords don't match!",
        isError: true,
      );
      return;
    }
    if (phoneNumber == null || code == null) {
      CustomSnacbar.show(context, text: 'Phone number or OTP code is empty, please try again', isError: true);
      return;
    }

    setState(() {
      isLoading = true;
    });

    try {
      final dio = ApiService().dio;
      final repsonse = await dio.post(
        '/user/password/reset/',
        data: {
          "phone_number": phoneNumber,
          "code": code,
          "new_password": newPassword,
        }
      );

      if (repsonse.statusCode == 200) {
        CustomSnacbar.show(
            context,
            text: "Password reset successfully",
            isError: false
        );
        context.go('/all_set', extra: "Your password has been updated");
        setState(() {
          isLoading = false;
        });
      } else {
        CustomSnacbar.show(
            context,
            text: "Reset password failed,try again",
            isError: true
        );
      }
    } catch (e) {
      CustomSnacbar.show(
        context,
        text: "Error: $e",
        isError: true,
      );
    } finally {
      if (!mounted) return;
      setState(() => isLoading = false);
    }
  }

  @override
  void initState() {
    super.initState();
    LogService.i("Code: $code");
  }
  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Scaffold(
          backgroundColor: context.colors.onPrimary,
          appBar: AppBar(
            backgroundColor: context.colors.onPrimary,
            surfaceTintColor: context.colors.onPrimary,
            leading: Padding(
              padding: const EdgeInsets.all(10),
              child: CustomArrowIcon(
                onTap: () => context.push("/forgot_password"),
                icon: "assets/icons/arrow_left.svg",
              ),
            ),
            ),
          body: Padding(
            padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 16.h),
            child: Column(
              spacing: 15,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                // texts:
                Column(
                  spacing: 8,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Secure Your Account 🔒",
                      style: GoogleFonts.urbanist(
                        fontWeight: FontWeight.w700,
                        color: context.colors.scrim,
                        fontSize: 32.sp,
                      ),
                    ),
                    Text(
                      "Enter a new password for your account. Ensure it's strong and unique for enhanced security.",
                      style: GoogleFonts.urbanist(
                        fontWeight: FontWeight.w300,
                        color: context.colors.greyScale700,
                        fontSize: 16.sp,
                      ),
                    ),
                  ],
                ),

                SizedBox(height: 20.sp),

                //new_password:
                Column(
                  spacing: 10,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "New Password",
                      style: GoogleFonts.urbanist(
                        fontSize: 18.sp,
                        fontWeight: FontWeight.w600,
                        color: context.colors.scrim,
                      ),
                    ),
                    CustomPassword(
                      title: "",
                      color: context.colors.dividerLight,
                      isCircular: false,
                      icon: "assets/icons/lock.svg",
                      controller: newPasswordController,
                      hasBorder: false,
                      borderColor: context.colors.dividerLight,
                    ),
                  ],
                ),

                //confirm_new_password:
                Column(
                  spacing: 10,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Confirm New Password",
                      style: GoogleFonts.urbanist(
                        fontSize: 18.sp,
                        fontWeight: FontWeight.w600,
                        color: context.colors.scrim,
                      ),
                    ),
                    CustomPassword(
                      title: "",
                      color: context.colors.dividerLight,
                      isCircular: false,
                      icon: "assets/icons/lock.svg",
                      controller: cnewPasswordController,
                      hasBorder: false,
                      borderColor: context.colors.dividerLight,
                    ),
                  ],
                ),
              ],
            ),
          ),
          bottomNavigationBar: Padding(
            padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 16.h),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                CustomButton(
                  title: "Save New Password",
                  onTap: setNewPassword,
                  color: context.colors.primary,
                  textColor: context.colors.onPrimary,
                  isCircular: false,
                ),
                SizedBox(height: 20.h),
              ],
            ),
          ),
        ),

        if (isLoading)
          Container(
            color: Colors.white.withAlpha(125),
            child: Center(
              child: Lottie.asset(
                "assets/animations/loading.json"
              ),
            ),
          )
      ],
    );
  }
}