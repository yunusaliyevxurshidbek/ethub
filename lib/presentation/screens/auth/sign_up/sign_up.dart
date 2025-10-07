import 'package:ethub/core/constants/app_colors.dart';
import 'package:ethub/core/utils/my_shared_preferences.dart';
import 'package:ethub/domain/repository/auth_repository.dart';
import 'package:ethub/presentation/widgets/custom_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl_phone_number_input/intl_phone_number_input.dart';
import 'package:lottie/lottie.dart';
import '../../../../core/services/log_service.dart';
import '../../../widgets/custom_snacbar.dart';

class SignUp extends StatefulWidget {
  const SignUp({super.key});

  @override
  State<SignUp> createState() => _SignUpState();
}

class _SignUpState extends State<SignUp> {
final authRepo = AuthRepository();
String? _phoneNumber;
bool _isLoading = false;



void _onVerifyPressed() async {
  if (_phoneNumber == null || _phoneNumber!.isEmpty || _phoneNumber!.length < 13) {
    CustomSnacbar.show(
      context,
      text: "Please, enter phone number",
      isError: true,
    );
    return;
  }

  setState(() => _isLoading = true);

  try {
    final response = await authRepo.verifyPhone(_phoneNumber!);

    LogService.i("🔹 Status code: ${response.statusCode}");
    LogService.i("🔹 Body: ${response.data}");

    if (response.statusCode == 200) {
      if(!mounted) return;

      String message = '';
      if (response.data is Map<String, dynamic>) {
        message = response.data['message'] ?? 'Verification Code sent';
      } else {
        message = 'Verification Code sent';
      }

      CustomSnacbar.show(
        context,
        text: message,
        isError: false,
      );
      await MySharedPreferences.setUserPhoneNumber(_phoneNumber!);

      if(!mounted) return;
      setState(() {
        _isLoading = false;
      });
      context.push("/verify_number");
    } else {
      CustomSnacbar.show(
        context,
        text: 'An error occured: ${response.statusCode}',
        isError: true,
      );
    }
  } catch(e) {
    CustomSnacbar.show(
      context,
      text: 'Request denied: $e',
      isError: true,
    );
  } finally {
    if (mounted) {
      setState(() {
        _isLoading = false;
      });
    }
  }
}

@override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Scaffold(
          resizeToAvoidBottomInset: true,
          backgroundColor: context.colors.onPrimary,
          appBar: AppBar(
            backgroundColor: context.colors.onPrimary,
            surfaceTintColor: context.colors.onPrimary,
          ),
          body: SafeArea(
            child: Column(
              children: [
                Expanded(
                  child: SingleChildScrollView(
                    child: Padding(
                      padding: EdgeInsets.symmetric(horizontal: 20.w,vertical: 16.h),
                      child: Column(
                        spacing: 10,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          // icon:
                          SizedBox(
                            height: MediaQuery.of(context).size.height * 0.4,
                            child: Image.asset(
                              "assets/images/verify_number.png",
                            ),
                          ),


                          // sign_up_text:
                          Text("Verify number",style: GoogleFonts.urbanist(
                            fontWeight: FontWeight.w800,
                            color: context.colors.primary,
                            fontSize: 25.sp,
                          ),),

                          SizedBox(height: 10.h,),

                          // phone_number_field:
                          Theme(
                            data: Theme.of(context).copyWith(
                              bottomSheetTheme: BottomSheetThemeData(
                                backgroundColor: context.colors.onPrimary,
                              ),
                              dialogTheme: DialogThemeData(
                                backgroundColor: context.colors.onPrimary,
                              ),
                            ),
                            child: InternationalPhoneNumberInput(
                              keyboardType: TextInputType.phone,
                              onInputChanged: (phone) {
                                LogService.i('full: ${phone.phoneNumber}');
                                setState(() {
                                  _phoneNumber = phone.phoneNumber;
                                });
                              },
                              onInputValidated: (bool value) {
                                LogService.i("Phone validation: $value");
                              },
                              selectorConfig: const SelectorConfig(
                                selectorType: PhoneInputSelectorType.DIALOG,
                                setSelectorButtonAsPrefixIcon: false,
                                useBottomSheetSafeArea: true,
                              ),
                              initialValue: PhoneNumber(isoCode: 'UZ'),
                              formatInput: true,
                              inputDecoration: InputDecoration(
                                labelText: 'Phone Number',
                                labelStyle: GoogleFonts.urbanist(
                                  fontWeight: FontWeight.w400,
                                  color: context.colors.grey500,
                                  fontSize: 15.sp,
                                ),
                                filled: true,
                                fillColor: context.colors.onPrimary,
                                contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(100),
                                  borderSide: const BorderSide(),
                                ),
                                enabledBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(100),
                                  borderSide: BorderSide(color: context.colors.dividerLight, width: 1),
                                ),
                                focusedBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(100),
                                  borderSide: BorderSide(color: context.colors.primary, width: 2),
                                ),
                              ),
                            ),
                          ),


                          SizedBox(height: 15.h),

                          // have_account:
                          Row(
                            spacing: 8.sp,
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                "Already have an account?",
                                style: GoogleFonts.urbanist(
                                  fontWeight: FontWeight.w400,
                                  color: context.colors.scrim,
                                  fontSize: 14.sp,
                                ),
                              ),
                              TextButton(
                                onPressed: () => context.go("/sign_in"),
                                style: ButtonStyle(
                                  padding: WidgetStatePropertyAll(
                                    EdgeInsets.symmetric(horizontal: 12.w),
                                  ),
                                  backgroundColor: WidgetStateProperty.resolveWith((states) {
                                    if (states.contains(WidgetState.pressed)) {
                                      return context.colors.primary.withAlpha(50);
                                    }
                                    return context.colors.blue.withAlpha(20);
                                  }),
                                  shape: WidgetStatePropertyAll(
                                    RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(100),
                                    ),
                                  ),
                                ),
                                child: Text(
                                  "Sign In",
                                  style: GoogleFonts.urbanist(
                                    fontWeight: FontWeight.w700,
                                    fontSize: 15.sp,
                                    color: context.colors.blue,
                                  ),
                                ),
                              ),
                            ],
                          ),

                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          bottomNavigationBar: Padding(
            padding: EdgeInsets.symmetric(horizontal: 20.w,vertical: 40.h),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                CustomButton(
                    title: "Verify number",
                    onTap: _onVerifyPressed,
                    color: context.colors.primary,
                    textColor: context.colors.onPrimary,
                    isCircular: false,
                ),
              ],
            ),
          ),
        ),

        if (_isLoading)
          Container(
            color: Colors.white.withAlpha(125),
            child: Center(
              child: Lottie.asset("assets/animations/loading.json"),
            ),
          ),
      ],
    );
  }
}
