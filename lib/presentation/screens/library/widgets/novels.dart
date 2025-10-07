import 'package:ethub/presentation/screens/library/widgets/custom_book_container.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

class Novels extends StatelessWidget {
  Novels({super.key});

  final Map<String, String> books = {
    "https://bukovero.com/wp-content/uploads/2016/07/Harry_Potter_and_the_Cursed_Child_Special_Rehearsal_Edition_Book_Cover.jpg": "The Lost Kingdom",
    "https://picsum.photos/200/300?random=2": "Romance in Paris",
    "https://picsum.photos/200/300?random=3": "Science of Tomorrow",
    "https://picsum.photos/200/300?random=4": "Mystery of the Shadows",
    "https://picsum.photos/200/300?random=5": "Journey Through Time",
    "https://picsum.photos/200/300?random=6": "The Haunted House",
    "https://picsum.photos/200/300?random=7": "Poetry of the Heart",
    "https://picsum.photos/200/300?random=8": "Biography of a Legend",
    "https://picsum.photos/200/300?random=9": "Fantasy of the Skies",
    "https://picsum.photos/200/300?random=10": "Thriller Nights",
  };

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      shrinkWrap: true,
      scrollDirection: Axis.horizontal,
      itemCount: books.length,
      separatorBuilder: (context, index) {
        return SizedBox(width: 12.w);
      },
      itemBuilder: (context, index) {
        final entry = books.entries.elementAt(index);
        return CustomBookContainer(
          onTap: () => context.push("/book_info"),
          image: entry.key,
          title: entry.value,
        );
      },
    );
  }
}
