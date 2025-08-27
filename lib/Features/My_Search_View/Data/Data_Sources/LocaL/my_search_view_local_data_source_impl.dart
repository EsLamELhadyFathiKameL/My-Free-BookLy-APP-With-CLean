import 'package:bookly_clean/Core/Entities/my_book_entity.dart';
import 'package:bookly_clean/Features/My_Search_View/Data/Data_Sources/LocaL/my_search_view_local_data_source.dart';
import 'package:bookly_clean/my_custom_constants.dart';
import 'package:hive_flutter/hive_flutter.dart';

class MyCustomSearchViewLocaLDataSourceImpLement
    extends MyCustomSearchViewLocaLDataSource {
  @override
  List<MyBookEntity> myCustomFetchSearchBooksMethod({
    int pageNumber = 0,
    required String bookName,
  }) {
    int startIndex = pageNumber * 10;
    int endIndex = (pageNumber + 1) * 10;

    var myBooksListBox = Hive.box<MyBookEntity>(kSearchBooksBox);
    int length = myBooksListBox.values.length;
    if (startIndex >= length || endIndex > length) {
      return [];
    }
    return myBooksListBox.values.toList().sublist(startIndex, endIndex);
  }
}
