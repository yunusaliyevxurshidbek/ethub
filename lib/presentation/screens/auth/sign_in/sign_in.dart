import 'package:dio/dio.dart';
import 'package:ethub/core/constants/app_colors.dart';
import 'package:ethub/core/helper/device_info.dart';
import 'package:ethub/core/services/api_service.dart';
import 'package:ethub/core/utils/my_shared_preferences.dart';
import 'package:ethub/domain/repository/send_phone_and_password_repository.dart';
import 'package:ethub/presentation/widgets/custom_button.dart';
import 'package:ethub/presentation/widgets/custom_snacbar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl_phone_number_input/intl_phone_number_input.dart';
import 'package:lottie/lottie.dart';
import '../../../../core/services/log_service.dart';
import '../../../widgets/custom_password.dart';

class SignIn extends StatefulWidget {
  const SignIn({super.key});

  @override
  State<SignIn> createState() => _SignInState();
}

class _SignInState extends State<SignIn> {
  String? _phoneNumber;
  bool isLoading = false;
  final TextEditingController passwordController = TextEditingController();

  Future<void> loginUser() async {
    if (isLoading) return;

    setState(() {
      isLoading = true;
    });

    try {
      final meta = await getDeviceMeta();
      final password = passwordController.text.trim();

      if (_phoneNumber!.isEmpty || password.isEmpty) {
        CustomSnacbar.show(
          context,
          text: "Please, fill all required fields!",
          isError: true,
        );
        return;
      }

      final repo = SendPhoneAndPasswordRepository(ApiService().dio);
      final data = await repo.login(
        phoneNumber: _phoneNumber!,
        password: password,
        deviceId: meta.deviceId,
        deviceName: meta.deviceName,
        deviceOs: meta.deviceType,
        appVersion: meta.appVersion,
        isAdmin: false,
      );

      final accessToken = data['access_token'] as String? ?? '';
      final refreshToken = data['refresh_token'] as String? ?? '';

      await MySharedPreferences.setToken(accessToken);
      await MySharedPreferences.setRefreshToken(refreshToken);

      LogService.i('✅ Login OK');
      LogService.i('🔑 access_token: $accessToken');
      LogService.i('♻️ refresh_token: $refreshToken');

      CustomSnacbar.show(
        context,
        text: "Successfully signed in",
        isError: false,
      );
      context.go("/");

    } on DioException catch (e) {
      final msg = e.response?.data is Map
          ? (e.response?.data['detail'] ??
          e.response?.data['message'] ??
          e.message)
          : e.message;
      CustomSnacbar.show(
        context,
        text: "Login failed: $msg",
        isError: true,
      );
    } catch (e) {
      CustomSnacbar.show(
        context,
        text: "Login error: $e",
        isError: true,
      );
    } finally {
      if (!mounted) return;
      setState(() => isLoading = false);
    }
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
                          Image.asset(
                            "assets/images/register.png",
                            height: MediaQuery.of(context).size.height * 0.25,
                          ),
                    
                          // sign_up_text:
                          Text("Sign In",style: GoogleFonts.urbanist(
                            fontWeight: FontWeight.w800,
                            color: context.colors.primary,
                            fontSize: 25.sp,
                          ),),
                    
                          SizedBox(height: 15.h),
                    
                          // phone_number_fieldL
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
                    
                          SizedBox(height: 5.h),
                    
                          // password_field:
                          CustomPassword(
                            title: "Password",
                            color: context.colors.onPrimary,
                            isCircular: true,
                            icon: "assets/icons/password.svg",
                            controller: passwordController,
                            hasBorder: true,
                            borderColor: context.colors.dividerLight,
                          ),
                    
                          // forgot_password:
                          Row(
                            mainAxisAlignment: MainAxisAlignment.end,
                            children: [
                              TextButton(
                                onPressed: () => context.push("/forgot_password"),
                                style: ButtonStyle(
                                  padding: WidgetStatePropertyAll(const EdgeInsets.all(5)),
                                  overlayColor: WidgetStateProperty.resolveWith((states) {
                                    if (states.contains(WidgetState.pressed)) {
                                      return context.colors.scrim.withAlpha(30);
                                    }
                                    return null;
                                  }),
                                ),
                                child: Text(
                                  "Forgot Password?",
                                  style: GoogleFonts.urbanist(
                                    fontWeight: FontWeight.w600,
                                    fontSize: 13.sp,
                                    color: context.colors.lowDarkBlue,
                                  ),
                                ),
                              ),
                            ],
                          ),
                    
                    
                          // have_account:
                          Row(
                            spacing: 8.sp,
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                "Don't have an account?",
                                style: GoogleFonts.urbanist(
                                  fontWeight: FontWeight.w400,
                                  color: context.colors.scrim,
                                  fontSize: 14.sp,
                                ),
                              ),
                              TextButton(
                                onPressed: () => context.go("/sign_up"),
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
                                  "Sign Up",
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
                  title: "Sign In",
                  onTap: loginUser,
                  color: context.colors.primary,
                  textColor: context.colors.onPrimary,
                  isCircular: false,
                ),
              ],
            ),
          ),
        ),
        
        if (isLoading) 
          Container(
            color: Colors.white.withAlpha(125),
            child: Center(
              child: Lottie.asset("assets/animations/loading.json"),
            ),
          )
      ],
    );
  }
}
