import 'dart:async';

import 'package:flutter/material.dart';
import 'package:movie_app/app/asset_paths.dart';
import 'package:movie_app/shared/presentation/screen/main_nab_bar_screen.dart';

import '../widget/app_logo.dart';


class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  static const String name = '/splash-screen';

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    _navigateToNextScreen();
  }

  void _navigateToNextScreen() {
    // ৩ সেকেন্ড পর নেভিগেশন হবে
    Timer(const Duration(seconds: 20), () {
      // আপনার পরবর্তী পেজের নাম এখানে দিন (যেমন: WishlistPage বা HomePage)
      Navigator.pushReplacementNamed(context, MainBottomNavScreen.name );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(

      body: Center(
        child: Column(

          children: [
            // splash screen icon image
             Expanded(
               child: AppLogo(assetImage: AssetPaths.popcornPng, height: 189,width: 189,),
             ),
            // linear loading indicator
            LinearProgressIndicator(
              backgroundColor: Colors.grey, // ব্যাকগ্রাউন্ড কালার
              color: Colors.orange, // আপনার অ্যাপের থিমের সাথে মিলিয়ে লোডিং কালার
              minHeight: 4, // বারটি কতটা মোটা হবে
              borderRadius: BorderRadius.circular(10), // দুই পাশ রাউন্ড করার জন্য
            ),
          ],


        )
      ),

    );
  }
}


