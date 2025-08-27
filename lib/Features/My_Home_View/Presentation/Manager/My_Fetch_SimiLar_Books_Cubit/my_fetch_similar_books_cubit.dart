import 'package:bookly_clean/Core/Entities/my_book_entity.dart';
import 'package:bookly_clean/Core/Errors/my_custom_failures.dart';
import 'package:bookly_clean/Features/My_Home_View/Domain/Use_Cases/my_fetch_similar_books_use_case.dart';
import 'package:bookly_clean/Features/My_Home_View/Presentation/Manager/My_Fetch_SimiLar_Books_Cubit/my_fetch_similar_books_states.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class MyCustomFetchSimiLarBooksCubit
    extends Cubit<MyCustomFetchSimiLarBooksStates> {
  MyCustomFetchSimiLarBooksCubit({
    required this.myCustomFetchSimiLarBooksUseCase,
  }) : super(MyCustomFetchSimiLarBooksInitiaLState());
  final MyCustomFetchSimiLarBooksUseCase myCustomFetchSimiLarBooksUseCase;
  String bookCategory = "";
  Future<void> myCustomFetchSimiLarBooksMethod({
    required int pageNumber,
    required String bookCategory,
  }) async {
    this.bookCategory = bookCategory;
    if (pageNumber == 0) {
      emit(MyCustomFetchSimiLarBooksLoadingState());
    }
    var resuLt = await myCustomFetchSimiLarBooksUseCase.myCustomHomeViewUseCase(
      pageNumber: pageNumber,
      bookCategory: bookCategory,
    );
    resuLt.fold(
      (MyCustomFaiLures l) {
        if (pageNumber == 0) {
          emit(
            MyCustomFetchSimiLarBooksFaiLureState(errorMessage: l.errorMessage),
          );
        } else {
          emit(
            MyCustomFetchSimiLarBooksPaginationFaiLureState(
              errorMessage: l.errorMessage,
            ),
          );
        }
      },
      (List<MyBookEntity> r) {
        emit(MyCustomFetchSimiLarBooksSuccessState(myBooksList: r));
      },
    );
  }
}
