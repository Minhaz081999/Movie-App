import 'package:flutter/material.dart';
import 'package:movie_app/features/HomePage/data/model/movie_response_model.dart';
import 'package:movie_app/shared/presentation/widget/app_network_image.dart';

import '../../../../app/app_colors.dart';
import '../../../DetailPage/presentation/screen/detail_page.dart';

class HomeCard extends StatelessWidget {
   HomeCard({super.key, required this.movieList});

   List<MovieModel> movieList = [];

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 210,
      child: ListView.separated(
        scrollDirection: .horizontal,
        separatorBuilder: (context, int index) {
          return SizedBox(width: 50);
        },

        itemCount: movieList.length,

        itemBuilder: (context, int index) {
          final movie = movieList[index];
          return Stack(
            clipBehavior: Clip.none,
            children: [
              // image
              GestureDetector(
                onTap: (){
                  Navigator.pushNamed(context, DetailPage.name, arguments: movie.id.toString() );
                },
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(16),
                  // child: Image.network(
                  //   movie.primaryImage!.url.toString(),
                  //   width: 150,
                  //   height: 210,
                  //   fit: BoxFit.cover,
                  // ),
                  child: AppNetworkImage(
                    imageUrl: movie.primaryImage!.url.toString(),
                    width: 150,
                    height: 210,
                  ),
                ),
              ),
              // Text
              Positioned(
                bottom: -20, // একদম নিচে বসানো
                left: -10, // পোস্টারের সামান্য বামে
                child: Stack(
                  children: [
                    // ── Layer 2: Border (বাইরের outline) ──
                    Text(
                      '${index + 1}',
                      style: TextStyle(
                        fontSize: 90,
                        fontWeight: FontWeight.bold,
                        foreground: Paint()
                          ..style = PaintingStyle.stroke
                          ..strokeWidth = 1
                          ..color = AppColors.accentColor, // border color
                      ),
                    ),
                    // ── Layer 1: Fill (ভেতরের color) ──
                    Text(
                      '${index + 1}',
                      style: TextStyle(
                        fontSize: 90,
                        fontWeight: FontWeight.bold,
                        color: AppColors.movieNumberColor, // ভেতরের fill color
                      ),
                    ),

                  ],
                ),

              ),
            ],
          );
        },
      ),
    );
  }
}
