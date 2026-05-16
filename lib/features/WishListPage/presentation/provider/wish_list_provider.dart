import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';

import '../../data/models/wish_list_model.dart';

class WishlistProvider extends ChangeNotifier {
  List<WishlistModel> _wishlistItems = [];
  static const String _key = 'user_wishlist';

  List<WishlistModel> get allWishlistItems => _wishlistItems;

  WishlistProvider() {
    _loadFromPrefs(); // প্রোভাইডার তৈরি হওয়ার সময় ডাটা লোড হবে
  }

  // উইশলিস্টে আছে কি না চেক করা
  bool isFavorite(String movieId) {
    return _wishlistItems.any((item) => item.id == movieId);
  }

  // টগল লজিক (অ্যাড বা রিমুভ)
  Future<void> toggleWishlist(WishlistModel movie) async {
    final index = _wishlistItems.indexWhere((item) => item.id == movie.id);

    if (index >= 0) {
      _wishlistItems.removeAt(index); // থাকলে রিমুভ
    } else {
      _wishlistItems.add(movie); // না থাকলে অ্যাড
    }

    await _saveToPrefs();
    notifyListeners();
  }

  // লোকাল মেমোরিতে সেভ করা
  Future<void> _saveToPrefs() async {
    final prefs = await SharedPreferences.getInstance();
    // অবজেক্ট লিস্টকে String লিস্টে রূপান্তর
    List<String> jsonList = _wishlistItems.map((item) => item.toJson()).toList();
    await prefs.setStringList(_key, jsonList);
  }

  // লোকাল মেমোরি থেকে ডাটা রিড করা
  Future<void> _loadFromPrefs() async {
    final prefs = await SharedPreferences.getInstance();
    List<String>? jsonList = prefs.getStringList(_key);

    if (jsonList != null) {
      _wishlistItems = jsonList.map((item) => WishlistModel.fromJson(item)).toList();
      notifyListeners();
    }
  }
}