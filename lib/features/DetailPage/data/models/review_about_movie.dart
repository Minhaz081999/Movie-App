class MovieReviewModel {
  final int id;
  final List<ReviewResult> results;

  MovieReviewModel({
    required this.id,
    required this.results,
  });

  factory MovieReviewModel.fromJson(Map<String, dynamic> json) {
    return MovieReviewModel(
      id: json['id'] ?? 0,
      results: (json['results'] as List? ?? [])
          .map((v) => ReviewResult.fromJson(v))
          .toList(),
    );
  }
}

class ReviewResult {
  final AuthorDetails? authorDetails;
  final String content;

  ReviewResult({
    this.authorDetails,
    required this.content,
  });

  factory ReviewResult.fromJson(Map<String, dynamic> json) {
    return ReviewResult(
      authorDetails: json['author_details'] != null
          ? AuthorDetails.fromJson(json['author_details'])
          : null,
      content: json['content'] ?? '',
    );
  }
}

class AuthorDetails {
  final String username;
  final String? avatarPath;
  final double? rating;  // double? করো


  AuthorDetails({
    required this.username,
    this.avatarPath,
    required this.rating,
  });

  factory AuthorDetails.fromJson(Map<String, dynamic> json) {
    return AuthorDetails(
      username: json['username'] ?? 'Unknown',
      avatarPath: json['avatar_path'], // এটি নাল হতে পারে
      rating: (json['rating'] as num?)?.toDouble(), // safe cast
    );
  }

  // /https://secure.gravatar.com/avatar/
  // Image URL helper
  String get avatarUrl =>
      avatarPath != null ? 'https://image.tmdb.org/t/p/w500$avatarPath' : '';
}