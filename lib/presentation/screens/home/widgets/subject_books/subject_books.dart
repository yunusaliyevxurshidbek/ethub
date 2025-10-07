import 'package:ethub/presentation/screens/home/widgets/subject_books/subject_books_container.dart';
import 'package:flutter/material.dart';
import '../../../../../data/db/fake/subject_books.dart';

class SubjectBooks extends StatelessWidget {
  SubjectBooks({super.key});

  final List<SubjectBooksModel> books = List.from(fakeSubjects);

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;
    final orientation = MediaQuery.of(context).orientation;

    double containerHeight;
    double itemWidth;
    double spacing;

    if (orientation == Orientation.landscape) {
      containerHeight = screenHeight * 0.45;
      if (screenWidth > 800) {
        itemWidth = screenWidth * 0.22;
        spacing = screenWidth * 0.02;
      } else {
        itemWidth = screenWidth * 0.28;
        spacing = screenWidth * 0.025;
      }
    } else {
      if (screenWidth > 600) {
        containerHeight = screenWidth * 0.4;
        itemWidth = screenWidth * 0.28;
        spacing = screenWidth * 0.025;
      } else {
        containerHeight = screenWidth * 0.55;
        itemWidth = screenWidth * 0.35;
        spacing = screenWidth * 0.03;
      }
    }

    return SizedBox(
      height: containerHeight,
      child: ListView.separated(
        padding: EdgeInsets.symmetric(horizontal: spacing / 2),
        shrinkWrap: true,
        scrollDirection: Axis.horizontal,
        itemCount: books.length,
        separatorBuilder: (context, index) {
          return SizedBox(width: spacing);
        },
        itemBuilder: (context, index) {
          final book = books[index];
          return SubjectBooksContainer(
            image: book.image,
            subject: book.subject,
            grade: book.grade,
            author: book.author,
            width: itemWidth,
            height: containerHeight,
          );
        },
      ),
    );
  }
}
