import 'package:bookly_clean/Core/Entities/my_book_entity.dart';
import 'package:bookly_clean/Core/Methods/my_custom_get_books_list_method.dart';
import 'package:bookly_clean/Core/Methods/my_custom_save_books_list_method.dart';
import 'package:bookly_clean/Core/UtiLs/my_custom_api_service.dart';
import 'package:bookly_clean/Features/My_Search_View/Data/Data_Sources/Remote/my_search_view_remote_data_source.dart';
import 'package:bookly_clean/my_custom_constants.dart';

class MyCustomSearchViewRemoteDataSourceImpLement
    extends MyCustomSearchViewRemoteDataSource {
  final MyCustomAPIService myCustomAPIService;

  MyCustomSearchViewRemoteDataSourceImpLement({
    required this.myCustomAPIService,
  });
  @override
  Future<List<MyBookEntity>> myCustomFetchSearchBooksMethod({
    int pageNumber = 0,
    required String bookName,
  }) async {
    var data = await myCustomAPIService.myGetRequestMethod(
      endPoint:
          "Filtering=free-ebooks&q=$bookName&startIndex=${pageNumber * 10}",
    );
    List<MyBookEntity> myBooksList = myCustomGetBooksListMethod(data);
    myCustomSaveBooksListMethod(myBooksList, kSearchBooksBox);
    return myBooksList;
  }
}
