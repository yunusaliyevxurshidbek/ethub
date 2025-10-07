import 'package:easy_localization/easy_localization.dart';
import 'package:ethub/core/constants/app_colors.dart';
import 'package:ethub/presentation/screens/profile/profile.dart';
import 'package:ethub/presentation/screens/test/test.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../main.dart';
import '../home/home.dart';
import '../library/widgets/library_splash.dart';
import '../university/university.dart';

class MainPage extends StatefulWidget {
  const MainPage({super.key});

  @override
  State<MainPage> createState() => _MainPageState();
}

final pages = [const Home(), Test(), const University(),  LibrarySplash(),  Profile()];
class _MainPageState extends State<MainPage> {
  int currentIndex = 0;

  @override
  void initState() {
    super.initState();
    tabNotifier.addListener(() {
      setState(() {
        currentIndex = tabNotifier.value;
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: context.colors.onPrimary,
      body: pages[currentIndex],
      bottomNavigationBar: currentIndex == 3
      ? null
      : BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        currentIndex: currentIndex,
        onTap: (index) {
          setState(() => currentIndex = index);
          tabNotifier.value = index;
          },
        backgroundColor: context.colors.onPrimary,
        showUnselectedLabels: true,
        selectedLabelStyle: GoogleFonts.urbanist(
          fontSize: 12.sp,
          color: context.colors.primary,
          fontWeight: FontWeight.w600,
        ),
        unselectedLabelStyle: GoogleFonts.urbanist(
          fontSize: 12.sp,
          color: Colors.black.withValues(alpha: 0.4),
          fontWeight: FontWeight.w600,
        ),
        elevation: 5,
        items: [
          //! home:
          BottomNavigationBarItem(
            icon: SvgPicture.asset(
              "assets/icons/home.svg",
              colorFilter: ColorFilter.mode(
                context.colors.grey500,
                BlendMode.srcIn,
              ),
            ),
            activeIcon: SvgPicture.asset(
              "assets/icons/home.svg",
              colorFilter: ColorFilter.mode(context.colors.primary, BlendMode.srcIn),
            ),
            label: "Home".tr(),
            backgroundColor: context.colors.onPrimary,
          ),

          //! test:
          BottomNavigationBarItem(
            icon: SvgPicture.asset(
              "assets/icons/test.svg",
            ),
            activeIcon: SvgPicture.asset(
              "assets/icons/test.svg",
              colorFilter: ColorFilter.mode(context.colors.primary, BlendMode.srcIn),
            ),
            label: "Test".tr(),
            backgroundColor: context.colors.onPrimary,
          ),

          //! university:
          BottomNavigationBarItem(
            icon: SvgPicture.asset(
              "assets/icons/university.svg",
            ),
            activeIcon: SvgPicture.asset(
              "assets/icons/university.svg",
              colorFilter: ColorFilter.mode(context.colors.primary, BlendMode.srcIn),
            ),
            label: "University".tr(),
            backgroundColor: context.colors.onPrimary,
          ),

          //! library:
          BottomNavigationBarItem(
            icon: SvgPicture.asset(
              "assets/icons/library.svg",
            ),
            activeIcon: SvgPicture.asset(
              "assets/icons/library.svg",
              colorFilter: ColorFilter.mode(context.colors.primary, BlendMode.srcIn),
            ),
            label: "Library".tr(),
            backgroundColor: context.colors.onPrimary,
          ),

          //! profile:
          BottomNavigationBarItem(
            icon: SvgPicture.asset(
              "assets/icons/profile.svg",
            ),
            activeIcon: SvgPicture.asset(
              "assets/icons/profile.svg",
              colorFilter: ColorFilter.mode(context.colors.primary, BlendMode.srcIn),
            ),
            label: "Profile".tr(),
            backgroundColor: context.colors.onPrimary,
          ),
        ],
      ),
    );
  }
}
