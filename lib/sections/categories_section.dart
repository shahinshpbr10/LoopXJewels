import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../theme/app_text_styles.dart';
import '../widgets/hover_image_card.dart';

class CategoriesSection extends StatelessWidget {
  const CategoriesSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 48, vertical: 64),
      width: double.infinity,
      child: Column(
        children: [
          Text(
            'GLEAM WITH ELEGANCE BROWSE\nOUR CATEGORIES',
            style: AppTextStyles.headingSection,
            textAlign: TextAlign.center,
          ).animate().fade(duration: 600.ms).slideY(begin: 0.2),
          const SizedBox(height: 48),
          Row(
            children: [
              Expanded(
                flex: 4,
                child: const HoverCategoryCard(
                  title: 'RINGS',
                  imagePath: 'assets/images/cat_ring.png',
                  height: 600,
                ).animate().fade(delay: 200.ms).slideY(begin: 0.1),
              ),
              const SizedBox(width: 24),
              Expanded(
                flex: 6,
                child: Column(
                  children: [
                    const HoverCategoryCard(
                      title: 'BRACELETS',
                      imagePath: 'assets/images/cat_bracelet.png',
                      height: 288,
                      width: double.infinity,
                    ).animate().fade(delay: 300.ms).slideY(begin: 0.1),
                    const SizedBox(height: 24),
                    const HoverCategoryCard(
                      title: 'NECKLACES',
                      imagePath: 'assets/images/cat_necklace.png',
                      height: 288,
                      width: double.infinity,
                    ).animate().fade(delay: 400.ms).slideY(begin: 0.1),
                  ],
                ),
              ),
              const SizedBox(width: 24),
              Expanded(
                flex: 4,
                child: const HoverCategoryCard(
                  title: 'PIERCINGS',
                  imagePath: 'assets/images/hero_earrings.png',
                  height: 600,
                ).animate().fade(delay: 500.ms).slideY(begin: 0.1),
              ),
            ],
          )
        ],
      ),
    );
  }
}
