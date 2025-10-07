import 'package:ethub/core/constants/app_colors.dart';
import 'package:ethub/core/utils/my_shared_preferences.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';

class Splash extends StatefulWidget {
  const Splash({super.key});

  @override
  State<Splash> createState() => _SplashState();
}

class _SplashState extends State<Splash> {
  @override
  void initState() {
    super.initState();
    _checkAuth();
  }

  void _checkAuth() async {
    await Future.delayed(const Duration(seconds: 3));
    final token = MySharedPreferences.getToken();
      if (token != null) {
        context.go("/");
      } else {
        context.go("/sign_in");
      }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: context.colors.lowDarkBlue,
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 20,vertical: 16),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            SizedBox(width: double.infinity,),
            Image.asset("assets/images/main_icon_white.png")
          ],
        ),
      ),
      bottomNavigationBar: Container(
        height: 0.3.sh,
        alignment: Alignment.center,
        child: LoadingAnimationWidget.beat(
          size: 36,
          color: context.colors.onPrimary,
        ),
      ),
    );
  }
}
