import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../provider/movie_detail_provider.dart';


class AboutMovie extends StatelessWidget {
  const AboutMovie({
    super.key,
    this.description
  });

  final String ? description ;

  @override
  Widget build(BuildContext context) {
    return Consumer<MovieDetailProvider>(
      builder: (context, detailProvider, child) {
        if(detailProvider.isLoading || detailProvider.movieDetail == null){
          return const Center(child: CircularProgressIndicator());
        }
        return Text(
          description ?? 'There is no description',
          style: const TextStyle(
            color: Colors.white,
            fontSize: 14,
            height: 1.5, // লাইন হাইট ফিগমার মতো করার জন্য
          ),
        );
      }
    );
  }
}