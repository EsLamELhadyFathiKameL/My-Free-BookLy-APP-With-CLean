import 'package:bookly_clean/Core/Entities/my_book_entity.dart';
import 'package:bookly_clean/Core/Errors/my_custom_failures.dart';
import 'package:bookly_clean/Features/My_Home_View/Domain/Use_Cases/my_fetch_newest_books_use_case.dart';
import 'package:bookly_clean/Features/My_Home_View/Presentation/Manager/My_Fetch_Newest_Books_Cubit/my_fetch_newest_books_states.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class MyCustomFetchNewestBooksCubit
    extends Cubit<MyCustomFetchNewestBooksStates> {
  MyCustomFetchNewestBooksCubit({required this.myCustomFetchNewestBooksUseCase})
    : super(MyCustomFetchNewestBooksInitiaLState());
  final MyCustomFetchNewestBooksUseCase myCustomFetchNewestBooksUseCase;
  Future<void> myCustomFetchNewestBooksMethod({required int pageNumber}) async {
    if (pageNumber == 0) {
      emit(MyCustomFetchNewestBooksLoadingState());
    } else {
      emit(MyCustomFetchNewestBooksPaginationLoadingState());
    }
    var resuLt = await myCustomFetchNewestBooksUseCase.myCustomHomeViewUseCase(
      pageNumber: pageNumber,
    );
    resuLt.fold(
      (MyCustomFaiLures l) {
        if (pageNumber == 0) {
          emit(
            MyCustomFetchNewestBooksFaiLureState(errorMessage: l.errorMessage),
          );
        } else {
          emit(
            MyCustomFetchNewestBooksPaginationFaiLureState(
              errorMessage: l.errorMessage,
            ),
          );
        }
      },
      (List<MyBookEntity> r) {
        emit(MyCustomFetchNewestBooksSuccessState(myBooksList: r));
      },
    );
  }
}
