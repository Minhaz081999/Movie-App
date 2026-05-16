import 'package:flutter/material.dart';
import '../../../../app/urls/url.dart';
import '../../../../core/network_caller/network_response.dart';
import '../../../../core/network_caller/setup_network_caller.dart';
import '../../data/models/review_about_movie.dart';

class ReviewProvider extends ChangeNotifier {
  bool _isLoading = false;
  String _errorMessage = '';


  bool get isLoading => _isLoading;
  String get errorMessage => _errorMessage;

  // UI use this
  MovieReviewModel? _reviewData;
  MovieReviewModel? get reviewData => _reviewData;

  // ----------------- API CALLING ----------------
  // ------------------ Get Movie Reviews ------------------
  Future<bool> getMovieReviews(String movieId) async {
    _isLoading = true;
    _errorMessage = '';
    _reviewData = null; // নতুন রিভিউ লোড করার আগে আগেরগুলো ক্লিয়ার করা
    notifyListeners();

    final NetworkResponse response = await getNetworkCaller().getRequest(
      Url.reviewUrl(movieId),
    );

    if (response.isSuccess) {
      try {
        _reviewData = MovieReviewModel.fromJson(response.body!);
        _errorMessage = '';
      } catch (e) {
        _errorMessage = 'Review data parsing error';
      }
      _isLoading = false;
      notifyListeners();
      return true;
    } else {
      _errorMessage = response.errorMessage ?? 'Failed to load reviews';
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }
}
