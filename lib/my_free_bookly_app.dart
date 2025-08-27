import 'package:bookly_clean/Core/Entities/my_book_entity.dart';
import 'package:bookly_clean/Core/UtiLs/my_custom_app_router.dart';
import 'package:bookly_clean/Core/UtiLs/my_custom_setup_service_locator.dart';
import 'package:bookly_clean/Features/My_Home_View/Data/Repo/my_home_view_repo_impl.dart';
import 'package:bookly_clean/Features/My_Home_View/Domain/Use_Cases/my_fetch_books_use_case.dart';
import 'package:bookly_clean/Features/My_Home_View/Domain/Use_Cases/my_fetch_newest_books_use_case.dart';
import 'package:bookly_clean/Features/My_Home_View/Presentation/Manager/My_Fetch_Books_Cubit/my_fetch_books_cubit.dart';
import 'package:bookly_clean/Features/My_Home_View/Presentation/Manager/My_Fetch_Newest_Books_Cubit/my_fetch_newest_books_cubit.dart';
import 'package:bookly_clean/my_custom_constants.dart';
import 'package:bookly_clean/my_custom_simple_bloc_observer.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hive_flutter/hive_flutter.dart';

void main() async {
  Bloc.observer = MyCustomSimpLeBLocObserver();
  myCustomSetupServiceLocator();
  await Hive.initFlutter();
  Hive.registerAdapter(MyBookEntityAdapter());
  await Hive.openBox<MyBookEntity>(kBooksBox);
  await Hive.openBox<MyBookEntity>(kNewestBooksBox);
  await Hive.openBox<MyBookEntity>(kSimiLarBooksBox);
  await Hive.openBox<MyBookEntity>(kSearchBooksBox);

  runApp(const MyFreeBookLyAPP());
}

class MyFreeBookLyAPP extends StatelessWidget {
  const MyFreeBookLyAPP({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create:
              (context) => MyCustomFetchBooksCubit(
                myCustomFetchBooksUseCase: MyCustomFetchBooksUseCase(
                  myCustomHomeViewRepo:
                      getIt.get<MyCustomHomeViewRepoImpLement>(),
                ),
              )..myCustomFetchBooksMethod(pageNumber: 0),
        ),
        BlocProvider(
          create:
              (context) => MyCustomFetchNewestBooksCubit(
                myCustomFetchNewestBooksUseCase:
                    MyCustomFetchNewestBooksUseCase(
                      myCustomHomeViewRepo:
                          getIt.get<MyCustomHomeViewRepoImpLement>(),
                    ),
              )..myCustomFetchNewestBooksMethod(pageNumber: 0),
        ),
      ],
      child: MaterialApp.router(
        debugShowCheckedModeBanner: false,
        routerConfig: MyCustomAPPRouter.router,
        theme: ThemeData.dark().copyWith(
          scaffoldBackgroundColor: kPrimaryCoLor,
        ),
      ),
    );
  }
}
