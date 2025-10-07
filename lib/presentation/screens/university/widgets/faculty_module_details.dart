import 'package:ethub/core/constants/app_colors.dart';
import 'package:ethub/presentation/screens/university/widgets/filter_bottom_sheet.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lottie/lottie.dart';
import '../../../../data/model/faculty_modules_model.dart';
import '../../../bloc/get_faculty_modules/get_faculty_modules_bloc.dart';

class FacultyModuleDetails extends StatefulWidget {
  final String faculty;
  final int facultyId;
  const FacultyModuleDetails({super.key, required this.faculty, required this.facultyId});

  @override
  State<FacultyModuleDetails> createState() => _FacultyModuleDetailsState();
}

class _FacultyModuleDetailsState extends State<FacultyModuleDetails> {
  int? _selectedModuleId;
  String? _selectedProgramName;
  String? _selectedModuleType;
  String? _selectedLanguage;
  String? _selectedOrderBy;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;

    return Scaffold(
      backgroundColor: colors.surface,
      body: CustomScrollView(
        slivers: [
          // app_bar:
          SliverAppBar(
            pinned: true,
            elevation: 0,
            toolbarHeight: 70.h,
            backgroundColor: colors.surface.withOpacity(0),
            flexibleSpace: Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [
                    colors.darkBlue,
                    colors.lowDarkBlue.withAlpha(220),
                  ],
                ),
              ),
            ),
            leading: Container(
              margin: EdgeInsets.symmetric(horizontal: 10.w, vertical: 15.h),
              decoration: BoxDecoration(
                color: (colors.brightness == Brightness.dark
                        ? colors.onSurface
                        : colors.onEmphasis)
                    .withOpacity(0.15),
                borderRadius: BorderRadius.circular(12.r),
              ),
              child: IconButton(
                icon: Icon(Icons.arrow_back_ios_new,
                    color: colors.onEmphasis, size: 20),
                onPressed: () => Navigator.pop(context),
              ),
            ),
            title: Text(
              widget.faculty,
              style:  GoogleFonts.urbanist(
                fontSize: 20.sp,
                fontWeight: FontWeight.w600,
                color: colors.onEmphasis.withAlpha(210),
              ),
            ),
            centerTitle: true,
          ),

          // body:
          SliverToBoxAdapter(
            child: BlocBuilder<FacultyModulesBloc, FacultyModulesState>(
              builder: (context, state) {
                if (state is FacultyModulesLoading) {
                  return SizedBox(
                    height: MediaQuery.of(context).size.height * 0.6.h,
                    child: Center(
                      child: Column(
                        spacing: 16.h,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          CircularProgressIndicator(
                            color: colors.accent,
                            strokeWidth: 3,
                          ),

                          Text(
                            "Loading modules ...",
                            style: TextStyle(color: colors.grey500, fontSize: 14),
                          ),
                        ],
                      ),
                    ),
                  );
                } else if (state is FacultyModulesLoaded) {
                  final modules = state.response.modules;

                  if (modules.isEmpty) {
                    return Center(
                      child: Padding(
                        padding: EdgeInsets.all(24.sp),
                        child: Column(
                          children: [
                            Lottie.asset("assets/animations/not_found.json"),
                            Text(
                              "No modules available",
                              style: GoogleFonts.urbanist(
                                fontSize: 20.sp,
                                fontWeight: FontWeight.w600,
                                color: colors.grey500,
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  }
                  return Column(
                    children: [
                      // header:
                      Container(
                        margin: EdgeInsets.all(20.sp),
                        padding: EdgeInsets.all(20.sp),
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                            colors: [
                              colors.accent.withAlpha(26),
                              colors.lowDarkBlue.withAlpha(13),
                            ],
                          ),
                          borderRadius: BorderRadius.circular(20.r),
                          border: Border.all(color: colors.accent.withAlpha(51)),
                        ),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: [
                            _buildStatItem(
                              icon: Icons.school,
                              label: "Modules",
                              value: modules.length.toString(),
                              color: colors.accent,
                            ),
                            Container(height: 40, width: 1, color: colors.grey500),
                            _buildStatItem(
                              icon: Icons.language,
                              label: "Languages",
                              value: "3",
                              color: colors.accent,
                            ),
                            Container(height: 40, width: 1, color: colors.grey500),
                            _buildStatItem(
                              icon: Icons.access_time,
                              label: "Duration",
                              value: "4",
                              color: colors.accent,
                            ),
                          ],
                        ),
                      ),

                      // modules_list:
                      ListView.builder(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
                        itemCount: modules.length,
                        itemBuilder: (context, index) {
                          return Padding(
                            padding: EdgeInsets.only(bottom: 16.h),
                            child: ModuleInfoCard(
                              module: modules[index],
                              index: index,
                            ),
                          );
                        },
                      ),
                    ],
                  );
                } else if (state is FacultyModulesError) {
                  return SizedBox(
                    height: MediaQuery.of(context).size.height * 0.6.h,
                    child: Center(
                      child: Column(
                        spacing: 16.h,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.error_outline,
                            size: 64,
                            color: colors.alert.withOpacity(0.7),
                          ),

                          Text(
                            state.message,
                            style: TextStyle(
                              color: colors.grey500,
                              fontSize: 16,
                            ),
                            textAlign: TextAlign.center,
                          ),
                        ],
                      ),
                    ),
                  );
                }
                return const SizedBox.shrink();
              },
            ),
          ),
        ],
      ),
      floatingActionButton: BlocBuilder<FacultyModulesBloc, FacultyModulesState>(
        builder: (context, state) {
          if (state is FacultyModulesLoaded) {
            final modules = state.response.modules;

            return FloatingActionButton(
              onPressed: () async {
                final result = await FilterBottomSheet.show(
                  context,
                  facultyId: widget.facultyId,
                  modules: modules,
                  currentModuleId: _selectedModuleId,
                  currentProgramName: _selectedProgramName,
                  currentModuleType: _selectedModuleType,
                  currentLanguage: _selectedLanguage,
                  currentOrderBy: _selectedOrderBy,
                );

                if (result != null) {
                  setState(() {
                    _selectedModuleId = result['moduleId'];
                    _selectedProgramName = result['programName'];
                    _selectedModuleType = result['moduleType'];
                    _selectedLanguage = result['language'];
                    _selectedOrderBy = result['orderBy'];
                  });

                  context.read<FacultyModulesBloc>().add(
                    LoadFacultyModules(
                      universityFacultyId: widget.facultyId,
                      moduleId: _selectedModuleId,
                      programName: _selectedProgramName,
                      moduleTypeName: _selectedModuleType,
                      language: _selectedLanguage,
                      orderBy: _selectedOrderBy,
                    ),
                  );
                }
              },
              child: Icon(Icons.filter_list, color: colors.onEmphasis),
            );
          }
          return const SizedBox.shrink();
        },
      ),
    );
  }

  // for_header:
  Widget _buildStatItem({
    required IconData icon,
    required String label,
    required String value,
    required Color color,
  }) {
    final colors = context.colors;

    return Column(
      children: [
        Container(
          padding: EdgeInsets.all(8.sp),
          decoration: BoxDecoration(
            color: color.withAlpha(27),
            borderRadius: BorderRadius.circular(12.r),
          ),
          child: Icon(icon, color: color, size: 24),
        ),

        SizedBox(height: 8.h),

        Text(
          value,
          style: GoogleFonts.urbanist(
            fontSize: 20.sp,
            fontWeight: FontWeight.bold,
            color: colors.onSurface,
          ),
        ),

        Text(
          label,
          style: GoogleFonts.urbanist(
            fontSize: 14.sp,
            color: colors.grey500,
          ),
        ),
      ],
    );
  }
}

class ModuleInfoCard extends StatefulWidget {
  final Module module;
  final int index;
  const ModuleInfoCard({
    super.key,
    required this.module,
    required this.index,
  });

  @override
  State<ModuleInfoCard> createState() => _ModuleInfoCardState();
}

class _ModuleInfoCardState extends State<ModuleInfoCard> with SingleTickerProviderStateMixin {
  bool _isExpanded = false;
  late AnimationController _animationController;
  late Animation<double> _expandAnimation;

  AppColors get _colors => context.colors;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 300),
      vsync: this,
    );
    _expandAnimation = CurvedAnimation(
      parent: _animationController,
      curve: Curves.easeInOut,
    );
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  void _toggleExpanded() {
    setState(() {
      _isExpanded = !_isExpanded;
      if (_isExpanded) {
        _animationController.forward();
      } else {
        _animationController.reverse();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final colors = _colors;

    return AnimatedContainer(
      duration: const Duration(milliseconds: 200),
      decoration: BoxDecoration(
        color: colors.surface,
        borderRadius: BorderRadius.circular(20.r),
        border: Border.all(
          color: _isExpanded ? colors.accent.withAlpha(76) : colors.border,
          width: _isExpanded ? 2 : 1,
        ),
        boxShadow: [
          BoxShadow(
            color: _isExpanded
                ? colors.scrim.withAlpha(50)
                : colors.shadow.withAlpha(10),
            blurRadius: _isExpanded ? 20 : 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        children: [
          _buildHeader(),
          SizeTransition(
            sizeFactor: _expandAnimation,
            child: _buildExpandedContent(),
          ),
        ],
      ),
    );
  }

  Widget _buildHeader() {
    final colors = _colors;

    return InkWell(
      onTap: _toggleExpanded,
      borderRadius: BorderRadius.circular(20.r),
      child: Container(
        padding: EdgeInsets.all(20.sp),
        child: Row(
          children: [

            Container(
              width: 58.h,
              height: 58.w,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [
                    colors.darkBlue,
                    colors.lowDarkBlue,
                  ],
                ),
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(
                    color: colors.darkBlue.withOpacity(0.2),
                    blurRadius: 8,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Icon(
                Icons.school_rounded,
                color: colors.onEmphasis,
                size: 28,
              ),
            ),

            SizedBox(width: 16.h),

            // title_subtitle:
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    widget.module.module.name.isNotEmpty
                        ? widget.module.module.name
                        : "Unknown module",
                    style:  GoogleFonts.urbanist(
                      fontSize: 18.sp,
                      fontWeight: FontWeight.bold,
                      color: colors.onSurface,
                      height: 1.2,
                    ),
                  ),

                  const SizedBox(height: 4),

                  Row(
                    children: [
                      if (widget.module.durationYears > 0) ...[
                        Icon(Icons.access_time, size: 15.sp, color: colors.grey400),
                         SizedBox(width: 5.w),
                        Text(
                          "${widget.module.durationYears} years",
                          style: GoogleFonts.urbanist(
                            fontSize: 15.sp,
                            color: colors.grey500,
                          ),
                        ),
                        const SizedBox(width: 12),
                      ],
                      if (widget.module.languages.isNotEmpty) ...[
                        Icon(Icons.language, size: 15.sp, color: colors.grey400),
                        const SizedBox(width: 4),
                        Text(
                          widget.module.languages.first,
                          style: GoogleFonts.urbanist(
                            fontSize: 15.sp,
                            color: colors.grey500,
                          ),
                        ),
                      ],
                    ],
                  ),
                ],
              ),
            ),
            Container(
              width: 36,
              height: 36,
              decoration: BoxDecoration(
                color: _isExpanded
                    ? colors.accent.withAlpha(26)
                    : colors.gray100,
                borderRadius: BorderRadius.circular(10.r),
              ),
              child: AnimatedRotation(
                turns: _isExpanded ? 0.5 : 0,
                duration: const Duration(milliseconds: 300),
                child: Icon(
                  Icons.expand_more_rounded,
                  color: _isExpanded ? colors.accent : colors.grey500,
                  size: 25.sp,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildExpandedContent() {
    final colors = _colors;

    return Container(
      padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            height: 1,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  colors.surface.withOpacity(0),
                  colors.border,
                  colors.surface.withOpacity(0),
                ],
              ),
            ),
          ),

          const SizedBox(height: 20),

          if (widget.module.prices.isNotEmpty) ...[
            _buildSectionHeader(
              icon: Icons.payments_outlined,
              title: "Contract price",
              color: colors.warning,
            ),
             SizedBox(height: 12.h),
            Row(
              children: widget.module.prices.map((price) {
                return Expanded(
                  child: Container(
                    margin: EdgeInsets.only(
                      right: widget.module.prices.last != price ? 8 : 0,
                    ),
                    padding: EdgeInsets.all(16.sp),
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                        colors: [
                          colors.warning.withAlpha(13),
                          colors.warning.withAlpha(5),
                        ],
                      ),
                      borderRadius: BorderRadius.circular(12.r),
                      border: Border.all(
                        color: colors.warning.withAlpha(51),
                      ),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          price.moduleTypeName,
                          style: TextStyle(
                            fontSize: 12,
                            color: colors.grey500,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          "${_formatPrice(price.price)} sum",
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: colors.warning,
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              }).toList(),
            ),
            const SizedBox(height: 20),
          ],

          // subjects:
          if (widget.module.studySubjects.isNotEmpty) ...[
            _buildSectionHeader(
              icon: Icons.menu_book_rounded,
              title: "Subjects",
              color: colors.success,
            ),
            const SizedBox(height: 12),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: widget.module.studySubjects.map((subject) {
                return Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 14,
                    vertical: 8,
                  ),
                  decoration: BoxDecoration(
                    color: colors.success.withOpacity(0.08),
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(
                      color: colors.success.withOpacity(0.2),
                    ),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        Icons.check_circle,
                        size: 16,
                        color: colors.success,
                      ),
                      const SizedBox(width: 6),
                      Text(
                        subject.name,
                        style: TextStyle(
                          fontSize: 13,
                          color: colors.onSurface,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                );
              }).toList(),
            ),
            const SizedBox(height: 20),
          ],

          // exam_subjects:
          if (widget.module.examSubjects.isNotEmpty) ...[
            _buildSectionHeader(
              icon: Icons.assignment_outlined,
              title: "Entrance exams",
              color: colors.alert,
            ),
            const SizedBox(height: 12),
            Container(
              decoration: BoxDecoration(
                color: colors.gray100,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: colors.border),
              ),
              child: Column(
                children: [
                  // Table Header
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                    decoration: BoxDecoration(
                      color: colors.darkBlue.withAlpha(12),
                      borderRadius: BorderRadius.vertical(top: Radius.circular(12.r)),
                    ),
                    child: Row(
                      children: [
                        Expanded(
                          flex: 3,
                          child: Text(
                            "Subject",
                            style: TextStyle(
                              fontSize: 13,
                              fontWeight: FontWeight.bold,
                              color: colors.onSurface,
                            ),
                          ),
                        ),
                        Expanded(
                          flex: 2,
                          child: Text(
                            "Bloc",
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontSize: 13,
                              fontWeight: FontWeight.bold,
                              color: colors.onSurface,
                            ),
                          ),
                        ),
                        SizedBox(
                          width: 60,
                          child: Text(
                            "Questions",
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontSize: 13,
                              fontWeight: FontWeight.bold,
                              color: colors.onSurface,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),

                  ...widget.module.examSubjects.asMap().entries.map((entry) {
                    final isLast = entry.key == widget.module.examSubjects.length - 1;
                    return Container(
                      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                      decoration: BoxDecoration(
                        border: isLast
                            ? null
                            : Border(bottom: BorderSide(color: colors.border)),
                      ),
                      child: Row(
                        spacing: 10,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(
                            flex: 3,
                            child: Row(
                              children: [
                                Container(
                                  width: 6,
                                  height: 6,
                                  decoration: BoxDecoration(
                                    color: colors.accent,
                                    shape: BoxShape.circle,
                                  ),
                                ),
                                const SizedBox(width: 8),
                                Expanded(
                                  child: Text(
                                    entry.value.name,
                                    style: TextStyle(
                                      fontSize: 13,
                                      color: colors.onSurface,
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),

                          Expanded(
                            flex: 2,
                            child: Container(
                              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                              decoration: BoxDecoration(
                                color: _getBlockColor(entry.value.role),
                                borderRadius: BorderRadius.circular(6),
                              ),
                              child: Text(
                                entry.value.role,
                                style: TextStyle(
                                  fontSize: 12,
                                  color: colors.onEmphasis,
                                  fontWeight: FontWeight.w500,
                                ),
                                textAlign: TextAlign.center,
                              ),
                            ),
                          ),

                          SizedBox(
                            width: 60,
                            child: Container(
                              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                              decoration: BoxDecoration(
                                color: colors.accent.withOpacity(0.1),
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: Text(
                                entry.value.questionCount.toString(),
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  fontSize: 13,
                                  fontWeight: FontWeight.bold,
                                  color: colors.accent,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    );
                  }),

                ],
              ),
            ),
          ],

          // Pass Scores
          if (widget.module.universityProfiles.isNotEmpty) ...[
            const SizedBox(height: 20),
            _buildSectionHeader(
              icon: Icons.trending_up_rounded,
              title: "Passing scores",
              color: colors.accent,
            ),
            const SizedBox(height: 12),
            ...widget.module.universityProfiles.map((profile) {
              return Container(
                margin: const EdgeInsets.only(bottom: 8),
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: colors.accent.withOpacity(0.05),
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(
                    color: colors.accent.withOpacity(0.2),
                  ),
                ),
                child: Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: colors.accent,
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: Text(
                        "${profile.year}",
                        style: TextStyle(
                          color: colors.onEmphasis,
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Text(
                      "Passing score:",
                      style: TextStyle(
                        fontSize: 14,
                        color: colors.grey500,
                      ),
                    ),
                    const SizedBox(width: 8),
                    Text(
                      profile.totalPassScore.toString(),
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: colors.accent,
                      ),
                    ),
                    const Spacer(),
                    Icon(
                      Icons.trending_up,
                      size: 18,
                      color: colors.success,
                    ),
                  ],
                ),
              );
            }).toList(),
          ],
        ],
      ),
    );
  }

  Widget _buildSectionHeader({
    required IconData icon,
    required String title,
    required Color color,
  }) {
    final colors = _colors;

    return Row(
      children: [
        Container(
          padding: const EdgeInsets.all(6),
          decoration: BoxDecoration(
            color: color.withOpacity(0.1),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Icon(icon, size: 18, color: color),
        ),
        const SizedBox(width: 10),
        Text(
          title,
          style: TextStyle(
            fontSize: 15,
            fontWeight: FontWeight.bold,
            color: colors.onSurface,
          ),
        ),
      ],
    );
  }

  Color _getBlockColor(String role) {
    final colors = _colors;

    switch (role.toLowerCase()) {
      case 'asosiy':
        return colors.darkBlue;
      case 'majburiy':
        return colors.alert;
      case 'ixtiyoriy':
        return colors.success;
      default:
        return colors.accent;
    }
  }

  String _formatPrice(dynamic price) {
    if (price == null) return "0";
    final numPrice = price is String ? int.tryParse(price) ?? 0 : price;
    final formatted = numPrice.toString();
    final buffer = StringBuffer();
    int counter = 0;

    for (int i = formatted.length - 1; i >= 0; i--) {
      counter++;
      buffer.write(formatted[i]);
      if (counter == 3 && i != 0) {
        buffer.write(' ');
        counter = 0;
      }
    }

    return buffer.toString().split('').reversed.join();
  }
}