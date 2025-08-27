import 'package:bookly_clean/Core/Entities/my_book_entity.dart';
import 'package:bookly_clean/Core/Errors/my_custom_failures.dart';
import 'package:dartz/dartz.dart';

abstract class MyCustomSearchViewRepo {
  Future<Either<MyCustomFaiLures, List<MyBookEntity>>>
  myCustomFetchSearchBooksMethod({
    int pageNumber = 0,
    required String bookName,
  });
}
