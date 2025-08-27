import 'package:bookly_clean/Core/Entities/my_book_entity.dart';
import 'package:equatable/equatable.dart';

class MyCustomFetchNewestBooksStates extends Equatable {
  const MyCustomFetchNewestBooksStates();

  @override
  List<Object> get props => [];
}

class MyCustomFetchNewestBooksInitiaLState
    extends MyCustomFetchNewestBooksStates {}

class MyCustomFetchNewestBooksLoadingState
    extends MyCustomFetchNewestBooksStates {}

class MyCustomFetchNewestBooksPaginationLoadingState
    extends MyCustomFetchNewestBooksStates {}

class MyCustomFetchNewestBooksFaiLureState
    extends MyCustomFetchNewestBooksStates {
  final String errorMessage;

  const MyCustomFetchNewestBooksFaiLureState({required this.errorMessage});
}

class MyCustomFetchNewestBooksPaginationFaiLureState
    extends MyCustomFetchNewestBooksStates {
  final String errorMessage;

  const MyCustomFetchNewestBooksPaginationFaiLureState({
    required this.errorMessage,
  });
}

class MyCustomFetchNewestBooksSuccessState
    extends MyCustomFetchNewestBooksStates {
  final List<MyBookEntity> myBooksList;

  const MyCustomFetchNewestBooksSuccessState({required this.myBooksList});
}
