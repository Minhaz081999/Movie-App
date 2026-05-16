import 'package:flutter/material.dart';

import '../../../../app/asset_paths.dart';


class AppLogo extends StatelessWidget {
  const AppLogo({
    super.key,
    this.assetImage,
     this.width = 50,
     this.height = 50,
  });

  final String? assetImage;
  final double width;
  final double height;


  @override
  Widget build(BuildContext context) {
    return Image.asset(assetImage ?? AssetPaths.noImagePng, // আপনার ইমেজের পাথ নিশ্চিত করুন
      width: width,
      height: height,
    );
  }
}