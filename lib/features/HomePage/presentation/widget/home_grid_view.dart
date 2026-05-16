import 'package:flutter/material.dart';
import 'package:movie_app/features/DetailPage/presentation/screen/detail_page.dart';
import 'package:movie_app/features/HomePage/presentation/provider/now_playing_provider.dart';
import 'package:movie_app/shared/presentation/widget/app_network_image.dart';
import 'package:provider/provider.dart';

import '../../../../app/urls/url.dart';


class HomeGridView extends StatefulWidget {
  const HomeGridView({
    super.key,
    required this.category,
    required this.url,
  });

  final String category;
  final String url;

  @override
  State<HomeGridView> createState() => _HomeGridViewState();
}

class _HomeGridViewState extends State<HomeGridView> {

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_){
      context.read<NowPlayingProvider>().getNowPlayingMovies(widget.url, widget.category);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<NowPlayingProvider>(
      builder: (context, nowPlayingProvider, _ ) {
        // ১. লোডিং স্টেট চেক
        if (nowPlayingProvider.isLoading) {
          return const Center(
            child: CircularProgressIndicator(),
          );
        }
        // ২. এরর মেসেজ চেক
        else if (nowPlayingProvider.errorMessage.isNotEmpty) {
          return Center(
            child: Text(nowPlayingProvider.errorMessage),
          );
        }
        // ৩. ডাটা থাকলে গ্রিড ভিউ দেখাবে (এটি আলাদা থাকতে হবে)
        var currentList = [];
        if (widget.category == 'now_playing') {
          currentList = nowPlayingProvider.nowPlayingList;
        } else if (widget.category == 'popular') {
          currentList = nowPlayingProvider.popularList;
        }else if (widget.category == 'upcoming') {
          currentList = nowPlayingProvider.upcomingList;
        }else{
          currentList = nowPlayingProvider.topRatedList;
        }
          return GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate:
            SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 3,
              // প্রতি লাইনে ৩টি মুভি
              childAspectRatio: 0.7,
              // পোস্টারের শেপ ঠিক রাখার জন্য
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
            ),
            itemCount: currentList.length,
            // আপাতত ৬টি ইমেজ দিয়ে টেস্ট করুন
            itemBuilder: (context, index) {
              return GestureDetector(
                onTap: () {

                    // Navigator.pushNamed(
                    //   context,
                    //   DetailPage.name,
                    //   arguments: currentList[index].id.toString(),
                    // );
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => DetailPage(movieId:  currentList[index].id.toString())),
                  );

                },
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(16),
                  // child: Image.network(
                  //    Url.tmdbMovieImage + currentList[index].posterPath.toString(),
                  //   fit: BoxFit.cover,
                  //   width: 100,
                  //   height: 145.92,
                  // ),
                  child: AppNetworkImage(
                    imageUrl: Url.tmdbMovieImage + currentList[index].posterPath.toString(),
                    width: 100,
                    height: 145.92,
                  ),
                ),
              );
            },
          );
        }

      );
  }
}
