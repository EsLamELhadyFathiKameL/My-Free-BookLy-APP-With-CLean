import 'package:bookly_clean/Core/Entities/my_book_entity.dart';
import 'package:bookly_clean/Features/My_Home_View/Presentation/View/Widgets/my_book_details_section.dart';
import 'package:bookly_clean/Features/My_Home_View/Presentation/View/Widgets/my_similar_book_details_section.dart';
import 'package:flutter/material.dart';

class MyCustomBookDetaiLsViewBody extends StatelessWidget {
  const MyCustomBookDetaiLsViewBody({super.key, required this.myBookEntity});
  final MyBookEntity myBookEntity;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: CustomScrollView(
        physics: const BouncingScrollPhysics(),
        slivers: [
          SliverToBoxAdapter(
            child: MyCustomBookDetaiLsSection(myBookEntity: myBookEntity),
          ),
          const SliverFillRemaining(
            hasScrollBody: false,
            child: MyCustomSimiLarBookDetaiLsSection(),
          ),
        ],
      ),
    );
  }
}
