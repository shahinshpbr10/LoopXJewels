import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../theme/app_text_styles.dart';

class SecondaryCollectionSection extends StatelessWidget {
  const SecondaryCollectionSection({super.key});

  @override
  Widget build(BuildContext context) {
    final double screenWidth = MediaQuery.of(context).size.width;
    final bool isMobile = screenWidth < 768;

    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: isMobile ? 24 : 48,
        vertical: 80,
      ),
      width: double.infinity,
      color: Colors.white,
      child: Column(
        children: [
          // Header Row
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'FEATURED COLLECTION',
                style: AppTextStyles.headingSection.copyWith(
                  fontSize: isMobile ? 32 : 48,
                  fontWeight: FontWeight.w800,
                  letterSpacing: 1.2,
                ),
              ).animate().fade(duration: 600.ms).slideX(begin: -0.1),
              
              // See All Button
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.black, width: 1.5),
                  borderRadius: BorderRadius.circular(40),
                ),
                child: const Row(
                  children: [
                    Text(
                      'See All',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 14,
                      ),
                    ),
                    SizedBox(width: 8),
                    Icon(Icons.arrow_outward, size: 16),
                  ],
                ),
              ).animate().fade(duration: 600.ms).slideX(begin: 0.1),
            ],
          ),
          
          const SizedBox(height: 48),
          
          // Horizontal Collection
          SizedBox(
            height: isMobile ? 450 : 550,
            child: Stack(
              alignment: Alignment.center,
              children: [
                ListView(
                  scrollDirection: Axis.horizontal,
                  children: [
                    _buildCollectionCard(
                      'GOLD RING',
                      '0.64 CT Multicolor Sapphire Yellow Gold Ring',
                      'assets/images/new_arrivals_white_gold.png', // Temporary reuse
                      screenWidth,
                      isMobile,
                    ),
                    _buildCollectionCard(
                      'DIAMOND RING',
                      'Seed 0.07 CT Pink Sapphire and Baguette Cut Diamond Ring',
                      'assets/images/new_arrivals_rose_gold.png', // Temporary reuse
                      screenWidth,
                      isMobile,
                    ),
                    _buildCollectionCard(
                      'GOLD NECKLACE',
                      '1.26 CT Marquise Cut Sapphire and Diamond White Gold Necklace',
                      'assets/images/cat_necklace.png', // Temporary reuse
                      screenWidth,
                      isMobile,
                    ),
                  ],
                ),
                
                // Navigation Arrows
                if (!isMobile) ...[
                  Positioned(
                    left: 0,
                    child: _buildNavArrow(Icons.chevron_left),
                  ),
                  Positioned(
                    right: 0,
                    child: _buildNavArrow(Icons.chevron_right),
                  ),
                ],
              ],
            ).animate().fade(delay: 200.ms, duration: 800.ms).slideY(begin: 0.1),
          ),
        ],
      ),
    );
  }

  Widget _buildCollectionCard(String title, String subtitle, String imagePath, double screenWidth, bool isMobile) {
    return Container(
      width: isMobile ? screenWidth * 0.8 : 450,
      margin: const EdgeInsets.only(right: 24),
      decoration: BoxDecoration(
        image: DecorationImage(
          image: AssetImage(imagePath),
          fit: BoxFit.cover,
        ),
      ),
      child: Stack(
        children: [
          // Overlay
          Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  Colors.transparent,
                  Colors.black.withOpacity(0.5),
                ],
                stops: const [0.6, 1.0],
              ),
            ),
          ),
          // Content
          Padding(
            padding: const EdgeInsets.all(32.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.end,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 32,
                    fontWeight: FontWeight.w900,
                    letterSpacing: 1.5,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  subtitle,
                  style: TextStyle(
                    color: Colors.white.withOpacity(0.9),
                    fontSize: 14,
                    height: 1.4,
                  ),
                ),
                const SizedBox(height: 24),
                // Shop Now Button
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                  decoration: BoxDecoration(
                    border: Border.all(color: Colors.white, width: 1.5),
                    borderRadius: BorderRadius.circular(40),
                  ),
                  child: const Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        'Shop Now',
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          fontSize: 14,
                        ),
                      ),
                      SizedBox(width: 8),
                      Icon(Icons.arrow_outward, color: Colors.white, size: 16),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildNavArrow(IconData icon) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.9),
        shape: BoxShape.circle,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 10,
          ),
        ],
      ),
      child: Icon(icon, color: Colors.black, size: 24),
    );
  }
}
