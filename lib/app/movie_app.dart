import 'package:flutter/material.dart';
import 'package:movie_app/app/routes.dart';
import 'package:movie_app/features/HomePage/presentation/provider/now_playing_provider.dart';
import 'package:movie_app/features/SplashScreen/presentation/screen/splash_screen.dart';
import 'package:movie_app/features/WishListPage/presentation/provider/wish_list_provider.dart';
import 'package:movie_app/shared/presentation/providers/main_nav_bar_provider.dart';
import 'package:provider/provider.dart';

import '../features/DetailPage/presentation/provider/movie_cast_provider.dart';
import '../features/DetailPage/presentation/provider/movie_detail_provider.dart';
import '../features/DetailPage/presentation/provider/review_provider.dart';
import '../features/HomePage/presentation/provider/movie_list_provider.dart';
import '../features/SearchPage/presentation/provider/movie_search_provider.dart';
import '../shared/presentation/screen/main_nab_bar_screen.dart';
import 'app_theme.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => MovieProvider() ),
        ChangeNotifierProvider(create: (_) => NowPlayingProvider() ),
        ChangeNotifierProvider(create: (_) => MovieDetailProvider() ),
        ChangeNotifierProvider(create: (_) => MovieCastProvider() ),
        ChangeNotifierProvider(create: (_) => ReviewProvider() ),
        ChangeNotifierProvider(create: (_) => WishlistProvider() ),
        ChangeNotifierProvider(create: (_) => MovieSearchProvider() ),
        ChangeNotifierProvider(create: (_) => MainNavBarProvider() ),

      ],
      child: MaterialApp(
        title: 'Movie App',
        debugShowCheckedModeBanner: false,
        theme:AppTheme.darkTheme,
        // ---- Routes ------
        initialRoute: SplashScreen.name,
        onGenerateRoute: Routes.onGenerateRoute,

      ),
    );
  }
}