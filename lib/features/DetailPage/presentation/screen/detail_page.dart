import 'package:flutter/material.dart';
import 'package:movie_app/features/DetailPage/presentation/provider/movie_cast_provider.dart';
import 'package:movie_app/features/DetailPage/presentation/provider/movie_detail_provider.dart';
import 'package:movie_app/features/WishListPage/presentation/provider/wish_list_provider.dart';
import 'package:provider/provider.dart';
import '../../../../shared/presentation/widget/app_network_image.dart';
import '../../../WishListPage/data/models/wish_list_model.dart';
import '../provider/review_provider.dart';
import '../widget/about_movie.dart';
import '../widget/cast_movie.dart';
import '../widget/info_item.dart';
import '../widget/review_movie.dart';

class DetailPage extends StatefulWidget {
  const DetailPage({super.key, required this.movieId});

  static const String name = '/detail-page';
  final String movieId;

  @override
  State<DetailPage> createState() => _DetailPageState();
}

class _DetailPageState extends State<DetailPage> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      // ১. প্রথমে MovieDetailProvider-এর রেফারেন্স নাও
      final detailProvider = context.read<MovieDetailProvider>();


      // ---------------- Detail api calling -----------------------
      // ২. মুভি ডিটেইল নিয়ে আসার জন্য অপেক্ষা (await) করো
      bool success = await detailProvider.getMovieDetail(widget.movieId);
      if (!success || detailProvider.movieDetail == null) return; // early exit
      // ৩. যদি ডাটা সফলভাবে আসে এবং movieDetail নাল না হয়
      if (success && detailProvider.movieDetail != null) {
        // ৪. এবার imdbId টা একটা ভেরিয়েবলে নাও
        final String imdbId = detailProvider.movieDetail?.imdbId ?? '';

        // ৫. এখন এই আইডি দিয়ে বাকি দুটো কল করো
        if (mounted && imdbId.isNotEmpty) {
          // mounted চেক করা ভালো প্র্যাকটিস
          // দুটো একসাথে fetch করো, chain না করে
          await Future.wait([
            context.read<MovieCastProvider>().getMovieCast(imdbId),
            context.read<ReviewProvider>().getMovieReviews(imdbId),
          ]);
        }
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    // final detailProvider = context.read<MovieDetailProvider>();
    // final castProvider = context.read<MovieCastProvider>();

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          onPressed: () => Navigator.pop(context),
          icon: const Icon(Icons.arrow_back_ios_sharp, color: Colors.white),
        ),
        title: const Text('Detail Page'),
        centerTitle: true,
        actions: [
          Consumer2<WishlistProvider, MovieDetailProvider>(
            builder: (context, wishlistProvider, detailProvider, child) {
              // মুভি ডিটেইল এখনো লোড না হলে বা লোডিং থাকলে আইকন দেখাবে না বা ডিফল্ট দেখাবে
              if (detailProvider.isLoading ||
                  detailProvider.movieDetail == null) {
                return const Padding(
                  padding: EdgeInsets.all(16.0),
                  child: SizedBox(
                    width: 20,
                    height: 20,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  ),
                );
              }
              if (detailProvider.movieDetail == null) return const SizedBox();
              final detail = detailProvider.movieDetail!;
              // কাস্ট প্রোভাইডার থেকেও ডাটা নিতে পারো, তবে আইডি চেক করার জন্য detail-ই যথেষ্ট
              final bool isSaved = wishlistProvider.isFavorite(
                detail.imdbId.toString(),
              );

              return IconButton(
                onPressed: () {
                  // কাস্ট ডাটা পাওয়া যাচ্ছে কি না চেক করে নাও (যেহেতু এটি অন্য প্রোভাইডার)
                  final cast = context.read<MovieCastProvider>().castData;
                  if (cast == null) return;

                  final movieItem = WishlistModel(
                    id: detail.imdbId.toString(),
                    title: cast.primaryTitle,
                    posterUrl: detail.fullPosterUrl,
                    rating: cast.rating.aggregateRating.toString(),
                    year: cast.startYear.toString(),
                    runtime: '${(cast.runtimeSeconds / 60).floor()} minutes',
                    genre: cast.genres.isNotEmpty ? cast.genres.first : 'N/A',
                  );

                  wishlistProvider.toggleWishlist(movieItem);
                },
                icon: Icon(
                  isSaved ? Icons.bookmark : Icons.bookmark_border,
                  color: isSaved ? Colors.white : Colors.white60,
                ),
              );
            },
          ),
        ],
      ),
      extendBodyBehindAppBar: true,
      body: Consumer2<MovieDetailProvider, MovieCastProvider>(
        builder: (context, movieDetailProvider, movieCastProvider, _) {
          // গুরুত্বপূর্ণ: যদি লোডিং চলে অথবা ডাটা এখনো নাল থাকে, তবে লোডার দেখাবে।
          // এটিই আপনার Null Check এরর সমাধান করবে।
          if (movieDetailProvider.isLoading ||
              movieCastProvider.isLoading ||
              movieDetailProvider.movieDetail == null ||
              movieCastProvider.castData == null) {
            return const Center(child: CircularProgressIndicator());
          }

          // এরর মেসেজ চেক
          if (movieDetailProvider.errorMessage.isNotEmpty ||
              movieCastProvider.errorMessage.isNotEmpty) {
            return const Center(
              child: Text(
                "Failed to load movie details",
                style: TextStyle(color: Colors.white),
              ),
            );
          }

          final detail = movieDetailProvider.movieDetail!;
          final cast = movieCastProvider.castData!;

          return SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 60),
                SizedBox(
                  height: 400,
                  child: Stack(
                    children: [
                      // Backdrop image
                      AppNetworkImage(
                        imageUrl: detail.fullBackdropUrl,
                        height: 300,
                        width: double.maxFinite,
                        bottomLeft: 30,
                        bottomRight: 30,
                      ),
                      // Rating
                      Positioned(
                        bottom: 120,
                        right: 16,
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 4,
                          ),
                          decoration: BoxDecoration(
                            color: const Color.fromRGBO(36, 42, 50, 0.7),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Row(
                            children: [
                              const Icon(
                                Icons.star_border,
                                color: Colors.orange,
                                size: 18,
                              ),
                              const SizedBox(width: 4),
                              Text(
                                cast.rating.aggregateRating.toString(),
                                style: const TextStyle(
                                  color: Colors.orange,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      // Poster image
                      Positioned(
                        left: 30,
                        bottom: 30,
                        child: AppNetworkImage(
                          imageUrl: detail.fullPosterUrl,
                          height: 140,
                          width: 100,
                        ),
                      ),
                      // Movie Title
                      Positioned(
                        left: 150,
                        bottom: 65,
                        right: 16,
                        child: Text(
                          cast.primaryTitle,
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ),
                ),

                // Meta Row (Year, Runtime, Genre)
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 24),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      InfoItem(
                        icon: Icons.calendar_today_outlined,
                        text: cast.startYear.toString(),
                      ),
                      _buildDivider(),
                      InfoItem(
                        icon: Icons.watch_later_outlined,
                        text: '${(cast.runtimeSeconds / 60).floor()} minutes',
                      ),
                      _buildDivider(),
                      InfoItem(
                        icon: Icons.confirmation_num_outlined,
                        text: cast.genres.isNotEmpty
                            ? cast.genres.first
                            : 'N/A',
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 20),

                // TabBar Section
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 24),
                  child: DefaultTabController(
                    length: 3,
                    child: Column(
                      children: [
                        const TabBar(
                          isScrollable: true,
                          indicatorColor: Color(0xFF3A3F47),
                          tabAlignment: TabAlignment.start,
                          indicatorWeight: 4,
                          labelColor: Colors.white,
                          dividerColor: Colors.transparent,
                          unselectedLabelColor: Colors.white70,
                          labelStyle: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                          tabs: [
                            Tab(text: 'About Movie'),
                            Tab(text: 'Reviews'),
                            Tab(text: 'Cast'),
                          ],
                        ),
                        const SizedBox(height: 24),
                        SizedBox(
                          height: 300,
                          child: Consumer<ReviewProvider>(
                            builder: (context, reviewProvider, _) {
                              // ১. লোডিং চেক: যদি রিভিউ ডাটা এখনো আসছে এমন হয়
                              if (reviewProvider.isLoading) {
                                return const Center(
                                  child: CircularProgressIndicator(),
                                );
                              }


                              // ২. কাস্ট এবং রিভিউ ডাটার সেফটি চেক
                              // এখানে আমরা চেক করছি cast ডাটা এবং reviewData দুটোই ঠিকঠাক আছে কিনা
                              // তোমার লজিক অনুযায়ী যদি কাস্ট মডেলটি প্রয়োজনীয় হয়

                              // ৩. সব ডাটা থাকলেই কেবল ট্যাব ভিউ দেখাবে
                              return TabBarView(
                                children: [
                                  // plot না থাকলে fallback দেখাও
                                  cast.plot.isNotEmpty
                                      ? AboutMovie(description: cast.plot)
                                      : const Center(
                                          child: Text(
                                            'No description available',
                                          ),
                                        ),

                                  // review না থাকলে fallback দেখাও
                                  reviewProvider.reviewData != null
                                      ? Review(
                                          reviewData: reviewProvider.reviewData,
                                        )
                                      : const Center(
                                          child: Text('No reviews available'),
                                        ),

                                  CastMovie(castModel: cast),
                                ],
                              );
                            },
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildDivider() {
    return Container(
      height: 20,
      width: 1,
      margin: const EdgeInsets.symmetric(horizontal: 10),
      color: Colors.grey.withAlpha(100),
    );
  }
}
