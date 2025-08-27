import 'package:bookly_clean/Core/Entities/my_book_entity.dart';
import 'package:bookly_clean/Core/Errors/my_custom_failures.dart';
import 'package:bookly_clean/Features/My_Home_View/Domain/Use_Cases/my_fetch_books_use_case.dart';
import 'package:bookly_clean/Features/My_Home_View/Presentation/Manager/My_Fetch_Books_Cubit/my_fetch_books_states.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class MyCustomFetchBooksCubit extends Cubit<MyCustomFetchBooksStates> {
  MyCustomFetchBooksCubit({required this.myCustomFetchBooksUseCase})
    : super(MyCustomFetchBooksInitiaLState());
  final MyCustomFetchBooksUseCase myCustomFetchBooksUseCase;
  Future<void> myCustomFetchBooksMethod({required int pageNumber}) async {
    if (pageNumber == 0) {
      emit(MyCustomFetchBooksLoadingState());
    } else {
      emit(MyCustomFetchBooksPaginationLoadingState());
    }
    var resuLt = await myCustomFetchBooksUseCase.myCustomHomeViewUseCase(
      pageNumber: pageNumber,
    );
    resuLt.fold(
      (MyCustomFaiLures l) {
        if (pageNumber == 0) {
          emit(MyCustomFetchBooksFaiLureState(errorMessage: l.errorMessage));
        } else {
          emit(
            MyCustomFetchBooksPaginationFaiLureState(
              errorMessage: l.errorMessage,
            ),
          );
        }
      },
      (List<MyBookEntity> r) {
        emit(MyCustomFetchBooksSuccessState(myBooksList: r));
      },
    );
  }
}
