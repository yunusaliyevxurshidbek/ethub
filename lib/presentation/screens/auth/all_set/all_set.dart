import 'package:ethub/core/constants/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lottie/lottie.dart';
import '../../../widgets/custom_button.dart';

class AllSet extends StatefulWidget {
  final String? title;
  const AllSet({super.key, this.title});

  @override
  State<AllSet> createState() => _AllSetState();
}

class _AllSetState extends State<AllSet> {
  bool _showText = false;

  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(milliseconds: 1200), () {
      setState(() {
        _showText = true;
      });
    });
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: context.colors.onPrimary,
      appBar: AppBar(
        backgroundColor: context.colors.onPrimary,
        surfaceTintColor: context.colors.onPrimary,
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 20.w,vertical: 16.h),
        child: Column(
          spacing: 10,
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [

            SizedBox(width: double.infinity,),

            // animation:
            Lottie.asset(
              "assets/animations/success.json",
              height: MediaQuery.of(context).size.height * 0.1.h,
              width: MediaQuery.of(context).size.width * 0.25.w,
              animate: true,
              repeat: false,
              fit: BoxFit.cover,
            ),

            SizedBox(height: 25.h,),

            if (_showText)
              TweenAnimationBuilder<double>(
                tween: Tween<double>(begin: 0.0, end: _showText ? 1.0 : 0.0),
                duration: const Duration(milliseconds: 800),
                curve: Curves.easeOutCubic,
                builder: (context, value, child) {
                  return Transform.translate(
                    offset: Offset(0, 30 * (1 - value)),
                    child: Opacity(
                      opacity: value,
                      child: child,
                    ),
                  );
                },
                child: Column(
                  spacing: 8,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Text("You're All Set!", style: GoogleFonts.urbanist(
                      fontWeight: FontWeight.w700,
                      color: context.colors.scrim,
                      fontSize: 32.sp,
                    )),
                    Text(widget.title ?? "", style: GoogleFonts.urbanist(
                      fontWeight: FontWeight.w400,
                      color: context.colors.greyScale700,
                      fontSize: 16.sp,
                    )),
                  ],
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
              title: "Go to Home",
              onTap: () => context.go("/splash"),    // keyinchalik splash ga borishi kerak,splashdan auth holatini tekshirib yo'naltiriladi
              color: context.colors.primary,
              textColor: context.colors.onPrimary,
              isCircular: false,
            ),
          ],
        ),
      ),

    );
  }
}
