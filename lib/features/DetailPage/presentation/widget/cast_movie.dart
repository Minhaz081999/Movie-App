import 'package:flutter/material.dart';

import '../../../../shared/presentation/widget/app_circular_network_image.dart';
import '../../data/models/movie_cast_model.dart';


class CastMovie extends StatelessWidget {
  const CastMovie({
    super.key,  this.castModel
  });

  final MovieCastModel ?  castModel;

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
        padding: EdgeInsets.zero, // REMOVE extra padding from top
        shrinkWrap: true, // এটি আগের রিভিউ লিস্টের মতোই গুরুত্বপূর্ণ
        //physics: const NeverScrollableScrollPhysics(), // মেইন স্ক্রলিং বজায় রাখার জন্য
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 10,
          mainAxisSpacing: 10,

        ),
        itemCount: castModel?.stars.length,
        itemBuilder: (context, index){
          return Column(
            children: [
              // circular image
              AppCircularNetworkImage(
                imageUrl: castModel?.stars[index].primaryImage?.url,
                radius: 50,),
              const SizedBox(height: 12),
              // cast member name
              Text(
                '${castModel?.stars[index].displayName}',
                textAlign: TextAlign.center,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          );
        }
    );
  }
}