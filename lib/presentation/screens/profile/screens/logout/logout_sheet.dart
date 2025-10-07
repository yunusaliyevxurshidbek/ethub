import 'package:ethub/core/constants/app_colors.dart';
import 'package:ethub/core/utils/my_shared_preferences.dart';
import 'package:ethub/presentation/widgets/custom_snacbar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../../../domain/repository/logout_repository.dart';

class LogoutBottomSheet extends StatefulWidget {
  const LogoutBottomSheet({super.key});

  static Future<void> show(BuildContext context) async {
    return showModalBottomSheet<void>(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (context) => const LogoutBottomSheet(),
    );
  }

  @override
  State<LogoutBottomSheet> createState() => _LogoutBottomSheetState();
}

class _LogoutBottomSheetState extends State<LogoutBottomSheet> {
  bool isLoading = false;
  static  Color primaryColor = Color(0xFF051650);

  final logoutRepo = LogoutRepository();

  Future<void> _handleLogout() async {
    setState(() {
      isLoading = true;
    });

    try {
      await logoutRepo.logout();

      await MySharedPreferences.clearAll();

      if (mounted) {
        context.go("/splash");
      }
    } catch(e) {
      if (mounted) {
        CustomSnacbar.show(
          context,
          text: "Logout failed $e",
        );
      }
    } finally {
      if (mounted) {
        setState(() {
          isLoading = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration:  BoxDecoration(
        color: context.colors.onPrimary,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(20.r),
          topRight: Radius.circular(20.r),
        ),
      ),
      padding:  EdgeInsets.all(24.sp),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 40,
            height: 4,
            margin: const EdgeInsets.only(bottom: 24),
            decoration: BoxDecoration(
              color: Colors.grey[300],
              borderRadius: BorderRadius.circular(2),
            ),
          ),

          // icon:
          Container(
            width: 65.w,
            height: 65.h,
            decoration: BoxDecoration(
              color: primaryColor.withAlpha(25),
              shape: BoxShape.circle,
            ),
            child:  Icon(
              Icons.logout,
              color: primaryColor,
              size: 28.sp,
            ),
          ),

          const SizedBox(height: 20),

          // title:
          Text(
            "Logout",
            style: GoogleFonts.urbanist(
              fontSize: 24.sp,
              fontWeight: FontWeight.w700,
              color: Colors.black87,
            ),
          ),

          const SizedBox(height: 12),

          // description:
           Text(
            'Are you sure you want to logout?',
            textAlign: TextAlign.center,
            style: GoogleFonts.urbanist(
              fontSize: 16.sp,
              color: context.colors.greyScale600,
              fontWeight: FontWeight.w600,
            ),
          ),

          const SizedBox(height: 32),

          // buttons:
          Row(
            children: [
              Expanded(
                child: OutlinedButton(
                  onPressed: isLoading ? null : () => Navigator.pop(context),
                  style: OutlinedButton.styleFrom(
                    padding:  EdgeInsets.symmetric(vertical: 16.h),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12.r),
                    ),
                    side: BorderSide(color: Colors.grey[300]!),
                  ),
                  child:  Text(
                    'Cancel',
                    style: GoogleFonts.urbanist(
                      fontSize: 17.sp,
                      fontWeight: FontWeight.w700,
                      color: context.colors.grey500,
                    ),
                  ),
                ),
              ),

              const SizedBox(width: 16),

              Expanded(
                child: ElevatedButton(
                  onPressed: isLoading ? null : _handleLogout,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: primaryColor,
                    padding:  EdgeInsets.symmetric(vertical: 16.h),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12.r),
                    ),
                    elevation: 0,
                  ),
                  child: isLoading
                      ?  SizedBox(
                    width: 22.w,
                    height: 22.h,
                    child: CircularProgressIndicator(
                      strokeWidth: 2,
                      valueColor: AlwaysStoppedAnimation<Color>(context.colors.onPrimary),
                    ),
                  )
                      : Text(
                    'Logout',
                    style: GoogleFonts.urbanist(
                      fontSize: 17.sp,
                      color: context.colors.onPrimary,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ),
            ],
          ),

          SizedBox(height: MediaQuery.of(context).padding.bottom + 16),
        ],
      ),
    );
  }
}
