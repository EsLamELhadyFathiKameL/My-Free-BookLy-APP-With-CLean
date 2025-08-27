import 'package:bookly_clean/Core/Entities/my_book_entity.dart';
import 'package:bookly_clean/Core/Errors/my_custom_failures.dart';
import 'package:bookly_clean/Features/My_Search_View/Domain/Repo/my_search_view_repo.dart';
import 'package:bookly_clean/Features/My_Search_View/Domain/Use_Cases/my_search_view_use_case.dart';
import 'package:dartz/dartz.dart';

class MyCustomFetchSearchBooksUseCase
    extends MyCustomSearchViewUseCase<List<MyBookEntity>, String, int> {
  final MyCustomSearchViewRepo myCustomSearchViewRepo;

  MyCustomFetchSearchBooksUseCase({required this.myCustomSearchViewRepo});
  @override
  Future<Either<MyCustomFaiLures, List<MyBookEntity>>>
  myCustomSearchViewUseCase({String bookName = "", int pageNumber = 0}) async {
    return await myCustomSearchViewRepo.myCustomFetchSearchBooksMethod(
      pageNumber: pageNumber,
      bookName: bookName,
    );
  }
}
