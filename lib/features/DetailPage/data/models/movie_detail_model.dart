class MovieDetailModel {
  final int? id;
  final String? backdropPath;
  final String? imdbId;
  final String? originalTitle;
  final String? overview;
  final String? posterPath;

  MovieDetailModel({
    this.id,
    this.backdropPath,
    this.imdbId,
    this.originalTitle,
    this.overview,
    this.posterPath,
  });

  // JSON থেকে object
  factory MovieDetailModel.fromJson(Map<String, dynamic> json) {
    return MovieDetailModel(
      id: json['id'],
      backdropPath: json['backdrop_path'],
      imdbId: json['imdb_id'],
      originalTitle: json['original_title'],
      overview: json['overview'],
      posterPath: json['poster_path'],
    );
  }

  // object থেকে JSON
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'backdrop_path': backdropPath,
      'imdb_id': imdbId,
      'original_title': originalTitle,
      'overview': overview,
      'poster_path': posterPath,
    };
  }

  // Image URL helper
  String get fullPosterUrl =>
      posterPath != null ? 'https://image.tmdb.org/t/p/w500$posterPath' : '';

  String get fullBackdropUrl =>
      backdropPath != null ? 'https://image.tmdb.org/t/p/w780$backdropPath' : '';
}