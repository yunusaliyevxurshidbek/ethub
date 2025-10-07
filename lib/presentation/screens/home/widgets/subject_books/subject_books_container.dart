import 'package:ethub/core/constants/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class SubjectBooksContainer extends StatelessWidget {
  final String image;
  final String subject;
  final String grade;
  final String author;
  final double width;
  final double height;

  const SubjectBooksContainer({
    super.key,
    required this.image,
    required this.subject,
    required this.grade,
    required this.author,
    required this.width,
    required this.height,
  });

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;

    double subjectFontSize;
    double gradeFontSize;
    double authorFontSize;
    double borderRadius;
    double padding;

    if (screenWidth > 600) {
      subjectFontSize = screenWidth * 0.020;
      gradeFontSize = screenWidth * 0.018;
      authorFontSize = screenWidth * 0.016;
      borderRadius = screenWidth * 0.022;
      padding = screenWidth * 0.015;
    } else {
      subjectFontSize = screenWidth * 0.030;
      gradeFontSize = screenWidth * 0.026;
      authorFontSize = screenWidth * 0.024;
      borderRadius = screenWidth * 0.035;
      padding = screenWidth * 0.020;
    }

    return Container(
      height: height,
      width: width,
      margin: EdgeInsets.only(bottom: 10),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(borderRadius),
        color: context.colors.onPrimary,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Padding(
        padding: EdgeInsets.all(padding),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Book image
            Expanded(
              flex: 10,
              child: ClipRRect(
                borderRadius: BorderRadius.circular(borderRadius * 0.8),
                child: Container(
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: Colors.grey.shade200,
                  ),
                  child: Image.asset(
                    image,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) {
                      return Container(
                        color: Colors.grey.shade300,
                        child: Icon(
                          Icons.book,
                          size: width * 0.3,
                          color: Colors.grey.shade500,
                        ),
                      );
                    },
                  ),
                ),
              ),
            ),

            SizedBox(height: padding * 0.3),

            Expanded(
              flex: 2,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Row(

                    children: [
                      Flexible(
                        child: Text(
                          subject,
                          style: GoogleFonts.urbanist(
                            color: Colors.blue,
                            fontSize: subjectFontSize,
                            fontWeight: FontWeight.w600,
                          ),
                          overflow: TextOverflow.ellipsis,
                          maxLines: 1,
                        ),
                      ),
                      SizedBox(width: padding * 0.4),
                      Text(
                        grade,
                        style: GoogleFonts.urbanist(
                          color: Colors.blue,
                          fontSize: gradeFontSize,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),

                  SizedBox(height: padding * 0.1),

                  Text(
                    author,
                    style: GoogleFonts.urbanist(
                      color: Colors.blue.withAlpha(120),
                      fontSize: authorFontSize,
                      fontWeight: FontWeight.w400,
                    ),
                    overflow: TextOverflow.ellipsis,
                    maxLines: 1,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
