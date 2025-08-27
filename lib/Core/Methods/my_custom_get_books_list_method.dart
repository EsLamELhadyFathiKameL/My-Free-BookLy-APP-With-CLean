import 'package:bookly_clean/Core/Entities/my_book_entity.dart';
import 'package:bookly_clean/Core/ModeL/book_model.dart';

List<MyBookEntity> myCustomGetBooksListMethod(Map<String, dynamic> data) {
  List<MyBookEntity> myBooksList = [];
  for (var book in data["items"]) {
    myBooksList.add(BookModel.fromJson(book));
  }
  return myBooksList;
}
