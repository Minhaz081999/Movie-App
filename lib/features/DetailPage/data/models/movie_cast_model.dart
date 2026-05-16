class MovieCastModel {
  final String id;
  final String primaryTitle;
  final int startYear;
  final int runtimeSeconds;
  final List<String> genres;
  final MovieRating rating;
  final String plot;
  final List<MovieStar> stars;

  MovieCastModel({
    required this.id,
    required this.primaryTitle,
    required this.startYear,
    required this.runtimeSeconds,
    required this.genres,
    required this.rating,
    required this.plot,
    required this.stars,
  });

  factory MovieCastModel.fromJson(Map<String, dynamic> json) {
    return MovieCastModel(
      id: json['id'] ?? '',
      primaryTitle: json['primaryTitle'] ?? '',
      startYear: json['startYear'] ?? 0,
      runtimeSeconds: json['runtimeSeconds'] ?? 0,
      genres: List<String>.from(json['genres'] ?? []),
      rating: MovieRating.fromJson(json['rating'] ?? {}),
      plot: json['plot'] ?? '',
      stars: (json['stars'] as List? ?? [])
          .map((star) => MovieStar.fromJson(star))
          .toList(),
    );
  }
}

class MovieRating {
  final double aggregateRating;

  MovieRating({required this.aggregateRating});

  factory MovieRating.fromJson(Map<String, dynamic> json) {
    return MovieRating(
      aggregateRating: (json['aggregateRating'] as num? ?? 0.0).toDouble(),
    );
  }
}

class MovieStar {
  final String id;
  final String displayName;
  final List<String> alternativeNames;
  final PrimaryImage? primaryImage;
  final List<String> primaryProfessions;

  MovieStar({
    required this.id,
    required this.displayName,
    required this.alternativeNames,
    this.primaryImage,
    required this.primaryProfessions,
  });

  factory MovieStar.fromJson(Map<String, dynamic> json) {
    return MovieStar(
      id: json['id'] ?? '',
      displayName: json['displayName'] ?? '',
      alternativeNames: List<String>.from(json['alternativeNames'] ?? []),
      primaryImage: json['primaryImage'] != null
          ? PrimaryImage.fromJson(json['primaryImage'])
          : null,
      primaryProfessions: List<String>.from(json['primaryProfessions'] ?? []),
    );
  }
}

class PrimaryImage {
  final String url;
  final int width;
  final int height;

  PrimaryImage({
    required this.url,
    required this.width,
    required this.height,
  });

  factory PrimaryImage.fromJson(Map<String, dynamic> json) {
    return PrimaryImage(
      url: json['url'] ?? '',
      width: json['width'] ?? 0,
      height: json['height'] ?? 0,
    );
  }
}