import 'dart:async';
import 'package:dio/dio.dart';
import 'package:ethub/core/constants/app_colors.dart';
import 'package:ethub/core/services/api_service.dart';
import 'package:ethub/core/utils/my_shared_preferences.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lottie/lottie.dart';
import 'package:pinput/pinput.dart';
import '../../../widgets/custom_arrow_icon.dart';
import '../../../widgets/custom_snacbar.dart';
import 'custom_keyboard.dart';

class EnterOtpCode extends StatefulWidget {
  const EnterOtpCode({super.key});

  @override
  State<EnterOtpCode> createState() => _EnterOtpCodeState();
}

class _EnterOtpCodeState extends State<EnterOtpCode> {
  static const int _initialSeconds = 180;
  late int _remainingSeconds;
  Timer? _timer;
  bool _isRunning = false;
  bool isVerifying = false;
  String _code = '';
  bool isLoading = false;
  final TextEditingController _pinController = TextEditingController();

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
    setState(() {
      _code += k;
      _pinController.text = _code;
    });

    if (_code.length == 6) {
      _verifyOTP();
    }
  }

  void _verifyOTP() async {
    if (isLoading) return;

    final phone = MySharedPreferences.getUserPhoneNumber() ?? "";
     if (phone.isEmpty) {
       CustomSnacbar.show(context, text: 'Unexpected error, try again', isError: true);
       return;
     }
     setState(() {
       isLoading = true;
     });

     try {
       final dio = ApiService().dio;
       final response = await dio.post(
         '/user/password/reset/',
         data: {
           "phone_number": phone,
           "code": _code,
         }
       );

       if (response.statusCode == 200) {
         await MySharedPreferences.setCode(_code);
         context.go("/new_password");
       } else {
         CustomSnacbar.show(
             context,
             text: "Invalid code or phone number",
             isError: true
         );
         setState(() {
           _code = "";
           _pinController.clear();
         });
       }
     } on DioException catch(e) {
       final msg = e.response?.data is Map
           ? (e.response?.data["detail"] ??
              e.response?.data["message"] ??
              e.message)
           : e.message;
       setState(() {
         _code = "";
         _pinController.clear();
       });
       CustomSnacbar.show(context, text: "Error: $msg", isError: true);
     } catch (e) {
       setState(() {
         _code = "";
         _pinController.clear();
       });
       CustomSnacbar.show(context, text: "Error: $e", isError: true);
     } finally {
       if (!mounted) return;
       setState(() => isLoading = false);
     }
  }

  Future<void> sendResetOtp() async {
    String? phoneNumber = MySharedPreferences.getUserPhoneNumber();
    if (isLoading) return;

    setState(() {
      isLoading = true;
    });

    try {
      final dio = ApiService().dio;
      final response = await dio.post(
          "/user/password/reset/",
          data: {
            "phone_number": phoneNumber,
          }
      );

      if (response.statusCode == 200) {
        await MySharedPreferences.setUserPhoneNumber(phoneNumber!);
        CustomSnacbar.show(
            context,
            text: "OTP resent, check your SMS",
            isError: false
        );
      } else {
        CustomSnacbar.show(
            context,
            text: "An error occured while resending OTP Code",
            isError: true
        );
      }
    } on DioException catch (e) {
      final msg = e.response?.data is Map
          ? (e.response?.data['detail'] ??
          e.response?.data['message'] ??
          e.message)
          : e.message;
      CustomSnacbar.show(
          context,
          text: "Xatolik: $msg",
          isError: true
      );
    } catch(e) {
      CustomSnacbar.show(
          context,
          text: "Xatolik: $e",
          isError: true
      );
    } finally {
      if (!mounted) return;
      setState(() => isLoading = false);
    }
  }

  void _onBackspace() {
    if (_code.isEmpty) return;
    setState(() {
      _code = _code.substring(0, _code.length - 1);
      _pinController.text = _code;
    });
  }

  void _startCountDown() {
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
  

  String get _timeFormatted {
    final minutes = (_remainingSeconds ~/ 60).toString().padLeft(2, "0");
    final seconds = (_remainingSeconds % 60).toString().padLeft(2, "0");
    return "$minutes: $seconds";
  }

  static final defaultPinTheme = PinTheme(
    width: 60.w,
    height: 60.h,
    textStyle: TextStyle(fontSize: 20, color: Color.fromRGBO(30, 60, 87, 1), fontWeight: FontWeight.w600),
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
            padding: EdgeInsets.symmetric(horizontal: 20.w,vertical: 16.h),
            child: Column(
              spacing: 10,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
        
                SizedBox(height: 15.h,),
        
                // reset_password_text:
                Text("Enter OTP Code 🔐",style: GoogleFonts.urbanist(
                  fontWeight: FontWeight.w800,
                  color: context.colors.primary,
                  fontSize: 25.sp,
                ),),
        
                Text("Enter the code sent via SMS",style: GoogleFonts.urbanist(
                    fontSize: 15.sp,
                    color: context.colors.lowDarkBlue,
                    fontWeight: FontWeight.w400
                ),
                  textAlign: TextAlign.center,
                ),
        
                SizedBox(height: 15.h,),
        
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
                  onCompleted: (pin) {},
                ),
        
                SizedBox(height: 10.h,),
        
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
                  onPressed: _isRunning ? null : () {
                    sendResetOtp();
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
                    foregroundColor: WidgetStateProperty.resolveWith<Color?>(
                          (states) {
                        if (states.contains(WidgetState.disabled)) {
                          return context.colors.grey500;
                        }
                        return context.colors.primary;
                      },
                    ),
                  ),
                  child: const Text('Resend code'),
                ),
        
                Spacer(),
                CustomKeyboard(
                  onKeyTap: isVerifying ? (_) {} : _onKeyTap,
                  onBackspace: isVerifying ? () {} : _onBackspace,
                  textStyle: const TextStyle(fontSize: 20),
                ),
              ],
            ),
          ),
        ),
        
        if (isLoading) 
          Container(
            color: Colors.white.withAlpha(125),
            child: Center(
              child: Lottie.asset("assets/animations/loading.json")
            ),
          )
      ],
    );
  }
}
