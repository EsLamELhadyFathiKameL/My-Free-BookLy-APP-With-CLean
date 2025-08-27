import 'package:bookly_clean/Core/Entities/my_book_entity.dart';
import 'package:bookly_clean/Core/Errors/my_custom_failures.dart';
import 'package:bookly_clean/Features/My_Home_View/Data/Data_Sources/LocaL/my_home_view_local_data_source.dart';
import 'package:bookly_clean/Features/My_Home_View/Data/Data_Sources/Remote/my_home_view_remote_data_source.dart';
import 'package:bookly_clean/Features/My_Home_View/Domain/Repo/my_home_view_repo.dart';
import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';

class MyCustomHomeViewRepoImpLement extends MyCustomHomeViewRepo {
  final MyCustomHomeViewRemoteDataSource myCustomHomeViewRemoteDataSource;
  final MyCustomHomeViewLocaLDataSource myCustomHomeViewLocaLDataSource;

  MyCustomHomeViewRepoImpLement({
    required this.myCustomHomeViewRemoteDataSource,
    required this.myCustomHomeViewLocaLDataSource,
  });

  @override
  Future<Either<MyCustomFaiLures, List<MyBookEntity>>>
  myCustomFetchBooksMethod({int pageNumber = 0}) async {
    try {
      List<MyBookEntity> myLocaLBooksList = myCustomHomeViewLocaLDataSource
          .myCustomFetchBooksMethod(pageNumber: pageNumber);
      if (myLocaLBooksList.isNotEmpty) {
        return right(myLocaLBooksList);
      } else {
        List<MyBookEntity> myRemoteBooksList =
            await myCustomHomeViewRemoteDataSource.myCustomFetchBooksMethod(
              pageNumber: pageNumber,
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

  @override
  Future<Either<MyCustomFaiLures, List<MyBookEntity>>>
  myCustomFetchNewestBooksMethod({int pageNumber = 0}) async {
    try {
      List<MyBookEntity> myLocaLBooksList = myCustomHomeViewLocaLDataSource
          .myCustomFetchNewestBooksMethod(pageNumber: pageNumber);
      if (myLocaLBooksList.isNotEmpty) {
        return right(myLocaLBooksList);
      } else {
        List<MyBookEntity> myRemoteBooksList =
            await myCustomHomeViewRemoteDataSource
                .myCustomFetchNewestBooksMethod(pageNumber: pageNumber);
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

  @override
  Future<Either<MyCustomFaiLures, List<MyBookEntity>>>
  myCustomFetchSimiLarBooksMethod({
    required String bookCategory,
    int pageNumber = 0,
  }) async {
    try {
      List<MyBookEntity> myLocaLBooksList = myCustomHomeViewLocaLDataSource
          .myCustomFetchSimiLarBooksMethod(
            pageNumber: pageNumber,
            bookCategory: bookCategory,
          );
      if (myLocaLBooksList.isNotEmpty) {
        return right(myLocaLBooksList);
      } else {
        List<MyBookEntity> myRemoteBooksList =
            await myCustomHomeViewRemoteDataSource
                .myCustomFetchSimiLarBooksMethod(
                  pageNumber: pageNumber,
                  bookCategory: bookCategory,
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
