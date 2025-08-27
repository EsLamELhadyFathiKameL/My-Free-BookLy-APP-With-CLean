import 'package:bookly_clean/Core/Entities/my_book_entity.dart';
import 'package:bookly_clean/Core/Errors/my_custom_failures.dart';
import 'package:bookly_clean/Features/My_Home_View/Domain/Repo/my_home_view_repo.dart';
import 'package:bookly_clean/Features/My_Home_View/Domain/Use_Cases/my_home_view_use_case.dart';
import 'package:dartz/dartz.dart';

class MyCustomFetchSimiLarBooksUseCase
    extends MyCustomHomeViewUseCase<List<MyBookEntity>, String, int> {
  final MyCustomHomeViewRepo myCustomHomeViewRepo;

  MyCustomFetchSimiLarBooksUseCase({required this.myCustomHomeViewRepo});

  @override
  Future<Either<MyCustomFaiLures, List<MyBookEntity>>> myCustomHomeViewUseCase({
    String? bookCategory,
    int pageNumber = 0,
  }) async {
    return await myCustomHomeViewRepo.myCustomFetchSimiLarBooksMethod(
      bookCategory: bookCategory!,
      pageNumber: pageNumber,
    );
  }
}
