import 'package:bookly_clean/Core/Entities/my_book_entity.dart';
import 'package:equatable/equatable.dart';

class MyCustomFetchSimiLarBooksStates extends Equatable {
  const MyCustomFetchSimiLarBooksStates();

  @override
  List<Object> get props => [];
}

class MyCustomFetchSimiLarBooksInitiaLState
    extends MyCustomFetchSimiLarBooksStates {}

class MyCustomFetchSimiLarBooksLoadingState
    extends MyCustomFetchSimiLarBooksStates {}

class MyCustomFetchSimiLarBooksPaginationLoadingState
    extends MyCustomFetchSimiLarBooksStates {}

class MyCustomFetchSimiLarBooksFaiLureState
    extends MyCustomFetchSimiLarBooksStates {
  final String errorMessage;

  const MyCustomFetchSimiLarBooksFaiLureState({required this.errorMessage});
}

class MyCustomFetchSimiLarBooksPaginationFaiLureState
    extends MyCustomFetchSimiLarBooksStates {
  final String errorMessage;

  const MyCustomFetchSimiLarBooksPaginationFaiLureState({
    required this.errorMessage,
  });
}

class MyCustomFetchSimiLarBooksSuccessState
    extends MyCustomFetchSimiLarBooksStates {
  final List<MyBookEntity> myBooksList;

  const MyCustomFetchSimiLarBooksSuccessState({required this.myBooksList});
}
