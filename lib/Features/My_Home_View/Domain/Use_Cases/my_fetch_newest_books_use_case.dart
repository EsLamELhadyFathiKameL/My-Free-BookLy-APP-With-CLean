import 'package:bookly_clean/Core/Entities/my_book_entity.dart';
import 'package:bookly_clean/Core/Errors/my_custom_failures.dart';
import 'package:bookly_clean/Features/My_Home_View/Domain/Repo/my_home_view_repo.dart';
import 'package:bookly_clean/Features/My_Home_View/Domain/Use_Cases/my_home_view_use_case.dart';
import 'package:dartz/dartz.dart';

class MyCustomFetchNewestBooksUseCase
    extends MyCustomHomeViewUseCase<List<MyBookEntity>, void, int> {
  final MyCustomHomeViewRepo myCustomHomeViewRepo;

  MyCustomFetchNewestBooksUseCase({required this.myCustomHomeViewRepo});

  @override
  Future<Either<MyCustomFaiLures, List<MyBookEntity>>> myCustomHomeViewUseCase({
    void bookCategory,
    int pageNumber = 0,
  }) async {
    return await myCustomHomeViewRepo.myCustomFetchNewestBooksMethod(
      pageNumber: pageNumber,
    );
  }
}
