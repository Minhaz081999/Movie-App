class Url {

  static const String _baseUrl = 'https://api.imdbapi.dev';
  // https://api.imdbapi.dev/titles?types=MOVIE
//  static const String signUpUrl = '${_baseUrl}/auth/signup';
 static const String typeMovieUrl = '$_baseUrl/titles?types=MOVIE';

 // https://api.themoviedb.org/3/movie/now_playing?api_key=38e61227f85671163c275f9bd95a8803&language=en-US&page=1
 // https://api.themoviedb.org/3/movie/popular?api_key=38e61227f85671163c275f9bd95a8803&language=en-US&page=1 static const String _baseUrl2 = 'https://api.themoviedb.org/3/movie';
static const String apiKey = '38e61227f85671163c275f9bd95a8803';
static const String _baseUrl2 = 'https://api.themoviedb.org/3/movie';
static const String tmdbMovieImage = 'https://image.tmdb.org/t/p/w500';
static const String nowPlayingMovieUrl = '$_baseUrl2/now_playing?api_key=$apiKey&language=en-US&page=1';
static const String popularMovieUrl = '$_baseUrl2/popular?api_key=$apiKey&language=en-US&page=1';
static const String upcomingMovieUrl = '$_baseUrl2/upcoming?api_key=$apiKey&language=en-US&page=1';
static const String topratedMovieUrl = '$_baseUrl2/top_rated?api_key=$apiKey&language=en-US&page=1';
// -------------- Movie detail ------------------
//  https://api.themoviedb.org/3/movie/1318447?api_key=38e61227f85671163c275f9bd95a8803&language=en-US

  static  String movieDetailUrl(String movieId ) =>
    '$_baseUrl2/$movieId?api_key=$apiKey&language=en-US';
// ---------------- Cast --------------------
 // https://api.imdbapi.dev/titles/tt16431404
static  String castUrl(String movieId ) =>
    '$_baseUrl/titles/$movieId';
// --------------- Review ------------------------
// https://api.themoviedb.org/3/movie/tt16431404/reviews?api_key=38e61227f85671163c275f9bd95a8803&language=en-US&page=1
static  String reviewUrl(String movieId ) =>
    '$_baseUrl2/$movieId/reviews?api_key=$apiKey&language=en-US&page=1';
// ----------------- SEARCH --------------------
// https://api.themoviedb.org/3/search/movie?api_key=38e61227f85671163c275f9bd95a8803&query=Black%20Adam&include_adult=false&language=en-US&page=1
static  String searchUrl(String query) =>
    'https://api.themoviedb.org/3/search/movie?api_key=$apiKey&query=$query&include_adult=false&language=en-US&page=1';

// ----------- Free movie search title ---------------
// https://api.imdbapi.dev/search/titles?query=spiderman
static String searchUrl2(String query) =>
    'https://api.imdbapi.dev/search/titles?query=$query';
}