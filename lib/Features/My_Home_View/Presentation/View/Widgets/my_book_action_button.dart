import 'package:bookly_clean/Core/Entities/my_book_entity.dart';
import 'package:bookly_clean/Core/Methods/my_custom_launch_url_method.dart';
import 'package:bookly_clean/Features/My_Home_View/Presentation/View/Widgets/my_book_text_button.dart';
import 'package:flutter/material.dart';

class MyCustomBookActionButton extends StatelessWidget {
  const MyCustomBookActionButton({super.key, required this.myBookEntity});
  final MyBookEntity myBookEntity;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: MyCustomBookTextButton(
            onPressed: () {},
            backGroundCoLor: Colors.white,
            text: "Free",
            textCoLor: Colors.black,
            borderRadius: const BorderRadius.only(
              topLeft: Radius.circular(10),
              bottomLeft: Radius.circular(10),
            ),
          ),
        ),
        Expanded(
          child: MyCustomBookTextButton(
            onPressed: () async {
              myCustomLaunchUrLMethod(context, myBookEntity.bookUrL!);
            },
            backGroundCoLor: const Color(0xFFEF8262),
            text: myCustomGetTextMethod(myBookEntity),
            textCoLor: Colors.white,
            borderRadius: const BorderRadius.only(
              topRight: Radius.circular(10),
              bottomRight: Radius.circular(10),
            ),
          ),
        ),
      ],
    );
  }

  String myCustomGetTextMethod(MyBookEntity myBookEntity) {
    if (myBookEntity.bookUrL == null) {
      return "Not AvaLiabLe";
    } else {
      return "Preview";
    }
  }
}
