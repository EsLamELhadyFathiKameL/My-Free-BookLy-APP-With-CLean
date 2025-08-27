import 'package:bookly_clean/Core/Entities/my_book_entity.dart';
import 'package:bookly_clean/Core/Methods/my_custom_get_books_list_method.dart';
import 'package:bookly_clean/Core/Methods/my_custom_save_books_list_method.dart';
import 'package:bookly_clean/Core/UtiLs/my_custom_api_service.dart';
import 'package:bookly_clean/Features/My_Home_View/Data/Data_Sources/Remote/my_home_view_remote_data_source.dart';
import 'package:bookly_clean/my_custom_constants.dart';

class MyCustomHomeViewRemoteDataSourceImpLement
    extends MyCustomHomeViewRemoteDataSource {
  final MyCustomAPIService myCustomAPIService;

  MyCustomHomeViewRemoteDataSourceImpLement({required this.myCustomAPIService});
  @override
  Future<List<MyBookEntity>> myCustomFetchBooksMethod({
    int pageNumber = 0,
  }) async {
    var data = await myCustomAPIService.myGetRequestMethod(
      endPoint:
          "Filtering=free-ebooks&q=Programming&startIndex=${pageNumber * 10}",
    );
    List<MyBookEntity> myBooksList = myCustomGetBooksListMethod(data);
    myCustomSaveBooksListMethod(myBooksList, kBooksBox);
    return myBooksList;
  }

  @override
  Future<List<MyBookEntity>> myCustomFetchNewestBooksMethod({
    int pageNumber = 0,
  }) async {
    var data = await myCustomAPIService.myGetRequestMethod(
      endPoint:
          "Filtering=free-ebooks&Sorting=newest&q=computer science&startIndex=${pageNumber * 10}",
    );
    List<MyBookEntity> myBooksList = myCustomGetBooksListMethod(data);
    myCustomSaveBooksListMethod(myBooksList, kNewestBooksBox);
    return myBooksList;
  }

  @override
  Future<List<MyBookEntity>> myCustomFetchSimiLarBooksMethod({
    required String bookCategory,
    int pageNumber = 0,
  }) async {
    var data = await myCustomAPIService.myGetRequestMethod(
      endPoint:
          "Filtering=free-ebooks&Sorting=relevance&q=$bookCategory&startIndex=${pageNumber * 10}",
    );
    List<MyBookEntity> myBooksList = myCustomGetBooksListMethod(data);
    myCustomSaveBooksListMethod(myBooksList, kSimiLarBooksBox);
    return myBooksList;
  }
}
