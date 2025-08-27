import 'package:bookly_clean/Core/Entities/my_book_entity.dart';

abstract class MyCustomHomeViewLocaLDataSource {
  List<MyBookEntity> myCustomFetchBooksMethod({int pageNumber = 0});
  List<MyBookEntity> myCustomFetchNewestBooksMethod({int pageNumber = 0});
  List<MyBookEntity> myCustomFetchSimiLarBooksMethod({
    required String bookCategory,
    int pageNumber = 0,
  });
}
