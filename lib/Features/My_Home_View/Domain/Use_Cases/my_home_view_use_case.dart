import 'package:bookly_clean/Core/Errors/my_custom_failures.dart';
import 'package:dartz/dartz.dart';

abstract class MyCustomHomeViewUseCase<Type, Param, Param2> {
  Future<Either<MyCustomFaiLures, Type>> myCustomHomeViewUseCase({
    Param? bookCategory,
    required Param2 pageNumber,
  });
}
