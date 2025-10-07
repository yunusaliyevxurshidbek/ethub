import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

import '../../../../main.dart';

class LibrarySplash extends StatefulWidget {
  const LibrarySplash({super.key});

  @override
  _LibrarySplashState createState() => _LibrarySplashState();
}

class _LibrarySplashState extends State<LibrarySplash> with TickerProviderStateMixin {
  late AnimationController _fadeController;
  late AnimationController _slideController;
  late AnimationController _scaleController;
  late AnimationController _rotateController;

  late Animation<double> _fadeAnimation;
  late Animation<Offset> _titleSlideAnimation;
  late Animation<Offset> _subtitleSlideAnimation;
  late Animation<double> _titleScaleAnimation;
  late Animation<double> _subtitleScaleAnimation;
  late Animation<double> _glowAnimation;
  late Animation<double> _rotateAnimation;

  @override
  void initState() {
    super.initState();

    _fadeController = AnimationController(
      duration: Duration(milliseconds: 1500),
      vsync: this,
    );

    _slideController = AnimationController(
      duration: Duration(milliseconds: 2000),
      vsync: this,
    );

    _scaleController = AnimationController(
      duration: Duration(milliseconds: 1800),
      vsync: this,
    );

    _rotateController = AnimationController(
      duration: Duration(milliseconds: 3000),
      vsync: this,
    );

    // Animations
    _fadeAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _fadeController,
      curve: Curves.easeInOut,
    ));

    _titleSlideAnimation = Tween<Offset>(
      begin: Offset(-1.2, 0),
      end: Offset.zero,
    ).animate(CurvedAnimation(
      parent: _slideController,
      curve: Interval(0.0, 0.7, curve: Curves.easeOutCubic),
    ));

    _subtitleSlideAnimation = Tween<Offset>(
      begin: Offset(1.2, 0),
      end: Offset.zero,
    ).animate(CurvedAnimation(
      parent: _slideController,
      curve: Interval(0.2, 0.8, curve: Curves.easeOutCubic),
    ));

    _titleScaleAnimation = Tween<double>(
      begin: 0.8,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _scaleController,
      curve: Interval(0.0, 0.6, curve: Curves.easeOut),
    ));

    _subtitleScaleAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _scaleController,
      curve: Interval(0.5, 1.0, curve: Curves.easeOut),
    ));

    _glowAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _fadeController,
      curve: Curves.easeInOut,
    ));

    _rotateAnimation = Tween<double>(
      begin: 0.0,
      end: 0.02,
    ).animate(CurvedAnimation(
      parent: _rotateController,
      curve: Curves.easeInOut,
    ));

    _startAnimations();

    Future.delayed(Duration(milliseconds: 3500), () {
      if (mounted) {
        context.go('/library');
      }
    });
  }

  void _startAnimations() async {
    await Future.delayed(Duration(milliseconds: 300));
    _fadeController.forward();

    await Future.delayed(Duration(milliseconds: 500));
    _scaleController.forward();
    _slideController.forward();

    await Future.delayed(Duration(milliseconds: 1200));
    _rotateController.repeat(reverse: true);
  }

  @override
  void dispose() {
    _fadeController.dispose();
    _slideController.dispose();
    _scaleController.dispose();
    _rotateController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Positioned.fill(
          child: Image.asset(
            "assets/images/download.jpg",
            fit: BoxFit.cover,
          ),
        ),

        Positioned.fill(
          child: BackdropFilter(
            filter: ImageFilter.blur(
              sigmaX: 2,
              sigmaY: 2,
            ),
            child: Container(
              color: Colors.black.withAlpha(60),
            ),
          ),
        ),

        Scaffold(
          backgroundColor: Colors.transparent,
          body: SizedBox(
            width: double.infinity,
            height: double.infinity,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [

                // main_text:
                AnimatedBuilder(
                  animation: Listenable.merge([
                    _fadeAnimation,
                    _titleSlideAnimation,
                    _titleScaleAnimation,
                    _glowAnimation,
                  ]),
                  builder: (context, child) {
                    return Transform.scale(
                      scale: _titleScaleAnimation.value,
                      child: Opacity(
                        opacity: _fadeAnimation.value,
                        child: Container(
                          padding: EdgeInsets.symmetric(horizontal: 20.w),
                          decoration: BoxDecoration(
                            boxShadow: [
                              BoxShadow(
                                color: Colors.grey.withOpacity(0.2 * _glowAnimation.value),
                                blurRadius: 15 * _glowAnimation.value,
                                spreadRadius: 2 * _glowAnimation.value,
                              ),
                            ],
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [

                              // ethub:
                              SlideTransition(
                                position: Tween<Offset>(
                                  begin: Offset(-2.0, 0),
                                  end: Offset.zero,
                                ).animate(CurvedAnimation(
                                  parent: _slideController,
                                  curve: Interval(0.0, 0.7, curve: Curves.easeOutCubic),
                                )),
                                child: ShaderMask(
                                  shaderCallback: (bounds) => LinearGradient(
                                    colors: [Colors.white.withAlpha(180), Colors.white],
                                  ).createShader(bounds),
                                  child: Text(
                                    "Ethub ",
                                    style: TextStyle(
                                      fontSize: 42,
                                      fontWeight: FontWeight.bold,
                                      color: Colors.white,
                                      letterSpacing: 1,
                                      shadows: [
                                        Shadow(
                                          color: Colors.black.withAlpha(180),
                                          offset: Offset(1, 1),
                                          blurRadius: 3,
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ),

                              // library:
                              SlideTransition(
                                position: Tween<Offset>(
                                  begin: Offset(2.0, 0),
                                  end: Offset.zero,
                                ).animate(CurvedAnimation(
                                  parent: _slideController,
                                  curve: Interval(0.1, 0.8, curve: Curves.easeOutCubic),
                                )),
                                child: ShaderMask(
                                  shaderCallback: (bounds) => LinearGradient(
                                    colors: [Colors.white, Colors.white.withAlpha(180)],
                                  ).createShader(bounds),
                                  child: Text(
                                    "Library",
                                    style: TextStyle(
                                      fontSize: 42,
                                      fontWeight: FontWeight.bold,
                                      color: Colors.white,
                                      letterSpacing: 1,
                                      shadows: [
                                        Shadow(
                                          color: Colors.black.withOpacity(0.5),
                                          offset: Offset(1, 1),
                                          blurRadius: 3,
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    );
                  },
                ),

                SizedBox(height: 30),

                // subtitle:
                AnimatedBuilder(
                  animation: _subtitleScaleAnimation,
                  builder: (context, child) {
                    return Opacity(
                      opacity: _subtitleScaleAnimation.value * 0.9,
                      child: Container(
                        padding: EdgeInsets.symmetric(horizontal: 40.w),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              "Read",
                              style: TextStyle(
                                fontSize: 20,
                                color: Colors.white.withAlpha(230),
                                fontWeight: FontWeight.w300,
                                letterSpacing: 2,
                                shadows: [
                                  Shadow(
                                    color: Colors.black.withAlpha(102),
                                    offset: Offset(1, 1),
                                    blurRadius: 2,
                                  ),
                                ],
                              ),
                            ),
                            Padding(
                              padding: EdgeInsets.symmetric(horizontal: 12),
                              child: Text(
                                "•",
                                style: TextStyle(
                                  fontSize: 18,
                                  color: Colors.amber.withAlpha(204),
                                  fontWeight: FontWeight.w300,
                                ),
                              ),
                            ),
                            Text(
                              "Learn",
                              style: TextStyle(
                                fontSize: 20,
                                color: Colors.white.withAlpha(230),
                                fontWeight: FontWeight.w300,
                                letterSpacing: 2,
                                shadows: [
                                  Shadow(
                                    color: Colors.black.withAlpha(102),
                                    offset: Offset(1, 1),
                                    blurRadius: 2,
                                  ),
                                ],
                              ),
                            ),
                            Padding(
                              padding: EdgeInsets.symmetric(horizontal: 12),
                              child: Text(
                                "•",
                                style: TextStyle(
                                  fontSize: 18,
                                  color: Colors.amber.withAlpha(204),
                                  fontWeight: FontWeight.w300,
                                ),
                              ),
                            ),
                            Text(
                              "Succeed",
                              style: TextStyle(
                                fontSize: 20,
                                color: Colors.white.withAlpha(230),
                                fontWeight: FontWeight.w300,
                                letterSpacing: 2,
                                shadows: [
                                  Shadow(
                                    color: Colors.black.withAlpha(204),
                                    offset: Offset(1, 1),
                                    blurRadius: 2,
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),

                SizedBox(height: 60),

                // loading:
                AnimatedBuilder(
                  animation: _fadeAnimation,
                  builder: (context, child) {
                    return Opacity(
                      opacity: _fadeAnimation.value * 0.7,
                      child: Column(
                        children: [
                          Container(
                            width: 52.w,
                            height: 52.h,
                            decoration: BoxDecoration(
                              color: Colors.transparent,
                              borderRadius: BorderRadius.circular(25),
                              border: Border.all(
                                color: Colors.amber.withAlpha(77),
                                width: 2,
                              ),
                            ),
                            child: CircularProgressIndicator(
                              valueColor: AlwaysStoppedAnimation<Color>(
                                Colors.amber.withAlpha(204),
                              ),
                              strokeWidth: 2,
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}