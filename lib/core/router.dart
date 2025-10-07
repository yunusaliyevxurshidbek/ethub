import 'package:ethub/presentation/screens/auth/all_set/all_set.dart';
import 'package:ethub/presentation/screens/auth/enter_user_info/enter_academic_details.dart';
import 'package:ethub/presentation/screens/auth/forgot_password/enter_otp_code.dart';
import 'package:ethub/presentation/screens/auth/forgot_password/forgot_password.dart';
import 'package:ethub/presentation/screens/auth/forgot_password/new_password.dart';
import 'package:ethub/presentation/screens/auth/sign_in/sign_in.dart';
import 'package:ethub/presentation/screens/auth/sign_up/sign_up.dart';
import 'package:ethub/presentation/screens/library/widgets/book_info.dart';
import 'package:ethub/presentation/screens/main/main_page.dart';
import 'package:ethub/presentation/screens/profile/profile.dart';
import 'package:ethub/presentation/screens/profile/screens/device_sessions/device_sessions.dart';
import 'package:ethub/presentation/screens/profile/screens/language/language.dart';
import 'package:ethub/presentation/screens/profile/screens/support/support_select_category.dart';
import 'package:ethub/presentation/screens/profile/screens/support/support_chat_page.dart';
import 'package:ethub/presentation/screens/test/widgets/otm_test/otm_test.dart';
import 'package:ethub/presentation/screens/university/widgets/faculty_module_details.dart';
import 'package:ethub/presentation/screens/university/widgets/university_detail_screen.dart';
import 'package:go_router/go_router.dart';
import '../presentation/screens/auth/enter_user_info/enter_personal_details.dart';
import '../presentation/screens/auth/sign_up/verify_number.dart';
import '../presentation/screens/library/library.dart';
import '../presentation/screens/library/widgets/library_splash.dart';
import '../presentation/screens/profile/screens/my_address/profile_my_address.dart';
import '../presentation/screens/profile/screens/payment/payment/payment.dart';
import '../presentation/screens/profile/screens/payment/payment_history/payment_history.dart';
import '../presentation/screens/profile/screens/personal_details/profile_personal_details.dart';
import '../presentation/screens/profile/screens/wallet/wallet.dart';
import '../presentation/screens/splash/splash.dart';

final router = GoRouter(
  initialLocation: "/splash",   // splash
  routes: [
    GoRoute(
      name: "splash",
      path: "/splash",
      builder: (context,state) =>  const Splash(),
    ),
    GoRoute(
      name: "sign_up",
      path: "/sign_up",
      builder: (context,state) => const SignUp(),
    ),
    GoRoute(
      name: "sign_in",
      path: "/sign_in",
      builder: (context,state) => const SignIn(),
    ),
    GoRoute(
      name: "forgot_password",
      path: "/forgot_password",
      builder: (context,state) => const ForgotPassword(),
    ),
    GoRoute(
      name: "enter_otp_code",
      path: "/enter_otp_code",
      builder: (context,state) => const EnterOtpCode(),
    ),
    GoRoute(
      name: "verify_number",
      path: "/verify_number",
      builder: (context,state) => const VerifyNumber(),
    ),
    GoRoute(
      name: "new_password",
      path: "/new_password",
      builder: (context,state) => const NewPassword(),
    ),
    GoRoute(
      name: "enter_personal_details",
      path: "/enter_personal_details",
      builder: (context, state) => const EnterPersonalDetails(),
    ),
    GoRoute(
      name: "enter_academic_details",
      path: "/enter_academic_details",
      builder: (context, state) => const EnterAcademicDetails(),
    ),
    GoRoute(
      name: 'all_set',
      path: '/all_set',
      builder: (context, state) {
        final String? title = state.extra as String?;
        return AllSet(title: title);
      },
    ),
    GoRoute(
      name: "/",
      path: "/",
      builder: (context, state) => const MainPage(),
    ),
    GoRoute(
      name: "/otm_test",
      path: "/otm_test",
      builder: (context, state) =>  OtmTest(),
    ),
    GoRoute(
      name: "/library",
      path: "/library",
      builder: (context, state) => Library(),
    ),
    GoRoute(
      name: "/book_info",
      path: "/book_info",
      builder: (context, state) =>  BookInfo(bookId: '0',),
    ),
    GoRoute(
      name: "/library_splash",
      path: "/library_splash",
      builder: (context, state) => LibrarySplash(),
    ),
    GoRoute(
      name: "/profile_personal_details",
      path: "/profile_personal_details",
      builder: (context, state) =>  ProfilePersonalDetails(),
    ),
    GoRoute(
      name: "/profile_my_address",
      path: "/profile_my_address",
      builder: (context, state) =>  ProfileMyAddress(),
    ),
    GoRoute(
      name: "/profile",
      path: "/profile",
      builder: (context, state) =>  Profile(),
    ),
    GoRoute(
      name: "/wallet",
      path: "/wallet",
      builder: (context, state) =>  Wallet(),
    ),
    GoRoute(
      name: "/payment_history",
      path: "/payment_history",
      builder: (context, state) =>  PaymentHistoryPage(),
    ),
    GoRoute(
      name: "/payment",
      path: "/payment",
      builder: (context, state) =>  Payment(),
    ),
    GoRoute(
      name: "/language",
      path: "/language",
      builder: (context, state) =>  Language(),
    ),
    GoRoute(
      name: "/device_session",
      path: "/device_session",
      builder: (context, state) =>  DeviceSessionsPage(),
    ),
    GoRoute(
      name: "/support",
      path: "/support",
      builder: (context, state) =>  SupportSelectCategory(),
    ),
    GoRoute(
      name: "/support_chat_page",
      path: "/support_chat_page",
      builder: (context, state) =>  SupportChatPage(),
    ),
    GoRoute(
      name: "/support_select_category",
      path: "/support_select_category",
      builder: (context, state) =>  SupportSelectCategory(),
    ),

    // GoRoute(
    //   name: "reset_pending",
    //   path: "/reset_pending",
    //   builder: (context, state) {
    //     final email = state.extra as String;
    //     return ResetPendingPage(email: email);
    //   }
    // ),

  ],
);
