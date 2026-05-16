import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart'
    '';

import '../../../app/asset_paths.dart';
import 'no_image.dart';
class AppNetworkImage extends StatelessWidget {
  const AppNetworkImage({
    super.key,
    this.width= 50,
    this.height = 50,
    this.imageUrl,
     this.topLeft = 20,
    this.topRight = 20,
    this.bottomLeft = 20,
    this.bottomRight = 20,
  });

  final double  width;
  final double  height;
  final String ? imageUrl;
  final double topLeft;
  final double topRight;
  final double bottomLeft;
  final double bottomRight;

  // final String ? imageUrl;
  @override
  Widget build(BuildContext context) {
    return ClipRRect(
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(topLeft),
          topRight: Radius.circular(topRight),
          bottomLeft: Radius.circular(bottomLeft) ,
          bottomRight: Radius.circular(bottomRight)
        ),
      child:
      CachedNetworkImage(
          imageUrl: imageUrl ?? "No Image" ,
          fit: BoxFit.cover,
          width: width,
          height: height,
          errorWidget: (context,url, error)=> NoImage(),
          progressIndicatorBuilder: (context,url, downloadProgress)=> NoImage()
      )
          ,
    );
  }
}