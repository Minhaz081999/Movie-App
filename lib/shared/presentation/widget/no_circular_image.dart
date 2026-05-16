import 'package:flutter/material.dart';
import 'package:movie_app/app/asset_paths.dart';


class NoCircularImage extends StatelessWidget {
  const NoCircularImage({super.key});

  @override
  Widget build(BuildContext context) {
    return Image.asset(
        AssetPaths.circularImagePng
    );
  }
}