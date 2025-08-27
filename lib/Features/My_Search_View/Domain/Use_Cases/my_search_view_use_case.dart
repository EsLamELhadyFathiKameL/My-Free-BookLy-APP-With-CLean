import 'package:bookly_clean/Core/Errors/my_custom_failures.dart';
import 'package:dartz/dartz.dart';

abstract class MyCustomSearchViewUseCase<Type, Param, Param2> {
  Future<Either<MyCustomFaiLures, Type>> myCustomSearchViewUseCase({
    required Param bookName,
    required Param2 pageNumber,
  });
}
