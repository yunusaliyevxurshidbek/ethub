import 'package:ethub/presentation/screens/home/widgets/university/university_custom_container.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../bloc/university/university_bloc.dart';
import '../../../university/widgets/university_detail_screen.dart';
import 'shimmer_effect.dart';

class UniversityListScreen extends StatefulWidget {
  const UniversityListScreen({super.key});

  @override
  State<UniversityListScreen> createState() => _UniversityListScreenState();
}

class _UniversityListScreenState extends State<UniversityListScreen> {
  @override
  void initState() {
    super.initState();
    context.read<UniversityBloc>().add(LoadUniversities(isSubscribed: true));
  }
  @override
  Widget build(BuildContext context) {
    return BlocBuilder<UniversityBloc, UniversityState>(
      builder: (context, state) {
        if (state is UniversityLoading) {
          return SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              spacing: 10.sp,
              children: [
                buildShimmerContainer(context),
                buildShimmerContainer(context),
              ],
            ),
          );
        } else if (state is UniversityError) {
          return Center(child: Text('Error: ${state.message}'));
        } else if (state is UniversityLoaded) {
          final universities = state.universities;
          return SizedBox(
            height: 160.h,
            child: ListView.builder(
              shrinkWrap: true,
              scrollDirection: Axis.horizontal,
              itemCount: universities.length,
              itemBuilder: (context, index) {
                final uni = universities[index];
                final bgImage = uni.imageUrls.isNotEmpty
                    ? uni.imageUrls.first
                    : 'assets/images/university_default.jpg';
                final logo = uni.logoUrl.isNotEmpty
                    ? uni.logoUrl
                    : 'assets/images/university_default_logo.png';
                final shortName = _makeShortName(uni.name);

                return Padding(
                  padding: EdgeInsets.only(right: 16.w),
                  child: UniversityCustomContainer(
                    backgroundImage: bgImage,
                    university_short: shortName,
                    university_name: uni.name,
                    logo: logo,
                    onTap: () => Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => UniversityDetailScreen(universityId: uni.id)),
                    ),
                  ),
                );
              },
            ),
          );
        }
        return const SizedBox.shrink();
      },
    );
  }

  String _makeShortName(String name) {
    final words = name.split(' ');
    if (words.length == 1) return words.first.substring(0, 1).toUpperCase();
    return words.map((e) => e.isNotEmpty ? e[0] : '').join().toUpperCase();
  }
}
