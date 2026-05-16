import 'dart:convert';

class WishlistModel {
  final String id;
  final String title;
  final String posterUrl;
  final String rating;
  final String year;
  final String runtime;
  final String genre;

  WishlistModel({
    required this.id,
    required this.title,
    required this.posterUrl,
    required this.rating,
    required this.year,
    required this.runtime,
    required this.genre,
  });

  // অবজেক্টকে Map-এ রূপান্তর
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'title': title,
      'posterUrl': posterUrl,
      'rating': rating,
      'year': year,
      'runtime': runtime,
      'genre': genre,
    };
  }

  // Map থেকে অবজেক্ট তৈরি
  factory WishlistModel.fromMap(Map<String, dynamic> map) {
    return WishlistModel(
      id: map['id'] ?? '',
      title: map['title'] ?? '',
      posterUrl: map['posterUrl'] ?? '',
      rating: map['rating'] ?? '',
      year: map['year'] ?? '',
      runtime: map['runtime'] ?? '',
      genre: map['genre'] ?? '',
    );
  }

  // JSON String তৈরি করার জন্য
  String toJson() => json.encode(toMap());

  // JSON String থেকে অবজেক্ট পাওয়ার জন্য
  factory WishlistModel.fromJson(String source) =>
      WishlistModel.fromMap(json.decode(source));
}