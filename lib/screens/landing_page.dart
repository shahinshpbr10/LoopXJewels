import 'package:flutter/material.dart';
import '../widgets/custom_app_bar.dart';
import '../sections/hero_section.dart';
import '../sections/categories_section.dart';
import '../sections/new_arrivals_section.dart';
import '../sections/featured_collection_section.dart';
import '../sections/secondary_collection_section.dart';
import '../sections/seasonal_banner_section.dart';
import '../sections/footer_section.dart';

class LandingPage extends StatelessWidget {
  const LandingPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            CustomAppBar(),
            HeroSection(),
            CategoriesSection(),
            NewArrivalsSection(),
            FeaturedCollectionSection(),
            SecondaryCollectionSection(),
            SeasonalBannerSection(),
            FooterSection(),
          ],
        ),
      ),
    );
  }
}
