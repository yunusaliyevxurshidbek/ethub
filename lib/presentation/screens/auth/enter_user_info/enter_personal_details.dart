import 'package:dio/dio.dart';
import 'package:ethub/core/constants/app_colors.dart';
import 'package:ethub/presentation/widgets/custom_snacbar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lottie/lottie.dart';
import '../../../../core/helper/device_info.dart';
import '../../../../core/services/api_service.dart';
import '../../../../core/services/log_service.dart';
import '../../../../core/utils/my_shared_preferences.dart';
import '../../../../domain/repository/send_phone_and_password_repository.dart';
import '../../../widgets/custom_arrow_icon.dart';
import '../../../widgets/custom_button.dart';
import '../../../widgets/custom_password.dart';

class EnterPersonalDetails extends StatefulWidget {
  const EnterPersonalDetails({super.key});

  @override
  State<EnterPersonalDetails> createState() => _EnterPersonalDetailsState();
}

class _EnterPersonalDetailsState extends State<EnterPersonalDetails> with SingleTickerProviderStateMixin  {
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _confirmPasswordController = TextEditingController();
  bool isRegistering = false;


  Future<void> _registerUser() async {
    if (isRegistering) return;

    setState(() => isRegistering = true);

    try {
      final meta = await getDeviceMeta();

      final phone = MySharedPreferences.getUserPhoneNumber() ?? '';
      final password = _passwordController.text.trim();

      if (_passwordController.text.trim().isEmpty || _passwordController.text.trim() != _confirmPasswordController.text.trim()) {
        CustomSnacbar.show(
          context,
          text: "Password is empty or doesn't match",
          isError: true,
        );
        return;
      }

      final repo = SendPhoneAndPasswordRepository(ApiService().dio);
      final data = await repo.register(
        phoneNumber: phone,
        password: password,
        deviceId: meta.deviceId,
        deviceName: meta.deviceName,
        deviceOs: meta.deviceOs,
        appVersion: meta.appVersion,
      );

      final userId = data['user_id'] as int? ?? 0;
      final accessToken = data['access_token'] as String? ?? '';
      final refreshToken = data['refresh_token'] as String? ?? '';

      await MySharedPreferences.setUserId(userId.toString());
      await MySharedPreferences.setToken(accessToken);
      await MySharedPreferences.setRefreshToken(refreshToken);


      LogService.i('✅ Register OK. user_id=$userId');
      LogService.i('🔑 access_token: $accessToken');
      LogService.i('♻️ refresh_token: $refreshToken');

      context.go("/enter_academic_details");


    } on DioException catch (e) {
      final msg = e.response?.data is Map
          ? (e.response?.data['detail'] ??
          e.response?.data['message'] ??
          e.message)
          : e.message;
      CustomSnacbar.show(
          context,
          text: "Register failed: $msg",
          isError: true,
      );
    } catch (e) {
      CustomSnacbar.show(
          context,
          text: "Register error: $e",
        isError: true,

      );
    } finally {
      if (!mounted) return;
      setState(() => isRegistering = false);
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
            leading: Padding(
              padding: const EdgeInsets.all(10),
              child: CustomArrowIcon(
                onTap: () => context.go("/sign_up"),
                icon: "assets/icons/arrow_left.svg",
              ),
            ),
          ),
          body: SafeArea(
            child: Column(
              children: [
                Expanded(
                  child: SingleChildScrollView(
                    child: Padding(
                      padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 16.h),
                      child: Column(
                        spacing: 15,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
        
                          // page_icon:
                          Image.asset("assets/images/login.png"),
        
                          Text("Create a password",style: GoogleFonts.urbanist(
                            fontWeight: FontWeight.w700,
                            color: context.colors.scrim,
                            fontSize: 25.sp,
                          ),),
        
                          SizedBox(height: 10.h),
        
                          Column(
                            spacing: 25.sp,
                            children: [
        
                              // password_field:
                              CustomPassword(
                                title: "Password",
                                color: context.colors.greyShade,
                                isCircular: false,
                                icon: "assets/icons/lock.svg",
                                controller: _passwordController,
                                hasBorder: false,
                                borderColor: context.colors.dividerLight,
                              ),
                              // password_field:
                              CustomPassword(
                                title: "Confirm password",
                                color: context.colors.greyShade,
                                isCircular: false,
                                icon: "assets/icons/lock.svg",
                                controller: _confirmPasswordController,
                                hasBorder: false,
                                borderColor: context.colors.dividerLight,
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
            padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 16.h),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                CustomButton(
                  title: "Davom etish",
                  onTap:  _registerUser,
                  color: context.colors.primary,
                  textColor: context.colors.onPrimary,
                  isCircular: false,
                ),
                SizedBox(height: 20.h),
              ],
            ),
          ),
        ),
        
        if (isRegistering)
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