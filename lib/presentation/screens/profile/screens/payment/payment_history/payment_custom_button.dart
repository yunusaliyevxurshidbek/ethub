import 'package:ethub/core/constants/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';

class PaymentCustomButton extends StatefulWidget {
  final String initialTitle;
  final Color color;
  final Color textColor;
  final bool isCircular;
  final List<Color>? gradientColors;
  final Function(String)? onFilterSelected;

  const PaymentCustomButton({
    super.key,
    required this.initialTitle,
    required this.color,
    required this.textColor,
    required this.isCircular,
    this.gradientColors,
    this.onFilterSelected,
  });

  @override
  State<PaymentCustomButton> createState() => _PaymentCustomButtonState();
}

class _PaymentCustomButtonState extends State<PaymentCustomButton> with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _rotationAnimation;
  late String selectedFilter;

  final List<String> filterOptions = [
    'Daily',
    'Weekly',
    'Monthly',
    'Yearly',
    'All'
  ];

  @override
  void initState() {
    super.initState();
    selectedFilter = widget.initialTitle;
    _animationController = AnimationController(
      duration: Duration(milliseconds: 200),
      vsync: this,
    );
    _rotationAnimation = Tween<double>(
      begin: 0.0,
      end: 0.5,
    ).animate(CurvedAnimation(
      parent: _animationController,
      curve: Curves.easeInOut,
    ));
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  void _showFilterSheet() {
    _animationController.forward();

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.white,
      builder: (context) => FilterBottomSheet(
        filterOptions: filterOptions,
        selectedFilter: selectedFilter,
        onFilterSelected: (filter) {
          setState(() {
            selectedFilter = filter;
          });
          _animationController.reverse();
          if (widget.onFilterSelected != null) {
            widget.onFilterSelected!(filter);
          }
          Navigator.pop(context);
        },
      ),
    ).whenComplete(() {
      _animationController.reverse();
    });
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: _showFilterSheet,
      child: Container(
        padding: EdgeInsets.all(16.sp),
        alignment: Alignment.center,
        decoration: BoxDecoration(
          gradient: widget.gradientColors != null
              ? LinearGradient(
            colors: widget.gradientColors!,
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          )
              : null,
          color: widget.gradientColors == null ? widget.color : null,
          borderRadius: widget.isCircular
              ? BorderRadius.circular(100)
              : BorderRadius.circular(14.r),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withAlpha(26),
              blurRadius: 8,
              offset: Offset(0, 2),
            ),
          ],
        ),
        child: Stack(
          alignment: Alignment.center,
          children: [
            Center(
              child: Text(
                selectedFilter,
                style: GoogleFonts.urbanist(
                  fontWeight: FontWeight.w700,
                  color: widget.textColor,
                  fontSize: 16.sp,
                ),
              ),
            ),
            Positioned(
              right: 0,
              child: AnimatedBuilder(
                animation: _rotationAnimation,
                builder: (context, child) {
                  return Transform.rotate(
                    angle: _rotationAnimation.value * 3.14159,
                    child: SvgPicture.asset(
                      "assets/icons/arrow_down.svg",
                      colorFilter: ColorFilter.mode(
                        widget.textColor,
                        BlendMode.srcIn,
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class FilterBottomSheet extends StatelessWidget {
  final List<String> filterOptions;
  final String selectedFilter;
  final Function(String) onFilterSelected;

  const FilterBottomSheet({
    super.key,
    required this.filterOptions,
    required this.selectedFilter,
    required this.onFilterSelected,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20.r),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 42.w,
            height: 5.h,
            margin: EdgeInsets.only(top: 12.h),
            decoration: BoxDecoration(
              color: Colors.grey.withAlpha(77),
              borderRadius: BorderRadius.circular(2),
            ),
          ),

          // title:
          Padding(
            padding: EdgeInsets.all(20.sp),
            child: Text(
              'Select Filter',
              style: GoogleFonts.urbanist(
                fontSize: 20.sp,
                fontWeight: FontWeight.w700,
                color: Theme.of(context).textTheme.titleLarge?.color,
              ),
            ),
          ),

          // filter_options:
          ...filterOptions.map((option) {
            final isSelected = option == selectedFilter;
            return Container(
              margin: EdgeInsets.symmetric(horizontal: 16.w, vertical: 4.h),
              child: Column(
                children: [
                  ListTile(
                    onTap: () => onFilterSelected(option),
                    title: Text(
                      option,
                      style: GoogleFonts.urbanist(
                        fontSize: 18.sp,
                        fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
                        color: isSelected
                            ? Color(0xFF667eea)
                            : Theme.of(context).textTheme.bodyLarge?.color,
                      ),
                    ),
                    trailing: isSelected
                        ? Icon(
                      Icons.check_circle,
                      color: Color(0xFF667eea),
                    )
                        : null,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12.r),
                    ),
                    tileColor: isSelected
                        ? Color(0xFF667eea).withAlpha(26)
                        : Colors.transparent,
                  ),

                  Divider(
                    color: context.colors.dividerLight,
                    thickness: 1,
                    height: 1,
                    indent: 16,
                    endIndent: 16,
                  ),
                ],
              )

            );
          }),

          SizedBox(height: MediaQuery.of(context).padding.bottom + 20.h),
        ],
      ),
    );
  }
}


