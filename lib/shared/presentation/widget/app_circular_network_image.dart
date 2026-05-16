
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

import '../../../app/asset_paths.dart';
import 'no_circular_image.dart';


class AppCircularNetworkImage extends StatelessWidget {
  const AppCircularNetworkImage({
    super.key, this.radius = 50, this.imageUrl
  });
  final double radius;
  final String ? imageUrl ;

  @override
  Widget build(BuildContext context) {
    return CircleAvatar(
      radius: radius,
      child: ClipOval(
        child:
            CachedNetworkImage(
          imageUrl: imageUrl ?? 'No image',
          fit: BoxFit.cover,
          width: radius * 2,
          height: radius * 2,
          errorWidget: (context, url, error) => NoCircularImage(),
          progressIndicatorBuilder: (context, url, downloadProgress) =>
              NoCircularImage(),
        )
             // ← null হলে সরাসরি এটা দেখাও
      ),
    );
  }
}