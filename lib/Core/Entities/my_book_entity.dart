import 'package:hive/hive.dart';
part 'my_book_entity.g.dart';

@HiveType(typeId: 0)
class MyBookEntity {
  @HiveField(0)
  final String? bookID;
  @HiveField(1)
  final String? bookImage;
  @HiveField(2)
  final String? bookUrL;
  @HiveField(3)
  final String? bookTitLe;
  @HiveField(4)
  final String? bookAuthor;
  @HiveField(5)
  final num? averageRating;
  @HiveField(6)
  final int? ratingsCount;

  MyBookEntity({
    required this.bookID,
    required this.bookImage,
    required this.bookUrL,
    required this.bookTitLe,
    required this.bookAuthor,
    required this.averageRating,
    required this.ratingsCount,
  });
}
