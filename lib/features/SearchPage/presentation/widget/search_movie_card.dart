import 'package:flutter/material.dart';
import 'package:movie_app/features/SearchPage/presentation/provider/movie_search_provider.dart';
import 'package:movie_app/shared/presentation/widget/app_network_image.dart';
import 'package:provider/provider.dart';
import '../../../DetailPage/presentation/screen/detail_page.dart';
import '../../data/models/movie_search_model.dart';

class SearchMovieCard extends StatelessWidget {
  final SearchModel movie;


  const SearchMovieCard({
    super.key,
    required this.movie,

  });

  @override
  Widget build(BuildContext context) {
    // প্রোভাইডার থেকে এই নির্দিষ্ট মুভির কাস্ট ডাটাটি খুঁজে বের করা
    final searchProvider = context.watch<MovieSearchProvider>();
    final cast = searchProvider.movieExtraData[movie.id];

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 16),
      child: GestureDetector(
        onTap: (){
          Navigator.pushNamed(context, DetailPage.name, arguments: movie.id.toString());
        },
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Left side : Poster Image
            ClipRRect(
              borderRadius: BorderRadius.circular(16),
              child: AppNetworkImage(
                imageUrl: movie.fullPosterUrl,
                height: 120,
                width: 95,
              ),
            ),
            const SizedBox(width: 16),
            // Right side : title, rating, year,
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    movie.title,
                    style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Colors.white
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 8),

                  // রেটিং (যদি ডাটা না থাকে তবে '-' দেখাবে)
                  _buildIconText(
                    Icons.star_border,
                    cast?.rating.aggregateRating.toString() ?? movie.voteAverage.toString(),
                    Colors.orange,
                  ),

                  // জনরা
                  _buildIconText(
                    Icons.confirmation_num_outlined,
                    cast != null && cast.genres.isNotEmpty ? cast.genres.first : "N/A",
                    Colors.white70,
                  ),

                  // বছর
                  _buildIconText(
                    Icons.calendar_today_outlined,
                    movie.releaseDate.isNotEmpty ? movie.releaseDate.split('-')[0] : "N/A",
                    Colors.white70,
                  ),

                  // রানটাইম
                  _buildIconText(
                    Icons.watch_later_outlined,
                    cast != null ? '${(cast.runtimeSeconds / 60).floor()} minutes' : "N/A",
                    Colors.white70,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildIconText(IconData icon, String text, Color color) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 4.0),
      child: Row(
        children: [
          Icon(icon, size: 16, color: color),
          const SizedBox(width: 6),
          Text(text, style: TextStyle(color: color, fontSize: 14)),
        ],
      ),
    );
  }
}