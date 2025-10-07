import 'package:ethub/core/constants/app_colors.dart';
import 'package:ethub/presentation/bloc/support/thread_bloc.dart';
import 'package:ethub/presentation/screens/profile/screens/support/widgets/support_category_container.dart';
import 'package:ethub/presentation/widgets/custom_arrow_icon.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lottie/lottie.dart';
import '../../../../../core/services/log_service.dart';

class SupportSelectCategory extends StatefulWidget {
  const SupportSelectCategory({super.key});

  @override
  State<SupportSelectCategory> createState() => _SupportSelectCategoryState();
}

class _SupportSelectCategoryState extends State<SupportSelectCategory> {
  final categories = [
    "Technical",
    "Billing",
    "Tests",
    "Contract",
    "Advertising",
    "University",
    "Certificates",
    "Other",
  ];
  int? selectedIndex;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: context.colors.onPrimary,
      appBar: AppBar(
        backgroundColor: context.colors.onPrimary,
        surfaceTintColor: context.colors.onPrimary,
        leading: Padding(
          padding: EdgeInsets.all(10),
          child: CustomArrowIcon(
            icon: "assets/icons/arrow_left.svg",
            onTap: () => context.pop(context),
          ),
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 16.h),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // animation:
              Lottie.asset("assets/animations/support.json", repeat: false),

              Text(
                "What do you need help with?",
                style: GoogleFonts.urbanist(
                  fontSize: 22.sp,
                  fontWeight: FontWeight.w700,
                  color: context.colors.primary,
                ),
              ),

              SizedBox(height: 20.h),

              // categories:
              GridView.builder(
                shrinkWrap: true,
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 15.w,
                  mainAxisSpacing: 15.h,
                  childAspectRatio: 2.5,
                ),
                itemCount: categories.length,
                itemBuilder: (context, index) {
                  final category = categories[index];
                  return SupportCategoryContainer(
                    onTap: () {
                      setState(() {
                        selectedIndex = index;
                      });
                    },
                    title: category,
                    isSelected: selectedIndex == index,
                  );
                },
              ),
            ],
          ),
        ),
      ),
      floatingActionButton: selectedIndex != null
          ? FloatingActionButton(
              onPressed: () {
                final category = categories[selectedIndex!].toLowerCase();
                LogService.i(category);
                context.read<ThreadBloc>().add(
                  CreateThread(category: category, body: "Hello, I need help"),
                );
                context.push("/support_chat_page");
              },
              backgroundColor: context.colors.primary,
              child: SvgPicture.asset(
                "assets/icons/arrow_right.svg",
                colorFilter: ColorFilter.mode(
                  context.colors.onPrimary,
                  BlendMode.srcIn,
                ),
              ),
            )
          : null,
    );
  }
}
