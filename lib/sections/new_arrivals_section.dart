import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../theme/app_text_styles.dart';

class NewArrivalsSection extends StatelessWidget {
  const NewArrivalsSection({super.key});

  @override
  Widget build(BuildContext context) {
    final double screenWidth = MediaQuery.of(context).size.width;
    final bool isMobile = screenWidth < 768;

    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: isMobile ? 24 : 48,
        vertical: isMobile ? 48 : 64,
      ),
      width: double.infinity,
      color: Colors.white,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header Row
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'NEW ARRIVALS',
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
          
          // Product Row
          isMobile 
            ? Column(
                children: [
                  const ArrivalCard(
                    title: 'WHITE GOLD RING',
                    imagePath: 'assets/images/new_arrivals_white_gold.png',
                  ),
                  const SizedBox(height: 24),
                  const ArrivalCard(
                    title: 'TRIO ROSE GOLD RING',
                    imagePath: 'assets/images/new_arrivals_rose_gold.png',
                  ),
                ],
              )
            : const Row(
                children: [
                  Expanded(
                    child: ArrivalCard(
                      title: 'WHITE GOLD RING',
                      imagePath: 'assets/images/new_arrivals_white_gold.png',
                    ),
                  ),
                  SizedBox(width: 32),
                  Expanded(
                    child: ArrivalCard(
                      title: 'TRIO ROSE GOLD RING',
                      imagePath: 'assets/images/new_arrivals_rose_gold.png',
                    ),
                  ),
                ],
              ).animate().fade(delay: 200.ms, duration: 800.ms).slideY(begin: 0.1),
        ],
      ),
    );
  }
}

class ArrivalCard extends StatelessWidget {
  final String title;
  final String imagePath;

  const ArrivalCard({
    super.key,
    required this.title,
    required this.imagePath,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 500,
      decoration: BoxDecoration(
        image: DecorationImage(
          image: AssetImage(imagePath),
          fit: BoxFit.cover,
        ),
      ),
      child: Stack(
        children: [
          // Overlay Gradient
          Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  Colors.transparent,
                  Colors.black.withOpacity(0.4),
                ],
                stops: const [0.7, 1.0],
              ),
            ),
          ),
          // Content
          Padding(
            padding: const EdgeInsets.all(32.0),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 24,
                    fontWeight: FontWeight.w800,
                    letterSpacing: 1.2,
                  ),
                ),
                // Shop Now Button
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                  decoration: BoxDecoration(
                    border: Border.all(color: Colors.white, width: 1.5),
                    borderRadius: BorderRadius.circular(40),
                  ),
                  child: const Row(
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
}
