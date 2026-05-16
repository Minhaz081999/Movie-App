import 'package:flutter/material.dart';
import 'package:movie_app/app/app_colors.dart';
import 'package:movie_app/features/SplashScreen/presentation/widget/app_logo.dart';
import 'package:movie_app/shared/presentation/providers/main_nav_bar_provider.dart';
import 'package:provider/provider.dart';
import '../../../../app/asset_paths.dart';
import '../provider/movie_search_provider.dart';
import '../widget/search_movie_card.dart';

class SearchPage extends StatefulWidget {
  const SearchPage({super.key});
  static const String name = '/search-page';

  @override
  State<SearchPage> createState() => _SearchPageState();
}

class _SearchPageState extends State<SearchPage> {
  final TextEditingController _searchController = TextEditingController();

  // Provider-এর সঠিক reference রাখার জন্য
  late MovieSearchProvider _searchProviderRef;

  @override
  void initState() {
    super.initState();
    // initState-এ Provider-এর আসল instance নিয়ে রাখো
    _searchProviderRef = context.read<MovieSearchProvider>();
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      onPopInvokedWithResult:(bool canPop, dynamic result)async{
        if (canPop) {
          return;
        } else {
          context.read<MainNavBarProvider>().backToHome();
        }
      },
      child: Scaffold(
        appBar: AppBar(
          elevation: 0,
          leading: IconButton(
            onPressed: () => context.read<MainNavBarProvider>().backToHome(),
            icon: const Icon(Icons.arrow_back_ios_sharp, color: Colors.white),
          ),
          title: const Text('Search', style: TextStyle(color: Colors.white)),
          centerTitle: true,
          actions: [
            IconButton(
              onPressed: () {},
              icon: const Icon(Icons.info_outline, color: Colors.white),
            ),
          ],
        ),
        body: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0),
          child: Column(
            children: [
              const SizedBox(height: 10),
              TextField(
                controller: _searchController,
                onChanged: (value) {
                  // Provider এখন নিজেই debounce handle করে
                  context.read<MovieSearchProvider>().searchMovies(value);
                },
                style: const TextStyle(color: Colors.white),
                decoration: InputDecoration(
                  hintText: "Search",
                  hintStyle: const TextStyle(color: Colors.grey),
                  suffixIcon: const Icon(Icons.search, color: Colors.grey),
                  filled: true,
                  fillColor: AppColors.searchFieldColor,
                  contentPadding: const EdgeInsets.symmetric(
                      horizontal: 20, vertical: 15),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(20),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),
              const SizedBox(height: 20),
              Expanded(
                child: Consumer<MovieSearchProvider>(
                  builder: (context, searchProvider, child) {
                    if (searchProvider.isLoading) {
                      return const Center(child: CircularProgressIndicator());
                    }

                    if (searchProvider.errorMessage.isNotEmpty) {
                      return Center(
                        child: Text(searchProvider.errorMessage,
                            style: const TextStyle(color: Colors.white)),
                      );
                    }

                    if (searchProvider.searchResults.isEmpty) {
                      return const Center(
                        child: AppLogo(assetImage: AssetPaths.noSearchPng, width: 252, height: 190,)
                      );
                    }

                    return ListView.builder(
                      itemCount: searchProvider.searchResults.length,
                      itemBuilder: (context, index) {
                        // ভেতরে আর আলাদা check দরকার নেই, উপরে Consumer-ই handle করেছে
                        final movie = searchProvider.searchResults[index];
                        return SearchMovieCard(movie: movie);
                      },
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  void dispose() {
    _searchController.dispose();
    // এখন সঠিক Provider instance-এর clearSearch() call হচ্ছে
    _searchProviderRef.clearSearch();
    super.dispose();
  }
}