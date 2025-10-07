import 'dart:async';
import 'package:ethub/core/constants/app_colors.dart';
import 'package:ethub/core/services/api_service.dart';
import 'package:ethub/core/services/log_service.dart';
import 'package:ethub/core/utils/my_shared_preferences.dart';
import 'package:ethub/domain/repository/auth_repository.dart';
import 'package:ethub/presentation/widgets/custom_snacbar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lottie/lottie.dart';
import 'package:pinput/pinput.dart';
import '../../../widgets/custom_arrow_icon.dart';
import '../forgot_password/custom_keyboard.dart';

class VerifyNumber extends StatefulWidget {
  const VerifyNumber({super.key});

  @override
  State<VerifyNumber> createState() => _VerifyNumberState();
}

class _VerifyNumberState extends State<VerifyNumber> {
  final authRepo = AuthRepository();
  static const int _initialSeconds = 180;
  late int _remainingSeconds;
  Timer? _timer;
  bool _isRunning = false;
  bool isVerifying = false;
  bool _isLoading = false;
  String _code = '';
  final TextEditingController _pinController = TextEditingController();
  final phone = MySharedPreferences.getUserPhoneNumber();


  @override
  void initState() {
    super.initState();
    _startCountDown();
  }

  @override
  void dispose() {
    _timer?.cancel();
    _pinController.dispose();
    super.dispose();
  }

  void _onKeyTap(String k) {
    if (_code.length >= 6) return;
    if (!mounted) return;
    setState(() {
      _code += k;
      _pinController.text = _code;
    });

    if (_code.length == 6) {
      _verifyOTP();
    }
  }

  void _verifyOTP() async {
    if (!mounted) return;
    setState(() {
      isVerifying = true;
    });
    final code = _code;

    try {
      final response = await ApiService().dio.post(
        "/user/verify-phone/",
        data: {"phone_number": phone, "code": code},
      );

      String message = '';
      if (response.data is Map<String, dynamic>) {
        message = response.data['message'] ?? 'Verification successful';
      } else {
        message = response.data.toString();
      }

      CustomSnacbar.show(
        context,
        text: message,
        isError: false,
      );
      LogService.i("API response: ${response.data}");
      if(!mounted) return;
      context.go("/enter_personal_details");
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _code = "";
        _pinController.clear();
      });

      CustomSnacbar.show(
        context,
        text: "OTP is incorrect, try again",
        isError: true,
      );
      LogService.e("API error: $e");
    } finally {
      if (!mounted) return;
      setState(() {
        isVerifying = false;
      });
    }
  }

  void _onBackspace() {
    if (_code.isEmpty) return;
    setState(() {
      _code = _code.substring(0, _code.length - 1);
      _pinController.text = _code;
    });
  }

  void _startCountDown() async{
    _timer?.cancel();
    setState(() {
      _remainingSeconds = _initialSeconds;
      _isRunning = true;
    });
    _timer = Timer.periodic(Duration(seconds: 1), (timer) {
      if (_remainingSeconds <= 1) {
        timer.cancel();
        setState(() {
          _remainingSeconds = 0;
          _isRunning = false;
        });
      } else {
        setState(() {
          _remainingSeconds -= 1;
        });
      }
    });
  }

  void _resendOtpPressed() async {
    setState(() {
      _isLoading = true;
    });

    // resend_otp:
    try {
      final response = await authRepo.verifyPhone(phone!);

      LogService.i("🔹 Status code: ${response.statusCode}");
      LogService.i("🔹 Body: ${response.data}");

      if (response.statusCode == 200) {
        if (!mounted) return;
        CustomSnacbar.show(context,text: "OTP code resent, check your Phone");
      } else {
        CustomSnacbar.show(
          context,
          text: 'An error occured: $response',
          isError: true,
        );
      }
    } catch (e) {
      CustomSnacbar.show(
        context,
        text: 'Request denied: $e',
        isError: true,
      );
    } finally {
      if (!mounted) return;
      setState(() {
        _isLoading = false;
      });
    }
  }

  String get _timeFormatted {
    final minutes = (_remainingSeconds ~/ 60).toString().padLeft(2, "0");
    final seconds = (_remainingSeconds % 60).toString().padLeft(2, "0");
    return "$minutes: $seconds";
  }

  static final defaultPinTheme = PinTheme(
    height: 60.h,
    width: 60.w,
    textStyle: TextStyle(
      fontSize: 20,
      color: Color.fromRGBO(30, 60, 87, 1),
      fontWeight: FontWeight.w600,
    ),
    decoration: BoxDecoration(
      border: Border.all(color: Color.fromRGBO(234, 239, 243, 1)),
      borderRadius: BorderRadius.circular(12.r),
    ),
  );

  final focusedPinTheme = defaultPinTheme.copyDecorationWith(
    border: Border.all(color: Color.fromRGBO(114, 178, 238, 1)),
    borderRadius: BorderRadius.circular(12.r),
  );

  final submittedPinTheme = defaultPinTheme.copyWith(
    decoration: defaultPinTheme.decoration!.copyWith(
      color: Color.fromRGBO(234, 239, 243, 1),
    ),
  );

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
                onTap: () => context.pop(context),
                icon: "assets/icons/arrow_left.svg",
              ),
            ),
          ),
          body: Padding(
            padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 16.h),
            child: Column(
              spacing: 10,
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Image.asset("assets/images/main_icon_blue.png"),

                Spacer(),

                Text(
                  "Verify Your Number",
                  style: GoogleFonts.urbanist(
                    fontWeight: FontWeight.w800,
                    color: context.colors.primary,
                    fontSize: 25.sp,
                  ),
                ),

                Text(
                  "Enter the verification code sent via SMS",
                  style: GoogleFonts.urbanist(
                    fontSize: 15.sp,
                    color: context.colors.lowDarkBlue,
                    fontWeight: FontWeight.w400,
                  ),
                  textAlign: TextAlign.center,
                ),

                SizedBox(height: 10.h),

                // otp_code_fields:
                Pinput(
                  controller: _pinController,
                  readOnly: true,
                  length: 6,
                  defaultPinTheme: defaultPinTheme,
                  focusedPinTheme: focusedPinTheme,
                  submittedPinTheme: submittedPinTheme,
                  pinputAutovalidateMode: PinputAutovalidateMode.onSubmit,
                  showCursor: false,
                ),

                SizedBox(height: 10.h),

                // count_down:
                Text.rich(
                  TextSpan(
                    text: "You can resend the code in ",
                    style: GoogleFonts.urbanist(
                      fontWeight: FontWeight.w400,
                      color: context.colors.greyScale700,
                      fontSize: 16.sp,
                    ),
                    children: [
                      TextSpan(
                        text: _timeFormatted,
                        style: GoogleFonts.urbanist(
                          fontWeight: FontWeight.w400,
                          color: context.colors.primary,
                          fontSize: 16.sp,
                        ),
                      ),
                      TextSpan(
                        text: " seconds",
                        style: GoogleFonts.urbanist(
                          fontWeight: FontWeight.w400,
                          color: context.colors.greyScale700,
                          fontSize: 16.sp,
                        ),
                      ),
                    ],
                  ),
                ),

                // resend_code:
                TextButton(
                  onPressed: () {
                    _resendOtpPressed();
                    _startCountDown();
                  },
                  style: ButtonStyle(
                    padding: WidgetStateProperty.all(EdgeInsets.all(8)),
                    textStyle: WidgetStateProperty.all(
                      GoogleFonts.urbanist(
                        fontWeight: FontWeight.w500,
                        fontSize: 18.sp,
                      ),
                    ),
                    foregroundColor: WidgetStateProperty.resolveWith<Color?>((
                      states,
                    ) {
                      if (states.contains(WidgetState.disabled)) {
                        return context.colors.grey500;
                      }
                      return context.colors.primary;
                    }),
                  ),
                  child: const Text('Resend code'),
                ),

                CustomKeyboard(
                  onKeyTap: isVerifying ? (_) {} : _onKeyTap,
                  onBackspace: isVerifying ? () {} : _onBackspace,
                  textStyle: const TextStyle(fontSize: 20),
                ),
              ],
            ),
          ),
        ),

        // loading_animation:
        if (isVerifying || _isLoading)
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
