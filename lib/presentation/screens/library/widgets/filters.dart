import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

class Filters extends StatefulWidget {
  const Filters({super.key});

  @override
  State<Filters> createState() => _FiltersState();
}

class _FiltersState extends State<Filters> {
  final filters = [
    "Novel",
    "Romance",
    "Fantasy",
    "Short Story",
    "Science Fiction",
    "Mystery",
    "Thriller",
    "Horror",
    "Historical Fiction",
    "Biography",
    "Autobiography",
    "Poetry",
    "Non-fiction",
    "Textbook"
  ];

  int? selectedIndex;
  bool showAll = false;
  final int initialItemCount = 4;
  @override
  Widget build(BuildContext context) {
    final visibleFilters = showAll ? filters : filters.take(initialItemCount).toList();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Wrap(
          spacing: 10,
          runSpacing: 10,
          children: filters.asMap().entries.where((entry) {
            return showAll || entry.key < initialItemCount;
          }).map((entry) {
            final index = entry.key;
            final filter = entry.value;
            final isSelected = selectedIndex == index;

            return GestureDetector(
              onTap: () {
                setState(() {
                  selectedIndex = index;
                });
              },
              child: ClipRRect(
                borderRadius: BorderRadius.circular(14.r),
                child: BackdropFilter(
                  filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
                  child: Container(
                padding: EdgeInsets.symmetric(vertical: 10.h, horizontal: 16.w),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(14.r),
                  gradient: isSelected
                      ? LinearGradient(
                    colors: [Colors.blueAccent, Colors.lightBlueAccent],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  )
                      : null,
                  color: isSelected ? null : Colors.white.withOpacity(0.15),
                  border: Border.all(
                    color: isSelected
                        ? Colors.white
                        : Colors.white.withOpacity(0.3),
                    width: 1,
                  ),
                  boxShadow: isSelected
                      ? [
                    BoxShadow(
                      color: Colors.blue.withOpacity(0.4),
                      blurRadius: 12,
                      offset: Offset(0, 4),
                    )
                  ]
                      : [],
                ),
                child: Text(
                  filter,
                  style: GoogleFonts.urbanist(
                    fontSize: 14.sp,
                    fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
                    color: isSelected ? Colors.white : Colors.white.withOpacity(0.7),
                  ),
                ),
              ),

            ),
              ),
            );
          }).toList(),
        ),

        if (filters.length > initialItemCount)
          Padding(
            padding:  EdgeInsets.only(top: 12.h),
            child: GestureDetector(
              onTap: () {
                setState(() {
                  showAll = !showAll;
                });
              },
              child: Row(
                mainAxisAlignment: MainAxisAlignment.end,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    showAll ? "Show Less" : "Show More",
                    style: GoogleFonts.urbanist(
                      fontWeight: FontWeight.w500,
                      color: Colors.white.withAlpha(200),
                      decoration: TextDecoration.underline,
                    ),
                  ),
                  Icon(
                    showAll
                        ? Icons.keyboard_arrow_up
                        : Icons.keyboard_arrow_down,
                    color: Colors.white.withAlpha(200),
                  ),
                ],
              ),
            ),
          ),
      ],
    );
  }
}
