import 'package:bookly_clean/Core/Entities/my_book_entity.dart';
import 'package:equatable/equatable.dart';

class MyCustomFetchSearchBooksStates extends Equatable {
  const MyCustomFetchSearchBooksStates();

  @override
  List<Object> get props => [];
}

class MyCustomFetchSearchBooksInitiaLState
    extends MyCustomFetchSearchBooksStates {}

class MyCustomFetchSearchBooksLoadingState
    extends MyCustomFetchSearchBooksStates {}

class MyCustomFetchSearchBooksPaginationLoadingState
    extends MyCustomFetchSearchBooksStates {}

class MyCustomFetchSearchBooksFaiLureState
    extends MyCustomFetchSearchBooksStates {
  final String errorMessage;

  const MyCustomFetchSearchBooksFaiLureState({required this.errorMessage});
}

class MyCustomFetchSearchBooksPaginationFaiLureState
    extends MyCustomFetchSearchBooksStates {
  final String errorMessage;

  const MyCustomFetchSearchBooksPaginationFaiLureState({
    required this.errorMessage,
  });
}

class MyCustomFetchSearchBooksSuccessState
    extends MyCustomFetchSearchBooksStates {
  final List<MyBookEntity> myBooksList;

  const MyCustomFetchSearchBooksSuccessState({required this.myBooksList});
}
