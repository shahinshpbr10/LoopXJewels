import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'app_colors.dart';

class AppTextStyles {
  // Use Oswald or Impact-like for big bold headings
  static TextStyle headingHero = GoogleFonts.oswald(
    fontSize: 90,
    fontWeight: FontWeight.w800,
    height: 0.85,
    color: AppColors.primaryText,
    letterSpacing: -2.0,
  );

  static TextStyle headingSection = GoogleFonts.oswald(
    fontSize: 48,
    fontWeight: FontWeight.w600,
    color: AppColors.primaryText,
    letterSpacing: -0.5,
  );

  static TextStyle body = GoogleFonts.inter(
    fontSize: 14,
    fontWeight: FontWeight.w400,
    color: AppColors.secondaryText,
    height: 1.6,
  );

  static TextStyle navLink = GoogleFonts.inter(
    fontSize: 14,
    fontWeight: FontWeight.w500,
    color: AppColors.primaryText,
  );
  
  static TextStyle logo = GoogleFonts.oswald(
    fontSize: 24,
    fontWeight: FontWeight.bold,
    letterSpacing: 1.0,
    color: AppColors.primaryText,
  );

  // Product Card Styles
  static TextStyle productName = GoogleFonts.oswald(
    fontSize: 18,
    fontWeight: FontWeight.w600,
    color: AppColors.primaryText,
    letterSpacing: 0.5,
  );

  static TextStyle priceBold = GoogleFonts.oswald(
    fontSize: 18,
    fontWeight: FontWeight.w700,
    color: AppColors.primaryText,
  );

  static TextStyle priceLight = GoogleFonts.inter(
    fontSize: 14,
    fontWeight: FontWeight.w400,
    color: AppColors.secondaryText,
    decoration: TextDecoration.lineThrough,
  );

  static TextStyle ratingText = GoogleFonts.inter(
    fontSize: 12,
    fontWeight: FontWeight.w500,
    color: AppColors.secondaryText,
  );
}
