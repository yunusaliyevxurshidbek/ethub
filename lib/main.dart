import 'package:ethub/core/services/api_service.dart';
import 'package:ethub/domain/repository/device_session_repository.dart';
import 'package:ethub/domain/repository/get_districts_repository.dart';
import 'package:ethub/domain/repository/get_faculty_modules_repository.dart';
import 'package:ethub/domain/repository/get_regions_repository.dart';
import 'package:ethub/domain/repository/get_user_profile_repository.dart';
import 'package:ethub/domain/repository/support_repository.dart';
import 'package:ethub/domain/repository/university_repository.dart';
import 'package:ethub/domain/repository/update_user_profile_details.dart';
import 'package:ethub/domain/repository/wallet_repository.dart';
import 'package:ethub/presentation/bloc/device_sessions/device_sessions_bloc.dart';
import 'package:ethub/presentation/bloc/get_districts/districts_bloc.dart';
import 'package:ethub/presentation/bloc/get_districts/districts_event.dart';
import 'package:ethub/presentation/bloc/get_faculty_modules/get_faculty_modules_bloc.dart';
import 'package:ethub/presentation/bloc/get_regions/region_bloc.dart';
import 'package:ethub/presentation/bloc/get_regions/region_event.dart';
import 'package:ethub/presentation/bloc/get_user_profile_details/user_profile_bloc.dart';
import 'package:ethub/presentation/bloc/support/thread_bloc.dart';
import 'package:ethub/presentation/bloc/theme/theme_cubit.dart';
import 'package:ethub/presentation/bloc/university/university_bloc.dart';
import 'package:ethub/presentation/bloc/university_detail/university_detail_bloc.dart';
import 'package:ethub/presentation/bloc/update_user_profile/update_address/update_user_address_bloc.dart';
import 'package:ethub/presentation/bloc/update_user_profile/update_user_personal_details/update_user_profile_bloc.dart';
import 'package:ethub/presentation/bloc/wallet_history/wallet_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'core/constants/app_colors.dart';
import 'core/router.dart';
import 'core/utils/my_shared_preferences.dart';
import 'domain/repository/university_detail_repository.dart';

final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();
final ValueNotifier<int> tabNotifier = ValueNotifier<int>(0);

void main() async{
  WidgetsFlutterBinding.ensureInitialized();
  await MySharedPreferences.init();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => ThemeCubit()),
        BlocProvider(create: (_) => DistrictsBloc(GetDistrictRepository(ApiService().dio))),
        BlocProvider(create: (_) => UserProfileBloc(GetUserProfileDetailsRepository())..add(FetchUserProfileDetails())),
        BlocProvider(create: (_) => UpdateUserProfileBloc(UpdateUserProfileDetailsRepository())),
        BlocProvider(create: (_) => UpdateUserAddressBloc(UpdateUserProfileDetailsRepository())),
        BlocProvider(create: (_) => RegionBloc(GetRegionsRepository(ApiService().dio))..add(LoadRegions()),),
        BlocProvider(create: (_) => DeviceSessionsBloc(DeviceSessionsRepository())..add(LoadDeviceSessions())),
        BlocProvider(create: (_) => ThreadBloc(SupportRepository())),
        BlocProvider(create: (_) => UniversityBloc(UniversityRepository(ApiService().dio))),
        BlocProvider(create: (_) => UniversityDetailBloc(UniversityDetailRepository(ApiService()))),
        BlocProvider(create: (_) => FacultyModulesBloc(GetFacultyModulesRepository())),
      ],
      child: ScreenUtilInit(
        designSize: const Size(430, 932),
        child: BlocBuilder<ThemeCubit, ThemeMode>(
          builder: (context, themeMode) {
            return MaterialApp.router(
              routerConfig: router,
              debugShowCheckedModeBanner: false,
              theme: AppTheme.light,
              darkTheme: AppTheme.dark,
              themeMode: themeMode,
            );
          },
        ),
      ),
    );
  }
}

// // Telefon raqamini saqlash
// String phoneNumber = '998901234567'; // TextField'dan olingan raqam
// await MySharedPreferences.setUserPhoneNumber(phoneNumber);

//// Telefon raqamini olish
// String? savedPhoneNumber = MySharedPreferences.getUserPhoneNumber();
// if (savedPhoneNumber != null) {
//   print('Saqlangan telefon raqami: $savedPhoneNumber');
// } else {
//   print('Telefon raqami topilmadi.');
// }