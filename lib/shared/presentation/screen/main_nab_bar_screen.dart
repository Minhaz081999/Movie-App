import 'package:flutter/material.dart';
import 'package:movie_app/features/WishListPage/presentation/screen/wish_list_page.dart';
import 'package:provider/provider.dart';

import '../../../features/HomePage/presentation/screen/home_page.dart';
import '../../../features/SearchPage/presentation/screen/search_page.dart';
import '../../../features/WishListPage/presentation/provider/wish_list_provider.dart';
import '../providers/main_nav_bar_provider.dart';

class MainBottomNavScreen extends StatefulWidget {
  const MainBottomNavScreen({super.key});

  static const String name = '/main-bottom-nav';

  @override
  State<MainBottomNavScreen> createState() => _MainBottomNavScreenState();
}

class _MainBottomNavScreenState extends State<MainBottomNavScreen> {




  // আপনার ডিজাইন অনুযায়ী ৩টি স্ক্রিন
  final List<Widget> _screens = const [
    // Center(child: Text('Home Screen', style: TextStyle(color: Colors.white))),
    HomePage(),
    SearchPage(),
    WishlistPage()
  ];

  @override
  Widget build(BuildContext context) {
    return Consumer<MainNavBarProvider>(
      builder: (context, mainNavBarProvider, _) {
        return Scaffold(
          // *** main part eta ar ekta ***
          body: _screens[mainNavBarProvider.selectedIndex],

          bottomNavigationBar: Container(
            // নেভিগেশন বারের উপরের বর্ডার (ডিজাইন অনুযায়ী)
            decoration: const BoxDecoration(
              border: Border(
                top: BorderSide(color: Color(0xFF0296E5), width: 1),
              ),
            ),
            child: BottomNavigationBar(
              // *** main part ei ta ***
              currentIndex: mainNavBarProvider.selectedIndex,
              onTap: (currentIndex) {
                mainNavBarProvider.setIndex(currentIndex);
              },
               // আনসিলেক্টেড গ্রে কালার
              showUnselectedLabels: true,
              type: BottomNavigationBarType.fixed,
              items: const [
                BottomNavigationBarItem(
                  icon: Icon(Icons.home_outlined),
                  activeIcon: Icon(Icons.home_outlined),
                  label: 'Home',
                ),
                BottomNavigationBarItem(
                  icon: Icon(Icons.search),
                  label: 'Search',
                ),
                BottomNavigationBarItem(
                  icon: Icon(Icons.bookmark_outline),
                  activeIcon: Icon(Icons.bookmark),
                  label: 'Watch list',
                ),
              ],
            ),
          ),
        );
      }
    );
  }
}