import 'package:bookly_clean/Core/UtiLs/my_custom_api_service.dart';
import 'package:bookly_clean/Features/My_Home_View/Data/Data_Sources/LocaL/my_home_view_local_data_source_impl.dart';
import 'package:bookly_clean/Features/My_Home_View/Data/Data_Sources/Remote/my_home_view_remote_data_source_impl.dart';
import 'package:bookly_clean/Features/My_Home_View/Data/Repo/my_home_view_repo_impl.dart';
import 'package:bookly_clean/Features/My_Search_View/Data/Data_Sources/LocaL/my_search_view_local_data_source_impl.dart';
import 'package:bookly_clean/Features/My_Search_View/Data/Data_Sources/Remote/my_search_view_remote_data_source_impl.dart';
import 'package:bookly_clean/Features/My_Search_View/Data/Repo/my_search_view_repo_impl.dart';
import 'package:get_it/get_it.dart';

final getIt = GetIt.instance;
void myCustomSetupServiceLocator() {
  getIt.registerSingleton<MyCustomHomeViewRepoImpLement>(
    MyCustomHomeViewRepoImpLement(
      myCustomHomeViewRemoteDataSource:
          MyCustomHomeViewRemoteDataSourceImpLement(
            myCustomAPIService: MyCustomAPIService(),
          ),
      myCustomHomeViewLocaLDataSource:
          MyCustomHomeViewLocaLDataSourceImpLement(),
    ),
  );
  getIt.registerSingleton<MyCustomSearchViewRepoImpLement>(
    MyCustomSearchViewRepoImpLement(
      myCustomSearchViewRemoteDataSource:
          MyCustomSearchViewRemoteDataSourceImpLement(
            myCustomAPIService: MyCustomAPIService(),
          ),
      myCustomSearchViewLocaLDataSource:
          MyCustomSearchViewLocaLDataSourceImpLement(),
    ),
  );
}
