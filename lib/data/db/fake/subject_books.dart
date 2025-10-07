class SubjectBooksModel {
  final String image;
  final String subject;
  final String grade;
  final String author;

  SubjectBooksModel({
    required this.image,
    required this.subject,
    required this.grade,
    required this.author,
  });
}

final List<SubjectBooksModel> fakeSubjects = [
  SubjectBooksModel(
    image: 'assets/images/books.jpg',
    subject: 'Matematika',
    grade: '5-sinf',
    author: 'A.V. Gelfman',
  ),
  SubjectBooksModel(
    image: 'assets/images/books.jpg',
    subject: 'Tarix',
    grade: '6-sinf',
    author: 'A. Murodov',
  ),
  SubjectBooksModel(
    image: 'assets/images/books.jpg',
    subject: 'Fizika',
    grade: '7-sinf',
    author: 'D. Mirzayev',
  ),
  SubjectBooksModel(
    image: 'assets/images/books.jpg',
    subject: 'Biologiya',
    grade: '8-sinf',
    author: 'N. Saidova',
  ),
  SubjectBooksModel(
    image: 'assets/images/books.jpg',
    subject: 'Adabiyot',
    grade: '9-sinf',
    author: 'Q. Xoliqov',
  ),
  SubjectBooksModel(
    image: 'assets/images/books.jpg',
    subject: 'Kimyo',
    grade: '10-sinf',
    author: 'S. Karimov',
  ),
];