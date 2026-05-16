import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:movie_app/app/app_colors.dart';

class AppTheme {
  // ২. এখন থিম ডাটা তৈরি করুন
  static ThemeData get darkTheme {
    return ThemeData(
      brightness: Brightness.dark,
      primaryColor: AppColors.primaryColor,
      scaffoldBackgroundColor: AppColors.primaryColor,

      appBarTheme: AppBarTheme(
        backgroundColor: AppColors.primaryColor,
        elevation: 0,
      ),

      // সার্চ ফিল্ড বা টেক্সট ফিল্ডের ডিজাইন
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: AppColors.searchFieldColor,
        hintStyle: const TextStyle(color: AppColors.secondaryColor),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide.none,
        ),
      ),

      // বটম নেভিগেশন বারের ডিজাইন
      bottomNavigationBarTheme: const BottomNavigationBarThemeData(
        backgroundColor: AppColors.primaryColor,
        selectedItemColor: AppColors.accentColor,
        unselectedItemColor: AppColors.secondaryColor,
      ),
    );
  }
}