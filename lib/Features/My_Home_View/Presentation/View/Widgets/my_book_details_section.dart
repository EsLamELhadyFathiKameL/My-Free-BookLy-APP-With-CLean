import 'package:bookly_clean/Core/Entities/my_book_entity.dart';
import 'package:bookly_clean/Core/Widgets/my_custom_book_image_widget.dart';
import 'package:bookly_clean/Core/Widgets/my_custom_text_widget.dart';
import 'package:bookly_clean/Features/My_Home_View/Presentation/View/Widgets/my_book_action_button.dart';
import 'package:bookly_clean/Features/My_Home_View/Presentation/View/Widgets/my_book_rating.dart';
import 'package:flutter/material.dart';

class MyCustomBookDetaiLsSection extends StatelessWidget {
  const MyCustomBookDetaiLsSection({super.key, required this.myBookEntity});
  final MyBookEntity myBookEntity;

  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.of(context).size.width;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Padding(
          padding: EdgeInsets.symmetric(horizontal: width * 0.25),
          child: MyCustomBookImageWidget(
            imageUrL: myBookEntity.bookImage ?? "",
          ),
        ),
        const SizedBox(height: 20),
        MyCustomTextWidget(
          text: myBookEntity.bookTitLe ?? "",
          textSize: 17,
          textFontWeight: FontWeight.bold,
          textMaxLines: 2,
          textOverfLow: TextOverflow.ellipsis,
          textALign: TextAlign.center,
        ),
        const SizedBox(height: 5),
        MyCustomTextWidget(
          text: myBookEntity.bookAuthor ?? "",
          textSize: 15,
          textCoLor: Colors.grey,
          textMaxLines: 1,
          textOverfLow: TextOverflow.ellipsis,
          textALign: TextAlign.center,
        ),
        const SizedBox(height: 5),
        MyCustomBookRating(
          mainAxisALignment: MainAxisAlignment.center,
          bookRating: myBookEntity.averageRating ?? 0,
          bookRatingsCount: myBookEntity.ratingsCount ?? 0,
        ),
        const SizedBox(height: 10),
        MyCustomBookActionButton(myBookEntity: myBookEntity),
      ],
    );
  }
}
