import 'package:bookly_clean/Core/Entities/my_book_entity.dart';
import 'package:equatable/equatable.dart';

class MyCustomFetchBooksStates extends Equatable {
  const MyCustomFetchBooksStates();

  @override
  List<Object> get props => [];
}

class MyCustomFetchBooksInitiaLState extends MyCustomFetchBooksStates {}

class MyCustomFetchBooksLoadingState extends MyCustomFetchBooksStates {}

class MyCustomFetchBooksPaginationLoadingState
    extends MyCustomFetchBooksStates {}

class MyCustomFetchBooksFaiLureState extends MyCustomFetchBooksStates {
  final String errorMessage;

  const MyCustomFetchBooksFaiLureState({required this.errorMessage});
}

class MyCustomFetchBooksPaginationFaiLureState
    extends MyCustomFetchBooksStates {
  final String errorMessage;

  const MyCustomFetchBooksPaginationFaiLureState({required this.errorMessage});
}

class MyCustomFetchBooksSuccessState extends MyCustomFetchBooksStates {
  final List<MyBookEntity> myBooksList;

  const MyCustomFetchBooksSuccessState({required this.myBooksList});
}
