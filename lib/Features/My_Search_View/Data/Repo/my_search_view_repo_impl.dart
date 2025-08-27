import 'package:bookly_clean/Core/Entities/my_book_entity.dart';
import 'package:bookly_clean/Core/Errors/my_custom_failures.dart';
import 'package:bookly_clean/Features/My_Search_View/Data/Data_Sources/LocaL/my_search_view_local_data_source.dart';
import 'package:bookly_clean/Features/My_Search_View/Data/Data_Sources/Remote/my_search_view_remote_data_source.dart';
import 'package:bookly_clean/Features/My_Search_View/Domain/Repo/my_search_view_repo.dart';
import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';

class MyCustomSearchViewRepoImpLement extends MyCustomSearchViewRepo {
  final MyCustomSearchViewRemoteDataSource myCustomSearchViewRemoteDataSource;
  final MyCustomSearchViewLocaLDataSource myCustomSearchViewLocaLDataSource;

  MyCustomSearchViewRepoImpLement({
    required this.myCustomSearchViewRemoteDataSource,
    required this.myCustomSearchViewLocaLDataSource,
  });

  @override
  Future<Either<MyCustomFaiLures, List<MyBookEntity>>>
  myCustomFetchSearchBooksMethod({
    int pageNumber = 0,
    required String bookName,
  }) async {
    try {
      List<MyBookEntity> myLocaLBooksList = myCustomSearchViewLocaLDataSource
          .myCustomFetchSearchBooksMethod(
            pageNumber: pageNumber,
            bookName: bookName,
          );
      if (myLocaLBooksList.isNotEmpty) {
        return right(myLocaLBooksList);
      } else {
        List<MyBookEntity> myRemoteBooksList =
            await myCustomSearchViewRemoteDataSource
                .myCustomFetchSearchBooksMethod(
                  pageNumber: pageNumber,
                  bookName: bookName,
                );
        return right(myRemoteBooksList);
      }
    } catch (e) {
      if (e is DioException) {
        return left(MyCustomServerFaiLures.fromDioError(e));
      } else {
        return left(MyCustomServerFaiLures(e.toString()));
      }
    }
  }
}
