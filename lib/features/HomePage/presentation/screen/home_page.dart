import 'package:flutter/material.dart';
import 'package:http/http.dart';
import 'package:movie_app/app/urls/url.dart';
import 'package:movie_app/features/HomePage/presentation/provider/now_playing_provider.dart';
import 'package:movie_app/features/SearchPage/presentation/screen/search_page.dart';
import 'package:provider/provider.dart';
import 'package:movie_app/app/extension/utils_extension.dart';
import 'package:movie_app/features/HomePage/presentation/widget/home_card.dart';

import '../../../../app/app_colors.dart';
import '../provider/movie_list_provider.dart';
import '../widget/home_grid_view.dart';
import '../widget/tab_bar_and_view.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_){
      context.read<MovieProvider>().getMovies(Url.typeMovieUrl);
     // context.read<NowPlayingProvider>().getNowPlayingMovies(Url.nowPlayingMovieUrl, 'now_playing');
    });


  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: Column(
              crossAxisAlignment: .start,
              children: [
                //--------- Text ---------------
                const SizedBox(height: 20),
                Text(
                  'What do you want to watch',
                  style: context.textTheme.headlineMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                // -------- Search bar -----------
                const SizedBox(height: 24),
                 TextField(
                   readOnly: true, // কিবোর্ড আসবে না
                   onTap: () {
                     Navigator.pushNamed(context, SearchPage.name);
                   },
                    decoration: const InputDecoration(
                      hintText: 'Search',
                      suffixIcon: Icon(Icons.search),
                    ),

                  ),

                // ------List view horizontal card---------
                const SizedBox(height: 24),
                Consumer<MovieProvider>(
                  builder: (context, movieProvider, child) {
                    if (movieProvider.isLoading) {
                      return const Center(
                        child: CircularProgressIndicator(),
                      );
                    } else if (movieProvider.errorMessage != null) {
                      return Center(
                        child: Text(movieProvider.errorMessage!),
                      );
                    }
                    return HomeCard( movieList: movieProvider.movies );
                  }
                ),
                //------- Tab Bar ---------------
                TabBarAndView(),
              ],
            ),
          ),
        ),
      ),
    );
  }
}


