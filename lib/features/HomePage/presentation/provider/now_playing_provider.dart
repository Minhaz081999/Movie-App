import 'package:flutter/material.dart';

import '../../../../core/network_caller/network_response.dart';
import '../../../../core/network_caller/setup_network_caller.dart';
import '../../data/model/now_playing_movie_model.dart';

class NowPlayingProvider extends ChangeNotifier {
  bool _isLoading = false;
  String _errorMessage = '';
  NowPlayingResponseModel? _nowPlayingResponse;

  // Getters
  bool get isLoading => _isLoading;
  String get errorMessage => _errorMessage;

  // মুভি লিস্ট সরাসরি পাওয়ার জন্য গেটার
  // List<NowPlayingMovieModel> get movieList => _nowPlayingResponse?.results ?? [];
  List<NowPlayingMovieModel> nowPlayingList = [];
  List<NowPlayingMovieModel> popularList = [];
  List<NowPlayingMovieModel> upcomingList = [];
  List<NowPlayingMovieModel> topRatedList = [];
  // এপিআই কল করার ফাংশন
  // -------------------- api calling --------------------
  Future<bool> getNowPlayingMovies(String url, String category ) async {
    _isLoading = true;
    _errorMessage = '';
    notifyListeners();

    // আপনার setup_network_caller থেকে getNetworkCaller() কল করা হচ্ছে
    final NetworkResponse response = await getNetworkCaller().getRequest(url);

    bool isSuccess = false;

    if (response.isSuccess) {
      // বডি নাল না হলে মডেল এ কনভার্ট করা
      if (response.body != null) {
        _nowPlayingResponse = NowPlayingResponseModel.fromJson(response.body!);
        if (category == 'now_playing') nowPlayingList = _nowPlayingResponse!.results ?? [];
        else if (category == 'popular') popularList = _nowPlayingResponse!.results ?? [];
        else if (category == 'upcoming') upcomingList = _nowPlayingResponse!.results ?? [];
        else if (category == 'top_rated') topRatedList = _nowPlayingResponse!.results ?? [];
        isSuccess = true;
      } else {
        _errorMessage = 'No data found';
      }
    } else {
      _errorMessage = response.errorMessage ?? 'Something went wrong';
    }

    _isLoading = false;
    notifyListeners();
    return isSuccess;
  }
  // -------------------------------
}