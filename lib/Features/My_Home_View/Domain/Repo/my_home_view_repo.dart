import 'package:bookly_clean/Core/Entities/my_book_entity.dart';
import 'package:bookly_clean/Core/Errors/my_custom_failures.dart';
import 'package:dartz/dartz.dart';

abstract class MyCustomHomeViewRepo {
  Future<Either<MyCustomFaiLures, List<MyBookEntity>>>
  myCustomFetchBooksMethod({int pageNumber = 0});
  Future<Either<MyCustomFaiLures, List<MyBookEntity>>>
  myCustomFetchNewestBooksMethod({int pageNumber = 0});
  Future<Either<MyCustomFaiLures, List<MyBookEntity>>>
  myCustomFetchSimiLarBooksMethod({
    required String bookCategory,
    int pageNumber = 0,
  });
}
