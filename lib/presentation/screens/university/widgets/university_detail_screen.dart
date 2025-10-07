import 'package:auto_size_text/auto_size_text.dart';
import 'package:ethub/core/constants/app_colors.dart';
import 'package:ethub/presentation/bloc/get_faculty_modules/get_faculty_modules_bloc.dart';
import 'package:ethub/presentation/screens/university/widgets/faculty_module_details.dart';
import 'package:ethub/presentation/widgets/custom_snacbar.dart';
import 'package:expandable_text/expandable_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_html/flutter_html.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../../../../data/model/faculty_model.dart';
import '../../../bloc/university_detail/university_detail_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../profile/screens/support/widgets/full_screen_image.dart';
import 'fab_button.dart';

class UniversityDetailScreen extends StatefulWidget {
  final int universityId;
  const UniversityDetailScreen({super.key, required this.universityId});

  @override
  State<UniversityDetailScreen> createState() => _UniversityDetailScreenState();
}

class _UniversityDetailScreenState extends State<UniversityDetailScreen> {
  bool isExpanded = false;
  final double collapsedHeight = 150.h;
  final ScrollController _scrollController = ScrollController();
  final GlobalKey _infoSectionKey = GlobalKey();

  List<bool> facultyExpandedStates = [];

  @override
  void initState() {
    super.initState();
    context.read<UniversityDetailBloc>().add(
      LoadUniversityDetail(widget.universityId),
    );
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  void _toggleExpansion() {
    if (isExpanded) {
      final RenderBox? renderBox = _infoSectionKey.currentContext?.findRenderObject() as RenderBox?;

      if (renderBox != null && _scrollController.hasClients) {
        final position = renderBox.localToGlobal(Offset.zero);
        final currentScrollOffset = _scrollController.offset;

        setState(() => isExpanded = false);

        WidgetsBinding.instance.addPostFrameCallback((_) {
          if (_scrollController.hasClients) {
            final targetOffset = currentScrollOffset - (MediaQuery.of(context).size.height - position.dy - 100.h);

            _scrollController.animateTo(
              targetOffset.clamp(0.0, _scrollController.position.maxScrollExtent),
              duration: Duration(milliseconds: 300),
              curve: Curves.easeInOut,
            );
          }
        });
      } else {
        setState(() => isExpanded = false);
      }
    } else {
      setState(() => isExpanded = true);
    }
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;

    return Scaffold(
      backgroundColor: colors.gray50,
      body: BlocBuilder<UniversityDetailBloc, UniversityDetailState>(
        builder: (context, state) {
          if (state is UniversityDetailLoading ||
              state is UniversityDetailInitial) {
            return const Center(child: CircularProgressIndicator());
          } else if (state is UniversityDetailError) {
            return Center(child: Text("Error: ${state.message}"));
          } else if (state is UniversityDetailLoaded) {
            final uni = state.university;

            facultyExpandedStates = List.generate(uni.faculties.length, (index) => index == 0);

            return AnnotatedRegion<SystemUiOverlayStyle>(
              value: SystemUiOverlayStyle.light,
              child: SafeArea(
                top: false,
                child: CustomScrollView(
                  controller: _scrollController,
                  slivers: [
                    SliverAppBar(
                      expandedHeight: 240.h,
                      floating: false,
                      pinned: true,
                      backgroundColor: colors.primary,
                      elevation: 0,
                      leading: IconButton(
                        icon: Icon(
                          Icons.arrow_back_ios,
                          color: colors.onPrimary,
                          size: 20.sp,
                        ),
                        onPressed: () => Navigator.pop(context),
                      ),
                      actions: [
                        IconButton(
                          icon: Icon(
                            Icons.share,
                            color: colors.onPrimary,
                            size: 22.sp,
                          ),
                          onPressed: () {},
                        ),
                      ],
                      flexibleSpace: FlexibleSpaceBar(
                        background: _buildHeaderContent(uni),
                      ),
                    ),

                    SliverToBoxAdapter(
                      child: Column(
                        children: [
                          _buildStatsSection(uni),
                          _buildInfoSection(uni),
                          _buildStatusSection(uni),
                          _buildFacultiesSection(uni),
                          _buildGallerySection(uni),
                          SizedBox(height: 100.h),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            );
          }
          return const SizedBox.shrink();
        },
      ),

      floatingActionButton: BlocBuilder<UniversityDetailBloc, UniversityDetailState>(
        builder: (context, state) {
          if (state is UniversityDetailLoaded) {
            return AnimatedApplyButton(
              isVisible: state.university.isAdmission,
              onPressed: () {
                CustomSnacbar.show(
                  context,
                  text: "You applied to ${state.university.name}",
                  isError: false,
                );
              },
            );
          }
          return SizedBox.shrink();
        },
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
    );
  }

  // header:
  Widget _buildHeaderContent(UniversityDetailModel uni) {
    final colors = context.colors;
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [colors.primary, colors.primaryLight],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          SizedBox(height: 60.h),

          // logo
          Container(
            width: 100.w,
            height: 100.w,
            decoration: BoxDecoration(
              color: colors.onPrimary,
              borderRadius: BorderRadius.circular(20.r),
              boxShadow: [
                BoxShadow(
                  color: colors.shadow.withOpacity(0.15),
                  blurRadius: 18.r,
                  offset: Offset(0, 6.h),
                )
              ],
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(20.r),
              child: Padding(
                padding: EdgeInsets.all(14.w),
                child: Image.network(
                  uni.logoUrl,
                  fit: BoxFit.contain,
                  errorBuilder: (c, e, s) => Icon(
                    Icons.school,
                    size: 50.sp,
                    color: colors.primary,
                  ),
                ),
              ),
            ),
          ),

          SizedBox(height: 18.h),

          // name:
          Expanded(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 26.w),
              child: AutoSizeText(
                uni.name,
                style: GoogleFonts.urbanist(
                  color: colors.onPrimary,
                  fontSize: 24.sp,
                  fontWeight: FontWeight.w700,
                ),
                textAlign: TextAlign.center,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                minFontSize: 16.sp,
                stepGranularity: 1.sp,
              ),
            ),
          ),

          SizedBox(height: 10.h),
        ],
      ),
    );
  }

  // stats:
  Widget _buildStatsSection(UniversityDetailModel uni) {
    final colors = context.colors;
    return Container(
      margin: EdgeInsets.all(18.w),
      padding: EdgeInsets.all(16.w),
      decoration: BoxDecoration(
        color: colors.onPrimary,
        borderRadius: BorderRadius.circular(18.r),
        boxShadow: [
          BoxShadow(
            color: colors.primary.withOpacity(0.08),
            blurRadius: 14.r,
            offset: Offset(0, 5.h),
          ),
        ],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _buildStatItem(uni.totalGrants.toString(), "Grant\no'rinlari", Icons.school),
          _buildVerticalDivider(),
          _buildStatItem(uni.totalContract.toString(), "Kontrakt\no'rinlari", Icons.account_balance),
          _buildVerticalDivider(),
          _buildStatItem(uni.faculties.length.toString(), "Fakultetlar", Icons.category),
          _buildVerticalDivider(),
          _buildStatItem(uni.order.toString(), "Reyting", Icons.star),
        ],
      ),
    );
  }

  Widget _buildStatItem(String number, String label, IconData icon) {
    final colors = context.colors;
    return Column(
      children: [
        Container(
          width: 44.w,
          height: 44.w,
          decoration: BoxDecoration(
            color: colors.accent.withOpacity(0.12),
            borderRadius: BorderRadius.circular(12.r),
          ),
          child: Icon(icon, color: colors.accent, size: 22.sp),
        ),

        SizedBox(height: 10.h),

        Text(
          number,
          style: GoogleFonts.urbanist(
            fontSize: 22.sp,
            fontWeight: FontWeight.bold,
            color: colors.primary,
          ),
        ),

        SizedBox(height: 6.h),

        Text(
          label,
          style: GoogleFonts.urbanist(
            fontSize: 13.sp,
            color: colors.gray500,
          ),
          textAlign: TextAlign.center,
        ),
      ],
    );
  }

  Widget _buildVerticalDivider() {
    return Container(
      height: 44.h,
      width: 1.w,
      color: context.colors.gray200,
    );
  }

  // info:
  Widget _buildInfoSection(UniversityDetailModel uni) {
    final colors = context.colors;
    return Container(
      key: _infoSectionKey,
      margin: EdgeInsets.symmetric(horizontal: 18.w),
      padding: EdgeInsets.all(22.w),
      decoration: BoxDecoration(
        color: colors.onPrimary,
        borderRadius: BorderRadius.circular(18.r),
        boxShadow: [
          BoxShadow(
            color: colors.primary.withOpacity(0.08),
            blurRadius: 14.r,
            offset: Offset(0, 5.h),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            spacing: 10.w,
            children: [
              Container(
                width: 6.w,
                height: 22.h,
                decoration: BoxDecoration(
                  color: colors.accent,
                  borderRadius: BorderRadius.circular(3.r),
                ),
              ),
              Text(
                "Overall Information",
                style: GoogleFonts.urbanist(
                  fontSize: 20.sp,
                  fontWeight: FontWeight.w600,
                  color: colors.primary,
                ),
              ),
            ],
          ),

          SizedBox(height: 22.h),

          // address:
          _buildInfoRow(Icons.location_city, "Address", uni.address),
          SizedBox(height: 18.h),
          Divider(color: colors.gray200, height: 1.h),
          SizedBox(height: 18.h),

          // web_site:
          _buildInfoRow(Icons.language, "Web-site", uni.website),
          SizedBox(height: 18.h),
          Divider(color: colors.gray200, height: 1.h),
          SizedBox(height: 18.h),

          // category:
          _buildInfoRow(Icons.category_outlined, "Category", uni.category),
          SizedBox(height: 22.h),

          // description:
          Container(
            padding: EdgeInsets.all(18.w),
            decoration: BoxDecoration(
              color: colors.gray50,
              borderRadius: BorderRadius.circular(14.r),
            ),
            child: Column(
              spacing: 8.h,
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                AnimatedSize(
                  duration: const Duration(milliseconds: 400),
                  curve: Curves.easeInOut,
                  alignment: Alignment.topCenter,
                  clipBehavior: Clip.hardEdge,
                  child: ConstrainedBox(
                    constraints: isExpanded
                        ? const BoxConstraints()
                        : BoxConstraints(maxHeight: collapsedHeight),
                    child: Html(
                      data: uni.description,
                      style: {
                        "h1": Style(
                          fontSize: FontSize(20.sp),
                          fontWeight: FontWeight.bold,
                          color: colors.blue,
                          fontFamily: GoogleFonts.urbanist().fontFamily,
                        ),
                        "p": Style(
                          fontSize: FontSize(15.sp),
                          color: colors.gray700,
                          lineHeight: LineHeight(1.6),
                          fontFamily: GoogleFonts.urbanist().fontFamily,
                        ),
                        "em": Style(
                          fontStyle: FontStyle.italic,
                          color: colors.gray700,
                        ),
                        "strong": Style(
                          fontWeight: FontWeight.w700,
                          color: colors.gray800,
                        ),
                      },
                    ),
                  ),
                ),
                GestureDetector(
                  onTap: _toggleExpansion,
                  child: Text(
                    isExpanded ? "Show less" : "Show more",
                    style: GoogleFonts.urbanist(
                      color: colors.blue,
                      fontWeight: FontWeight.w600,
                      fontSize: 15.sp,
                      decoration: TextDecoration.underline,
                      decorationColor: colors.blue,
                      decorationThickness: 1.5,
                    ),
                  ),
                )
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildInfoRow(IconData icon, String label, String value) {
    final colors = context.colors;
    return Row(
      spacing: 14.w,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: 44.w,
          height: 44.w,
          decoration: BoxDecoration(
            color: colors.primary.withOpacity(0.12),
            borderRadius: BorderRadius.circular(12.r),
          ),
          child: Icon(icon, color: colors.primary, size: 22.sp),
        ),

        Expanded(
          child: Column(
            spacing: 6.h,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: GoogleFonts.urbanist(
                  color: colors.gray500,
                  fontSize: 13.sp,
                  fontWeight: FontWeight.w500,
                ),
              ),

              Text(
                value,
                style: GoogleFonts.urbanist(
                  color: colors.gray800,
                  fontSize: 15.sp,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  // status_section:
  Widget _buildStatusSection(UniversityDetailModel uni) {
    final colors = context.colors;
    return Container(
      margin: EdgeInsets.all(18.w),
      padding: EdgeInsets.symmetric(vertical: 16.h, horizontal: 10.w),
      decoration: BoxDecoration(
        color: uni.isAdmission
            ? colors.success.withOpacity(0.12)
            : colors.gray100,
        borderRadius: BorderRadius.circular(14.r),
        border: Border.all(
          color: uni.isAdmission ? colors.success : colors.gray200,
          width: 1.w,
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            uni.isAdmission ? Icons.check_circle : Icons.cancel,
            color: uni.isAdmission ? colors.success : colors.alert,
            size: 20.sp,
          ),
          SizedBox(width: 8.w),
          Expanded(
            child: AutoSizeText(
              uni.isAdmission ? "Admission is open" : "Admission is closed",
              style: GoogleFonts.urbanist(
                color:
                    uni.isAdmission ? colors.success : colors.gray700,
                fontWeight: FontWeight.w600,
              ),
              maxLines: 1,
              minFontSize: 7.sp,
              stepGranularity: 1.sp,
            ),
          ),
        ],
      ),
    );
  }

  // faculty:
  Widget _buildFacultiesSection(UniversityDetailModel uni) {
    final colors = context.colors;
    return Container(
      margin: EdgeInsets.all(18.w),
      padding: EdgeInsets.all(22.w),
      decoration: BoxDecoration(
        color: colors.onPrimary,
        borderRadius: BorderRadius.circular(18.r),
        boxShadow: [
          BoxShadow(
            color: colors.primary.withOpacity(0.08),
            blurRadius: 14.r,
            offset: Offset(0, 5.h),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            spacing: 10.w,
            children: [
              Container(
                width: 6.w,
                height: 22.h,
                decoration: BoxDecoration(
                  color: colors.accent,
                  borderRadius: BorderRadius.circular(3.r),
                ),
              ),

              Text(
                "Faculties",
                style: GoogleFonts.urbanist(
                  fontSize: 20.sp,
                  fontWeight: FontWeight.w600,
                  color: colors.primary,
                ),
              ),
            ],
          ),

          ListView.separated(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: uni.faculties.length,
            separatorBuilder: (_, __) => SizedBox(height: 10.h),
            itemBuilder: (context, i) {
              final f = uni.faculties[i];
              return Container(
                decoration: BoxDecoration(
                  color: colors.gray50,
                  borderRadius: BorderRadius.circular(14.r),
                  border: Border.all(color: context.colors.scrim.withAlpha(80), width: 1.w),
                ),
                child: Theme(
                  data: Theme.of(context).copyWith(dividerColor: Colors.transparent),
                  child: ExpansionTile(
                    tilePadding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 6.h),
                    childrenPadding: EdgeInsets.all(18.w),
                    title: Row(
                      spacing: 14.w,
                      children: [
                        Container(
                          width: 40.w,
                          height: 40.w,
                          decoration: BoxDecoration(
                            color: colors.accent.withOpacity(0.12),
                            borderRadius: BorderRadius.circular(10.r),
                          ),
                          child: Icon(
                            Icons.school_outlined,
                            color: colors.accent,
                            size: 20.sp,
                          ),
                        ),

                        Expanded(
                          child: Text(
                            f.facultyName,
                            style: GoogleFonts.urbanist(
                              fontWeight: FontWeight.w600,
                              color: colors.gray800,
                              fontSize: 16.sp,
                            ),
                          ),
                        ),
                      ],
                    ),
                    children: [
                      Container(
                        padding: EdgeInsets.all(18.w),
                        decoration: BoxDecoration(
                          color: colors.onPrimary,
                          borderRadius: BorderRadius.circular(12.r),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              spacing: 14.w,
                              children: [
                                Expanded(
                                  child: _buildFacultyStatCard(
                                    Icons.school,
                                    f.grantPlaces.toString(),
                                    "Grants",
                                    colors.success,
                                  ),
                                ),

                                Expanded(
                                  child: _buildFacultyStatCard(
                                    Icons.account_balance_wallet,
                                    f.contractPlaces.toString(),
                                    "Contracts",
                                    colors.warning,
                                  ),
                                ),
                              ],
                            ),

                            SizedBox(height: 14.h),

                            Row(
                              children: [
                                Expanded(
                                  child: _buildFacultyStatCard(
                                    Icons.people,
                                    f.totalAdmitted.toString(),
                                    "All admission",
                                    colors.accent,
                                  ),
                                ),
                                SizedBox(width: 14.w),
                                Expanded(
                                  child: _buildFacultyStatCard(
                                    Icons.payments,
                                    f.contractPricePerYear,
                                    "Annual price",
                                    colors.primary,
                                  ),
                                ),
                              ],
                            ),

                            SizedBox(height: 18.h),

                            // modules:
                            GestureDetector(
                              onTap: () {
                                context.read<FacultyModulesBloc>().add(
                                  LoadFacultyModules(universityFacultyId: uni.faculties[i].facultyId),
                                );
                                Navigator.push(
                                  context,
                                  PageRouteBuilder(
                                    transitionDuration: const Duration(milliseconds: 600),
                                    pageBuilder: (_, __, ___) => FacultyModuleDetails(
                                      faculty: uni.faculties[i].facultyName,
                                      facultyId: uni.faculties[i].facultyId,
                                    ),
                                    transitionsBuilder: (_, animation, __, child) {
                                      const begin = Offset(1.0, 0.0);
                                      const end = Offset.zero;
                                      const curve = Curves.easeInOut;

                                      final tween =
                                          Tween(begin: begin, end: end).chain(CurveTween(curve: curve));
                                      return SlideTransition(position: animation.drive(tween), child: child);
                                    },
                                  ),
                                );
                              },
                              child: Container(
                                padding: EdgeInsets.symmetric(vertical: 12.h, horizontal: 20.w),
                                decoration: BoxDecoration(
                                  gradient: LinearGradient(
                                    colors: [context.colors.primary, context.colors.secondary],
                                    begin: Alignment.topLeft,
                                    end: Alignment.bottomRight,
                                  ),
                                  borderRadius: BorderRadius.circular(14.r),
                                  boxShadow: [
                                    BoxShadow(
                                      color: context.colors.primary.withOpacity(0.25),
                                      blurRadius: 12,
                                      offset: const Offset(0, 6),
                                    ),
                                  ],
                                ),
                                child: Row(
                                  children: [
                                    Expanded(
                                      child: Center(
                                        child: Text(
                                          "Show Faculty Modules",
                                          style: GoogleFonts.urbanist(
                                            fontWeight: FontWeight.w600,
                                            color: colors.onPrimary,
                                            fontSize: 16.sp,
                                          ),
                                        ),
                                      ),
                                    ),

                                    SvgPicture.asset(
                                      "assets/icons/arrow_right.svg",
                                      colorFilter: ColorFilter.mode(
                                        context.colors.onPrimary,
                                        BlendMode.srcIn,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),

                            SizedBox(height: 18.h),

                            ExpandableText(
                              f.description,
                              animation: true,
                              expandText: 'Show more',
                              collapseText: 'Show less',
                              maxLines: 1,
                              linkColor: colors.blue,
                              style: GoogleFonts.urbanist(
                                color: colors.gray700,
                                height: 1.5,
                                fontSize: 15.sp,
                              ),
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
        ],
      ),
    );
  }

  Widget _buildFacultyStatCard(
      IconData icon, String value, String label, Color color) {
    return Container(
      padding: EdgeInsets.all(14.w),
      decoration: BoxDecoration(
        color: color.withOpacity(0.08),
        borderRadius: BorderRadius.circular(10.r),
        border: Border.all(color: color.withOpacity(0.4), width: 1.w),
      ),
      child: Column(
        spacing: 8.h,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            spacing: 8.w,
            children: [
              Icon(icon, size: 18.sp, color: color),

              Expanded(
                child: Text(
                  label,
                  style: GoogleFonts.urbanist(
                    fontSize: 12.sp,
                    color: context.colors.gray500,
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),

          AutoSizeText(
            value,
            style: GoogleFonts.urbanist(
              fontWeight: FontWeight.bold,
              color: color,
              fontSize: 16.sp

            ),
            textAlign: TextAlign.center,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            minFontSize: 12.sp,
            stepGranularity: 1.sp,
          ),
        ],
      ),
    );
  }

  // gallery:
  Widget _buildGallerySection(UniversityDetailModel uni) {
    final colors = context.colors;
    return Container(
      margin: EdgeInsets.all(18.w),
      padding: EdgeInsets.all(22.w),
      decoration: BoxDecoration(
        color: colors.onPrimary,
        borderRadius: BorderRadius.circular(18.r),
        boxShadow: [
          BoxShadow(
            color: colors.primary.withOpacity(0.08),
            blurRadius: 14.r,
            offset: Offset(0, 5.h),
          ),
        ],
      ),
      child: Column(
        spacing: 22.h,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            spacing: 10.w,
            children: [
              Container(
                width: 6.w,
                height: 22.h,
                decoration: BoxDecoration(
                  color: colors.accent,
                  borderRadius: BorderRadius.circular(3.r),
                ),
              ),

              Text(
                "Gallery",
                style: GoogleFonts.urbanist(
                  fontSize: 20.sp,
                  fontWeight: FontWeight.w600,
                  color: colors.primary,
                ),
              ),
            ],
          ),

          SizedBox(
            height: 130.h,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemCount: uni.imageUrls.length,
              separatorBuilder: (_, __) => SizedBox(width: 14.w),
              itemBuilder: (context, index) {
                return ClipRRect(
                  borderRadius: BorderRadius.circular(14.r),
                  child: AspectRatio(
                    aspectRatio: 16 / 9,
                    child: Stack(
                      fit: StackFit.expand,
                      children: [
                        GestureDetector(
                          onTap: () {
                            FullscreenImage(url: uni.imageUrls[index]);
                          },
                          child: Image.network(
                            uni.imageUrls[index],
                            fit: BoxFit.cover,
                            errorBuilder: (c, e, s) {
                              return Container(
                                color: colors.gray200,
                                child: Icon(
                                  Icons.broken_image,
                                  color: colors.gray500,
                                  size: 28.sp,
                                ),
                              );
                            },
                          ),
                        ),

                        Positioned(
                          bottom: 8.h,
                          right: 8.w,
                          child: Container(
                            padding: EdgeInsets.symmetric(
                                horizontal: 8.w, vertical: 4.h),
                            decoration: BoxDecoration(
                              color: colors.shadow.withOpacity(0.6),
                              borderRadius: BorderRadius.circular(12.r),
                            ),
                            child: Text(
                              "${index + 1}/${uni.imageUrls.length}",
                              style: GoogleFonts.urbanist(
                                color: colors.onPrimary,
                                fontSize: 12.sp,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

}

