import 'package:bookly_clean/Core/Entities/my_book_entity.dart';

abstract class MyCustomHomeViewRemoteDataSource {
  Future<List<MyBookEntity>> myCustomFetchBooksMethod({int pageNumber = 0});
  Future<List<MyBookEntity>> myCustomFetchNewestBooksMethod({
    int pageNumber = 0,
  });
  Future<List<MyBookEntity>> myCustomFetchSimiLarBooksMethod({
    required String bookCategory,
    int pageNumber = 0,
  });
}
