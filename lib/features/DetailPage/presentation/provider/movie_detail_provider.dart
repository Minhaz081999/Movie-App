import 'package:flutter/material.dart';
import '../../../../app/urls/url.dart';
import '../../../../core/network_caller/network_response.dart';
import '../../../../core/network_caller/setup_network_caller.dart';
import '../../data/models/movie_detail_model.dart';

class MovieDetailProvider extends ChangeNotifier {
  bool _isLoading = false;
  String _errorMessage = '';

  bool get isLoading => _isLoading;
  String get errorMessage => _errorMessage;

  // ui use korbe
  MovieDetailModel? _movieDetail;
  MovieDetailModel? get movieDetail => _movieDetail;

  Future<bool> getMovieDetail(String movieId) async {
    _isLoading = true;
    _errorMessage = '';
    _movieDetail = null;
    notifyListeners();

    final NetworkResponse response = await getNetworkCaller().getRequest(
      Url.movieDetailUrl(movieId),
    );

    if (response.isSuccess) {
      _movieDetail = MovieDetailModel.fromJson(response.body!);
      _isLoading = false;
      notifyListeners();
      return true;
    } else {
      _errorMessage = response.errorMessage ?? 'Something went wrong';
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }
}
