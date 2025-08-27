import 'package:bookly_clean/Core/Entities/my_book_entity.dart';
import 'package:bookly_clean/Features/My_Home_View/Data/Data_Sources/LocaL/my_home_view_local_data_source.dart';
import 'package:bookly_clean/my_custom_constants.dart';
import 'package:hive_flutter/hive_flutter.dart';

class MyCustomHomeViewLocaLDataSourceImpLement
    extends MyCustomHomeViewLocaLDataSource {
  @override
  List<MyBookEntity> myCustomFetchBooksMethod({int pageNumber = 0}) {
    int startIndex = pageNumber * 10;
    int endIndex = (pageNumber + 1) * 10;

    var myBooksListBox = Hive.box<MyBookEntity>(kBooksBox);
    int length = myBooksListBox.values.length;
    if (startIndex >= length || endIndex > length) {
      return [];
    }
    return myBooksListBox.values.toList().sublist(startIndex, endIndex);
  }

  @override
  List<MyBookEntity> myCustomFetchNewestBooksMethod({int pageNumber = 0}) {
    int startIndex = pageNumber * 10;
    int endIndex = (pageNumber + 1) * 10;

    var myBooksListBox = Hive.box<MyBookEntity>(kNewestBooksBox);
    int length = myBooksListBox.values.length;
    if (startIndex >= length || endIndex > length) {
      return [];
    }
    return myBooksListBox.values.toList().sublist(startIndex, endIndex);
  }

  @override
  List<MyBookEntity> myCustomFetchSimiLarBooksMethod({
    required String bookCategory,
    int pageNumber = 0,
  }) {
    int startIndex = pageNumber * 10;
    int endIndex = (pageNumber + 1) * 10;

    var myBooksListBox = Hive.box<MyBookEntity>(kSimiLarBooksBox);
    int length = myBooksListBox.values.length;
    if (startIndex >= length || endIndex > length) {
      return [];
    }
    return myBooksListBox.values.toList().sublist(startIndex, endIndex);
  }
}
