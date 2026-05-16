import 'package:flutter/material.dart';
import '../../../../app/urls/url.dart';
import '../../../../core/network_caller/network_response.dart';
import '../../../../core/network_caller/setup_network_caller.dart';
import '../../data/models/movie_cast_model.dart';

class MovieCastProvider extends ChangeNotifier {
  bool _isLoading = false;
  String _errorMessage = '';


  bool get isLoading => _isLoading;
  String get errorMessage => _errorMessage;

// UI uses this
  MovieCastModel ? _castData;
  MovieCastModel ? get castData => _castData;

  // ------------- API calling cast -----------------
  // ------------------ Get Movie Cast Details ------------------
  Future<bool> getMovieCast(String movieId) async {
    _isLoading = true;
    _errorMessage = '';
    _castData = null; 
    notifyListeners();

    final NetworkResponse response = await getNetworkCaller().getRequest(
      Url.castUrl(movieId),
    );

    if (response.isSuccess) {
      // response.body['results'] হতে পারে যদি এপিআই স্ট্রাকচার তেমন হয়, 
      // তবে আপনার মডেল অনুযায়ী এটি সরাসরি অবজেক্ট ম্যাপ করছে।
      try {
         _castData = MovieCastModel.fromJson(response.body! );
         _errorMessage = '';
      } catch (e) {
         _errorMessage = 'Data parsing error';
      }
      _isLoading = false;
      notifyListeners();
      return true;
    } else {
      _errorMessage = response.errorMessage ?? 'Failed to load cast details';
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }
}
