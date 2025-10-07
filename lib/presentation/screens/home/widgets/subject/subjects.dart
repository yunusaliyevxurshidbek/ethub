import 'package:ethub/core/services/api_service.dart';
import 'package:ethub/core/services/log_service.dart';
import 'package:ethub/domain/repository/subject_repository.dart';
import 'package:ethub/presentation/bloc/subject/subject_bloc.dart';
import 'package:ethub/presentation/screens/home/widgets/subject/subject_container.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:shimmer/shimmer.dart';

class Subjects extends StatelessWidget {
  const Subjects({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => SubjectBloc(SubjectRepository(ApiService().dio))..add(LoadSubjects()),
      child: BlocBuilder<SubjectBloc, SubjectState>(
        builder: (context, state) {
          if (state is SubjectLoading) {
            return buildShimmerRow();
          } else if (state is SubjectLoaded) {
            LogService.w('UI received subjects: ${state.subjects}');
            final subjects = state.subjects;
            return SizedBox(
              height: MediaQuery.of(context).size.height * 0.18.h,
              child: ListView.separated(
                shrinkWrap: true,
                scrollDirection: Axis.horizontal,
                itemCount: subjects.length,
                separatorBuilder: (context, index) => SizedBox(width: 15.w),
                itemBuilder: (context, index) {
                  final subject = subjects[index];
                  final bgImage = subject.image_url?.isNotEmpty == true
                      ? subject.image_url!
                      : "https://picsum.photos/250?image=9";
                  return SubjectContainer(
                    name: subject.name,
                    imageUrl: bgImage,
                  );
                },
              ),
            );
          } else if (state is SubjectError) {
            return SizedBox(
              height: 150.h,
              child: Center(
                child: Text('Error occured: ${state.message}'),
              ),
            );
          }
          return SizedBox.shrink();
        },
      ),
    );
  }
}

Widget buildShimmerRow() {
  return Shimmer.fromColors(
    baseColor: Colors.grey[300]!,
    highlightColor: Colors.grey[100]!,
    child: SizedBox(
      height: 150.h,
      child: Row(
        spacing: 15.w,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: List.generate(3, (index) {
            return Expanded(
              child: Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12.r),
                ),
              ),
            );
          },
        )
      ),
    ),
  );
}