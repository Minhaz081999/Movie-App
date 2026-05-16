import 'package:flutter/material.dart';

import '../../../../app/app_colors.dart';
import '../../../../app/urls/url.dart';
import 'home_grid_view.dart';
class TabBarAndView extends StatelessWidget {
  const TabBarAndView({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 4,
      child: Column(
        crossAxisAlignment: .start,
        children: [
          // 1) tab bar
          TabBar(
            isScrollable: true,
            // ট্যাবগুলো যাতে স্ক্রল করা যায়
            indicatorColor: AppColors.tabIndicatorColor,
            // ইন্ডিকেটর কালার (ডিজাইন অনুযায়ী ডার্ক গ্রে)
            indicatorWeight: 4,
            tabAlignment: TabAlignment.start,
            dividerColor: Colors.transparent,
            labelColor: Colors.white,
            unselectedLabelColor: AppColors.unSelectedLabelColor,
            tabs: [
              Tab(text: 'Now playing'),
              Tab(text: 'Upcoming'),
              Tab(text: 'Top rated'),
              Tab(text: 'Popular'),
            ],
          ),
          const SizedBox(height: 20),
          // 2) tab bar view
          SizedBox(
            height: 500,
            child: TabBarView(
              children: [
                HomeGridView(category: 'now_playing', url: Url.nowPlayingMovieUrl ),
                HomeGridView(category: 'popular', url: Url.popularMovieUrl ),
                HomeGridView(category: 'upcoming', url: Url.upcomingMovieUrl ),
                HomeGridView(category: 'top_rated', url: Url.topratedMovieUrl ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}