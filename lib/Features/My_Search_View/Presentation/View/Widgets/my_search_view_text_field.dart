import 'package:bookly_clean/Features/My_Search_View/Presentation/Manager/My_Fetch_search_Books_Cubit/my_fetch_search_books_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';

class MyCustomSearchViewTextFieLd extends StatelessWidget {
  const MyCustomSearchViewTextFieLd({super.key});

  @override
  Widget build(BuildContext context) {
    return TextField(
      cursorColor: Colors.white,
      style: GoogleFonts.lumanosimo(color: Colors.white, fontSize: 15),
      onSubmitted: (value) {
        BlocProvider.of<MyCustomFetchSearchBooksCubit>(
          context,
        ).myCustomFetchSearchBooksMethod(pageNumber: 0, bookName: value);
      },
      decoration: InputDecoration(
        enabledBorder: buildOutlineInputBorder(),
        focusedBorder: buildOutlineInputBorder(),
        hintText: "Search",
        hintStyle: GoogleFonts.lumanosimo(
          color: Colors.white,
          fontSize: 17,
          fontWeight: FontWeight.bold,
        ),
        suffixIcon: IconButton(
          onPressed: () {
            FocusScope.of(context).unfocus();
          },
          icon: const Icon(Icons.search, size: 25, color: Colors.white),
        ),
      ),
    );
  }

  OutlineInputBorder buildOutlineInputBorder() {
    return OutlineInputBorder(
      borderSide: const BorderSide(color: Colors.white),
      borderRadius: BorderRadius.circular(12),
    );
  }
}
