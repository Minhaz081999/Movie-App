import 'dart:convert';

// এটি হলো মেইন রেসপন্স মডেল যা 'titles' লিস্টটি হোল্ড করবে
class MovieResponseModel {
  final List<MovieModel>? titles;

  MovieResponseModel({this.titles});

  factory MovieResponseModel.fromJson(Map<String, dynamic> json) {
    return MovieResponseModel(
      titles: json['titles'] != null
          ? List<MovieModel>.from(
          json['titles'].map((x) => MovieModel.fromJson(x)))
          : null,
    );
  }
}

// প্রতিটি মুভির জন্য আলাদা মডেল
class MovieModel {
  final String? id;
  final String? type;
  final String? primaryTitle;
  final String? originalTitle;
  final PrimaryImage? primaryImage;
  final int? startYear;
  final int? runtimeSeconds;
  final List<String>? genres;
  final Rating? rating;
  final String? plot;

  MovieModel({
    this.id,
    this.type,
    this.primaryTitle,
    this.originalTitle,
    this.primaryImage,
    this.startYear,
    this.runtimeSeconds,
    this.genres,
    this.rating,
    this.plot,
  });

  factory MovieModel.fromJson(Map<String, dynamic> json) {
    return MovieModel(
      id: json['id'],
      type: json['type'],
      primaryTitle: json['primaryTitle'],
      originalTitle: json['originalTitle'],
      primaryImage: json['primaryImage'] != null
          ? PrimaryImage.fromJson(json['primaryImage'])
          : null,
      startYear: json['startYear'],
      runtimeSeconds: json['runtimeSeconds'],
      genres: json['genres'] != null ? List<String>.from(json['genres']) : null,
      rating: json['rating'] != null ? Rating.fromJson(json['rating']) : null,
      plot: json['plot'],
    );
  }
}

// ইমেজের জন্য আলাদা ক্লাস
class PrimaryImage {
  final String? url ;
  final int? width;
  final int? height;

  PrimaryImage({this.url, this.width, this.height});

  factory PrimaryImage.fromJson(Map<String, dynamic> json) {
    return PrimaryImage(
      url: json['url'] ?? '',
      width: json['width'],
      height: json['height'],
    );
  }
}

// রেটিং এর জন্য আলাদা ক্লাস
class Rating {
  final double? aggregateRating;
  final int? voteCount;

  Rating({this.aggregateRating, this.voteCount});

  factory Rating.fromJson(Map<String, dynamic> json) {
    return Rating(
      // num ব্যবহার করা হয়েছে যাতে int বা double যাই আসুক তা double-এ কনভার্ট হয়
      aggregateRating: (json['aggregateRating'] as num?)?.toDouble(),
      voteCount: json['voteCount'],
    );
  }
}