import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../theme/app_text_styles.dart';

class SeasonalBannerSection extends StatelessWidget {
  const SeasonalBannerSection({super.key});

  @override
  Widget build(BuildContext context) {
    final double screenWidth = MediaQuery.of(context).size.width;
    final bool isMobile = screenWidth < 768;

    return Container(
      width: double.infinity,
      height: isMobile ? 500 : 700,
      decoration: const BoxDecoration(
        image: DecorationImage(
          image: AssetImage('assets/images/feat_earring_1.png'), // Placeholder
          fit: BoxFit.cover,
        ),
      ),
      child: Stack(
        children: [
          // Darker Overlay for readability
          Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  Colors.black.withOpacity(0.3),
                  Colors.black.withOpacity(0.5),
                  Colors.black.withOpacity(0.3),
                ],
              ),
            ),
          ),
          
          // Content
          Center(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: isMobile ? 24 : 48),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    'SEASONAL SPARKLE\nILLUMINATE YOUR STYLE',
                    textAlign: TextAlign.center,
                    style: AppTextStyles.headingHero.copyWith(
                      color: Colors.white,
                      fontSize: isMobile ? 42 : screenWidth * 0.055,
                      height: 1.0,
                    ),
                  ).animate().fade(duration: 800.ms).scale(begin: const Offset(0.9, 0.9)),
                  
                  const SizedBox(height: 24),
                  
                  SizedBox(
                    width: isMobile ? double.infinity : screenWidth * 0.45,
                    child: Text(
                      'Up to 30% Off Select Jewelry Pieces – Embrace the Season with Timeless Elegance. Shop Now and Add a Touch of Glamour to Your Collection.',
                      textAlign: TextAlign.center,
                      style: AppTextStyles.body.copyWith(
                        color: Colors.white,
                        fontSize: isMobile ? 14 : 18,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ).animate().fade(delay: 300.ms, duration: 800.ms),
                  
                  const SizedBox(height: 48),
                  
                  // Explore Now Button
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 48, vertical: 20),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(40),
                    ),
                    child: const Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          'EXPLORE NOW',
                          style: TextStyle(
                            color: Colors.black,
                            fontWeight: FontWeight.w900,
                            letterSpacing: 1.5,
                            fontSize: 14,
                          ),
                        ),
                        SizedBox(width: 12),
                        Icon(Icons.arrow_outward, color: Colors.black, size: 18),
                      ],
                    ),
                  ).animate().fade(delay: 600.ms).slideY(begin: 0.2),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
