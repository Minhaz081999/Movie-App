import 'dart:convert';

class MovieSearchModel2 {
  final List<SearchModel2> titles;

  MovieSearchModel2({required this.titles});

  factory MovieSearchModel2.fromJson(Map<String, dynamic> json) {
    return MovieSearchModel2(
      titles: (json['titles'] as List?)
              ?.map((item) => SearchModel2.fromJson(item))
              .toList() ?? [],
    );
  }
}

class SearchModel2 {
  final String imdb_id;
  final String type;
  final String primaryTitle;
  final String originalTitle;
  final String imageUrl;
  final int startYear;
  final double aggregateRating;
  final int voteCount;

  SearchModel2({
    required this.imdb_id,
    required this.type,
    required this.primaryTitle,
    required this.originalTitle,
    required this.imageUrl,
    required this.startYear,
    required this.aggregateRating,
    required this.voteCount,
  });

  factory SearchModel2.fromJson(Map<String, dynamic> json) {
    // ইমেজ ইউআরএল বের করার জন্য নেস্টেড অবজেক্ট চেক
    final primaryImage = json['primaryImage'];
    final String extractedImageUrl = primaryImage != null
        ? primaryImage['url'] ?? ''
        : 'https://via.placeholder.com/500x750?text=No+Image';

    // রেটিং অবজেক্ট চেক
    final ratingObj = json['rating'];

    return SearchModel2(
      imdb_id: json['id'] ?? '',
      type: json['type'] ?? '',
      primaryTitle: json['primaryTitle'] ?? 'Unknown',
      originalTitle: json['originalTitle'] ?? '',
      imageUrl: extractedImageUrl,
      startYear: json['startYear'] ?? 0,
      aggregateRating: (ratingObj != null && ratingObj['aggregateRating'] != null)
          ? (ratingObj['aggregateRating'] as num).toDouble()
          : 0.0,
      voteCount: (ratingObj != null && ratingObj['voteCount'] != null)
          ? ratingObj['voteCount'] as int
          : 0,
    );
  }
}