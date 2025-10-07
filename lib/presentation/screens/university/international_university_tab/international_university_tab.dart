import 'dart:async';
import 'package:ethub/core/constants/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lottie/lottie.dart';
import '../../../bloc/university/university_bloc.dart';
import '../widgets/custom_search_field.dart';
import '../widgets/custom_university_container.dart';
import '../widgets/university_detail_screen.dart';

class InternationalUniversityTab extends StatefulWidget {
  const InternationalUniversityTab({super.key});

  @override
  State<InternationalUniversityTab> createState() => _InternationalUniversityTabState();
}

class _InternationalUniversityTabState extends State<InternationalUniversityTab> {
  final _searchController = TextEditingController();
  Timer? _debounce;

  @override
  void initState() {
    super.initState();
    context.read<UniversityBloc>().add(LoadUniversities(category: "international"));
  }

  void _onSearchChanged(String query) {
    if (_debounce?.isActive ?? false) _debounce!.cancel();

    _debounce = Timer(const Duration(milliseconds: 500), () {
      context.read<UniversityBloc>().add(
        LoadUniversities(
          category: "international",
          nameFilter: query.isNotEmpty ? query : null,
        )
      );
    });
  }
  @override
  void dispose() {
    _searchController.dispose();
    _debounce?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        spacing: 20.h,
        children: [
          // search_universities:
          CustomSearchField(
            controller: _searchController,
            hintText: "Search university...",
            onChanged: _onSearchChanged,
          ),

          // universities_list:
          BlocBuilder<UniversityBloc, UniversityState>(
            builder: (context, state) {
              if (state is UniversityLoading) {
                return CircularProgressIndicator();
              } else if (state is UniversityLoaded) {
                final universities = state.universities;
                if (universities.isEmpty) {
                  return Column(
                    spacing: 20.h,
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Lottie.asset(
                        "assets/animations/not_found.json",
                        repeat: true,
                      ),

                      Text("Universities not found!",style: GoogleFonts.urbanist(
                        fontWeight: FontWeight.w700,
                        color: context.colors.greyScale600,
                        fontSize: 20.sp,
                      ),
                        textAlign: TextAlign.center,
                      ),
                    ],
                  );
                } else {
                  return ListView.separated(
                    shrinkWrap: true,
                    physics: NeverScrollableScrollPhysics(),
                    itemCount: universities.length,
                    separatorBuilder: (context, index) => SizedBox(height: 15.h),
                    itemBuilder: (context, index) {
                      final uni = universities[index];
                      return UniversityContainer(
                        logo: uni.logoUrl,
                        name: uni.name,
                        onTap: () => Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => UniversityDetailScreen(universityId: uni.id)),
                        ),
                      );
                    },
                  );
                }
              } else if (state is UniversityError) {
                return Center(child: Text(state.message));
              }
              return SizedBox.shrink();
            },
          ),
        ],
      ),
    );
  }
}
