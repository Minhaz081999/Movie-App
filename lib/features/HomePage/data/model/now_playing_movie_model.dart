import 'dart:convert';

class NowPlayingResponseModel {

  final List<NowPlayingMovieModel>? results;

  NowPlayingResponseModel({ this.results});

  factory NowPlayingResponseModel.fromJson(Map<String, dynamic> json) {
    return NowPlayingResponseModel(

      results: json['results'] != null
          ? List<NowPlayingMovieModel>.from(
          json['results'].map((x) => NowPlayingMovieModel.fromJson(x)))
          : null,
    );
  }
}



class NowPlayingMovieModel {
  final bool? adult;
  final String? backdropPath;
  final List<int>? genreIds;
  final int? id;
  final String? originalLanguage;
  final String? originalTitle;
  final String? overview;
  final double? popularity;
  final String? posterPath;
  final String? releaseDate;
  final String? title;
  final bool? video;
  final double? voteAverage;
  final int? voteCount;

  NowPlayingMovieModel({
    this.adult,
    this.backdropPath,
    this.genreIds,
    this.id,
    this.originalLanguage,
    this.originalTitle,
    this.overview,
    this.popularity,
    this.posterPath,
    this.releaseDate,
    this.title,
    this.video,
    this.voteAverage,
    this.voteCount,
  });

  factory NowPlayingMovieModel.fromJson(Map<String, dynamic> json) {
    return NowPlayingMovieModel(
      adult: json['adult'],
      backdropPath: json['backdrop_path'],
      genreIds: json['genre_ids'] != null ? List<int>.from(json['genre_ids']) : null,
      id: json['id'],
      originalLanguage: json['original_language'],
      originalTitle: json['original_title'],
      overview: json['overview'],
      // popularity এবং voteAverage অনেক সময় int বা double মিক্স হয়ে আসে, তাই toDouble() সেফ।
      popularity: (json['popularity'] as num?)?.toDouble(),
      posterPath: json['poster_path'],
      releaseDate: json['release_date'],
      title: json['title'],
      video: json['video'],
      voteAverage: (json['vote_average'] as num?)?.toDouble(),
      voteCount: json['vote_count'],
    );
  }

  // ইমেজের ফুল লিঙ্ক পাওয়ার জন্য একটি হেল্পার ফাংশন
  // String get fullPosterPath => 'https://image.tmdb.org/t/p/w500$posterPath';
}