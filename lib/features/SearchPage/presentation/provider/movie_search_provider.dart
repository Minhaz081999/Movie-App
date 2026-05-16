import 'dart:async';
import 'package:flutter/material.dart';
import '../../../../app/urls/url.dart';
import '../../../../core/network_caller/network_response.dart';
import '../../../../core/network_caller/setup_network_caller.dart';
import '../../../DetailPage/data/models/movie_cast_model.dart';
import '../../../DetailPage/data/models/movie_detail_model.dart';
import '../../data/models/movie_search_model.dart';

class MovieSearchProvider extends ChangeNotifier {
  bool _isLoading = false;
  String _errorMessage = '';
  List<SearchModel> _searchResults = [];
  final Map<int, MovieCastModel> _movieExtraData = {};

  // ডিবাউন্স এবং race condition ঠেকানোর জন্য
  Timer? _debounceTimer;
  String? _activeQuery; // কোন query এখন চলছে সেটা track করা

  bool get isLoading => _isLoading;

  String get errorMessage => _errorMessage;

  List<SearchModel> get searchResults => _searchResults;

  Map<int, MovieCastModel> get movieExtraData => _movieExtraData;

  void searchMovies(String query) {
    // আগের debounce timer বাতিল করো
    _debounceTimer?.cancel();

    if (query.trim().isEmpty) {
      clearSearch();
      return;
    }

    // ৫০০ms অপেক্ষা করো, user টাইপ করা বন্ধ করলে তারপর API call
    _debounceTimer = Timer(const Duration(milliseconds: 500), () {
      _performSearch(query);
    });
  }

  // --------------- api calling -----------------------
  Future<void> _performSearch(String query) async {
    _activeQuery = query; // এই query টা এখন active

    _isLoading = true;
    _errorMessage = '';
    _searchResults = [];
    _movieExtraData.clear();
    notifyListeners();

    try {
      // ----- Search api calling ----------------------
      final NetworkResponse response = await getNetworkCaller().getRequest(
        Url.searchUrl(query),
      );

      // এই query এখনো active আছে কিনা চেক করো
      // না থাকলে মানে নতুন search এসে গেছে, এই result ফেলে দাও
      if (_activeQuery != query) return;

      if (response.isSuccess && response.body != null) {
        final movieSearchModel = MovieSearchModel.fromJson(response.body!);
        _searchResults = movieSearchModel.results;

        // *** গুরুত্বপূর্ণ: আগে results দেখাও, তারপর extra data লোড করো ***
        _isLoading = false;
        notifyListeners();
        // -----------------------------------------------------------------------------

        // এখন প্রতিটি মুভির extra data আলাদাভাবে আনো
        // প্রতিটি আসার সাথে সাথে UI আপডেট হবে
        await Future.wait(
          _searchResults.map((movie) async {
            // প্রতিটি ধাপে চেক করো এই query এখনো valid কিনা
            if (_activeQuery != query) return;

            // Detail api calling --------------------------------------------------
            final detailRes = await getNetworkCaller().getRequest(
              Url.movieDetailUrl(movie.id.toString()),
            );

            if (_activeQuery != query) return;

            if (detailRes.isSuccess && detailRes.body != null) {
              final detail = MovieDetailModel.fromJson(detailRes.body!);

              // Cast api calling ----------------------------------------------
              if (detail.imdbId != null && detail.imdbId!.isNotEmpty) {
                final castRes = await getNetworkCaller().getRequest(
                  Url.castUrl(detail.imdbId!),
                );

                if (_activeQuery != query) return;

                if (castRes.isSuccess && castRes.body != null) {
                  _movieExtraData[movie.id] = MovieCastModel.fromJson(
                    castRes.body!,
                  );

                  // *** একটা মুভির data আসার সাথে সাথেই UI আপডেট করো ***
                  notifyListeners();
                }
              }
            }
          }),
        );
      } else {
        if (_activeQuery != query) return;
        _errorMessage = response.errorMessage ?? 'Something went wrong';
        _isLoading = false;
        notifyListeners();
      }
    } catch (e) {
      if (_activeQuery != query) return;
      _errorMessage = 'An error occurred: $e';
      _isLoading = false;
      notifyListeners();
    }
  }

  void clearSearch() {
    _debounceTimer?.cancel();
    _activeQuery = null;
    _searchResults = [];
    _errorMessage = '';
    _movieExtraData.clear();
    notifyListeners();
  }

  @override
  void dispose() {
    _debounceTimer?.cancel();
    super.dispose();
  }
}
