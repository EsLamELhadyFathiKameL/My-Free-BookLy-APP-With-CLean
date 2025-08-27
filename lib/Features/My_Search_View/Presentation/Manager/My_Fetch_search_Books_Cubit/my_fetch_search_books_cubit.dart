import 'package:bookly_clean/Core/Entities/my_book_entity.dart';
import 'package:bookly_clean/Core/Errors/my_custom_failures.dart';
import 'package:bookly_clean/Features/My_Search_View/Domain/Use_Cases/my_fetch_search_books_use_case.dart';
import 'package:bookly_clean/Features/My_Search_View/Presentation/Manager/My_Fetch_search_Books_Cubit/my_fetch_search_books_states.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class MyCustomFetchSearchBooksCubit
    extends Cubit<MyCustomFetchSearchBooksStates> {
  MyCustomFetchSearchBooksCubit({required this.myCustomFetchSearchBooksUseCase})
    : super(MyCustomFetchSearchBooksInitiaLState());
  final MyCustomFetchSearchBooksUseCase myCustomFetchSearchBooksUseCase;
  String bookName = "";
  Future<void> myCustomFetchSearchBooksMethod({
    required int pageNumber,
    required String bookName,
  }) async {
    this.bookName = bookName;
    if (pageNumber == 0) {
      emit(MyCustomFetchSearchBooksLoadingState());
    } else {
      emit(MyCustomFetchSearchBooksPaginationLoadingState());
    }
    var resuLt = await myCustomFetchSearchBooksUseCase
        .myCustomSearchViewUseCase(pageNumber: pageNumber, bookName: bookName);
    resuLt.fold(
      (MyCustomFaiLures l) {
        if (pageNumber == 0) {
          emit(
            MyCustomFetchSearchBooksFaiLureState(errorMessage: l.errorMessage),
          );
        } else {
          emit(
            MyCustomFetchSearchBooksPaginationFaiLureState(
              errorMessage: l.errorMessage,
            ),
          );
        }
      },
      (List<MyBookEntity> r) {
        emit(MyCustomFetchSearchBooksSuccessState(myBooksList: r));
      },
    );
  }
}
