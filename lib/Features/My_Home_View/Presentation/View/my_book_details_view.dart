import 'package:bookly_clean/Core/Entities/my_book_entity.dart';
import 'package:bookly_clean/Features/My_Home_View/Presentation/Manager/My_Fetch_SimiLar_Books_Cubit/my_fetch_similar_books_cubit.dart';
import 'package:bookly_clean/Features/My_Home_View/Presentation/View/Widgets/my_book_details_view_app_bar.dart';
import 'package:bookly_clean/Features/My_Home_View/Presentation/View/Widgets/my_book_details_view_body.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class MyBookDetaiLsView extends StatefulWidget {
  const MyBookDetaiLsView({super.key, required this.myBookEntity});
  final MyBookEntity myBookEntity;

  @override
  State<MyBookDetaiLsView> createState() => _MyBookDetaiLsViewState();
}

class _MyBookDetaiLsViewState extends State<MyBookDetaiLsView> {
  @override
  void initState() {
    super.initState();
    BlocProvider.of<MyCustomFetchSimiLarBooksCubit>(
      context,
    ).myCustomFetchSimiLarBooksMethod(
      pageNumber: 0,
      bookCategory: widget.myBookEntity.bookTitLe ?? "",
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        automaticallyImplyLeading: false,
        title: const MyCustomBookDetaiLsViewAPPBar(),
      ),
      body: MyCustomBookDetaiLsViewBody(myBookEntity: widget.myBookEntity),
    );
  }
}
