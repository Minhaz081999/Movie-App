import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:movie_app/features/SearchPage/presentation/screen/search_page.dart';

import '../features/DetailPage/presentation/screen/detail_page.dart';
import '../features/SplashScreen/presentation/screen/splash_screen.dart';
import '../shared/presentation/screen/main_nab_bar_screen.dart';

class Routes {
  static Route<dynamic> onGenerateRoute(RouteSettings settings) {
     Widget widget;

    switch (settings.name) {
      case MainBottomNavScreen.name:
        widget = MainBottomNavScreen();
        break;
      case DetailPage.name:
        final movieId = settings.arguments as String;
        widget = DetailPage(movieId: movieId );
        break;
      case SearchPage.name:
        widget = SearchPage();
        break;
      case SplashScreen.name:
        widget = SplashScreen();
        break;
      default:                           // ← এটা must লাগবে
        widget = MainBottomNavScreen();

    }

    return MaterialPageRoute(builder: (context) => widget);
  }
}