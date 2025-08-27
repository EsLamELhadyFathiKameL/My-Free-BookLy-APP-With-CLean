import 'package:bookly_clean/Core/Entities/my_book_entity.dart';

abstract class MyCustomSearchViewRemoteDataSource {
  Future<List<MyBookEntity>> myCustomFetchSearchBooksMethod({
    int pageNumber = 0,
    required String bookName,
  });
}
