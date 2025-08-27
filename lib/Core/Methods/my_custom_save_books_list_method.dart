import 'package:bookly_clean/Core/Entities/my_book_entity.dart';
import 'package:hive_flutter/hive_flutter.dart';

void myCustomSaveBooksListMethod(
  List<MyBookEntity> myBooksList,
  String myBoxName,
) {
  var myBooksListBox = Hive.box<MyBookEntity>(myBoxName);
  myBooksListBox.addAll(myBooksList);
}
