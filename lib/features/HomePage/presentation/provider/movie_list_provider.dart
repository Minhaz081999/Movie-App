import 'package:flutter/material.dart';
import '../../../../core/network_caller/network_response.dart';
import '../../../../core/network_caller/setup_network_caller.dart';
import '../../data/model/movie_response_model.dart';


class MovieProvider extends ChangeNotifier {
  // ১. ডাটা লিস্ট এবং স্টেট ভেরিয়েবল
  List<MovieModel> _movies = [];
  bool _isLoading = false;
  String? _errorMessage;

  // ২. গেটার্স (Getters)
  List<MovieModel> get movies => _movies;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;

  // ৩. এপিআই কল করার মেইন ফাংশন
  Future<bool> getMovies(String url) async {
    _isLoading = true;
    _errorMessage = null;
    _movies = []; // নতুন ডাটা লোড করার আগে লিস্ট খালি করে নেয়া ভালো
    notifyListeners();

    // getNetworkCaller() ব্যবহার করে রিকোয়েস্ট পাঠানো
    final NetworkResponse response = await getNetworkCaller().getRequest(url);

    bool isSuccess = false;

    if (response.isSuccess) {
      // JSON ডাটাকে মডেলে কনভার্ট করা
      final MovieResponseModel responseModel = MovieResponseModel.fromJson(response.body!);
      _movies = responseModel.titles ?? [];
      _errorMessage = null;
      isSuccess = true;
    } else {
      // এরর মেসেজ সেট করা
      _errorMessage = response.errorMessage ?? 'Failed to load movies';
    }

    _isLoading = false;
    notifyListeners();
    return isSuccess;
  }
}