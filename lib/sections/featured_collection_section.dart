import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../theme/app_text_styles.dart';
import '../widgets/product_card.dart';

class FeaturedCollectionSection extends StatefulWidget {
  const FeaturedCollectionSection({super.key});

  @override
  State<FeaturedCollectionSection> createState() =>
      _FeaturedCollectionSectionState();
}

class _FeaturedCollectionSectionState extends State<FeaturedCollectionSection> {
  String _activeTab = 'EARRINGS';
  final List<String> _tabs = [
    'ALL',
    'RINGS',
    'NECKLACES',
    'EARRINGS',
    'BRACELETS',
    'WATCHES',
  ];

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
          // Section Title
          SizedBox(
            width: isMobile ? double.infinity : screenWidth * 0.6,
            child: Text(
              'DISCOVER TIMELESS JEWELRY PIECES PERFECT FOR EVERY DAY',
              style: AppTextStyles.headingSection.copyWith(
                fontSize: isMobile ? 32 : 42,
                height: 1.1,
              ),
              textAlign: TextAlign.center,
            ),
          ).animate().fade(duration: 600.ms).slideY(begin: 0.1),

          const SizedBox(height: 48),

          // Filter Tabs
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: _tabs.map((tab) => _buildTab(tab)).toList(),
            ),
          ).animate().fade(delay: 200.ms, duration: 600.ms),

          const SizedBox(height: 64),

          // Product Grid
          isMobile ? _buildMobileGrid() : _buildDesktopGrid(screenWidth),

          const SizedBox(height: 64),

          // More Collection Button
          Center(
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
              decoration: BoxDecoration(
                border: Border.all(color: Colors.black, width: 1.5),
                borderRadius: BorderRadius.circular(40),
              ),
              child: const Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    'More Collection',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                      letterSpacing: 1.0,
                    ),
                  ),
                  SizedBox(width: 12),
                  Icon(Icons.arrow_outward, size: 20),
                ],
              ),
            ),
          ).animate().fade(delay: 400.ms, duration: 600.ms),
        ],
      ),
    );
  }

  Widget _buildTab(String label) {
    final bool isActive = _activeTab == label;
    return GestureDetector(
      onTap: () => setState(() => _activeTab = label),
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 8),
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
        decoration: BoxDecoration(
          color: isActive ? Colors.black : Colors.white,
          border: Border.all(color: Colors.black.withOpacity(0.1)),
          borderRadius: BorderRadius.circular(40),
        ),
        child: Text(
          label,
          style: TextStyle(
            color: isActive ? Colors.white : Colors.black54,
            fontWeight: FontWeight.bold,
            fontSize: 13,
            letterSpacing: 1.0,
          ),
        ),
      ),
    );
  }

  Widget _buildDesktopGrid(double screenWidth) {
    return Column(
      children: [
        // Top Row: Featured Image + 2 Product Cards
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Featured Image (Large)
            Expanded(
              flex: 2,
              child: Container(
                height: 580,
                decoration: const BoxDecoration(
                  image: DecorationImage(
                    image: AssetImage('assets/images/feat_earring_1.png'),
                    fit: BoxFit.cover,
                  ),
                ),
              ),
            ),
            const SizedBox(width: 24),
            // Two Cards
            Expanded(
              flex: 3,
              child: SizedBox(
                height: 580,
                child: Row(
                  children: [
                    Expanded(
                      child: ProductCard(
                        name: "GOLD EARRING",
                        imagePath: "assets/images/prod_earring_1.png",
                        originalPrice: "\$600",
                        currentPrice: "\$560",
                        rating: 4.9,
                        reviews: 125,
                        height: 480,
                      ),
                    ),
                    const SizedBox(width: 24),
                    Expanded(
                      child: ProductCard(
                        name: "SAPPHIRE EARRING",
                        imagePath: "assets/images/prod_earring_2.png",
                        originalPrice: "\$700",
                        currentPrice: "\$650",
                        rating: 4.8,
                        reviews: 29,
                        height: 480,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 32),
        // Bottom Row: 4 Product Cards
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildGridItem(
              "DIAMOND EARRING",
              "assets/images/prod_earring_3.png",
              "\$700",
              "\$650",
              4.7,
              120,
            ),
            const SizedBox(width: 24),
            _buildGridItem(
              "GOLD EARRING",
              "assets/images/prod_earring_4.png",
              "\$600",
              "\$560",
              4.9,
              129,
            ),
            const SizedBox(width: 24),
            _buildGridItem(
              "GOLD EARRING",
              "assets/images/prod_earring_5.png",
              "\$800",
              "\$750",
              4.5,
              190,
            ),
            const SizedBox(width: 24),
            _buildGridItem(
              "GOLD EARRING",
              "assets/images/prod_earring_6.png",
              "\$550",
              "\$500",
              4.5,
              220,
            ),
          ],
        ),
      ],
    ).animate().fade(delay: 300.ms, duration: 800.ms);
  }

  Widget _buildGridItem(
    String name,
    String path,
    String oldP,
    String newP,
    double rate,
    int rev,
  ) {
    return Expanded(
      child: ProductCard(
        name: name,
        imagePath: path,
        originalPrice: oldP,
        currentPrice: newP,
        rating: rate,
        reviews: rev,
        height: 350,
      ),
    );
  }

  Widget _buildMobileGrid() {
    return Column(
      children: [
        // Large Image first
        Container(
          height: 400,
          margin: const EdgeInsets.only(bottom: 24),
          decoration: const BoxDecoration(
            image: DecorationImage(
              image: AssetImage('assets/images/feat_earring_1.png'),
              fit: BoxFit.cover,
            ),
          ),
        ),
        // Simple List of products
        _buildMobileItem(
          "GOLD EARRING",
          "assets/images/prod_earring_1.png",
          "\$600",
          "\$560",
          4.9,
          125,
        ),
        _buildMobileItem(
          "SAPPHIRE EARRING",
          "assets/images/prod_earring_2.png",
          "\$700",
          "\$650",
          4.8,
          29,
        ),
        _buildMobileItem(
          "DIAMOND EARRING",
          "assets/images/prod_earring_3.png",
          "\$700",
          "\$650",
          4.7,
          120,
        ),
        _buildMobileItem(
          "GOLD EARRING",
          "assets/images/prod_earring_4.png",
          "\$600",
          "\$560",
          4.9,
          129,
        ),
      ],
    );
  }

  Widget _buildMobileItem(
    String name,
    String path,
    String oldP,
    String newP,
    double rate,
    int rev,
  ) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 32),
      child: ProductCard(
        name: name,
        imagePath: path,
        originalPrice: oldP,
        currentPrice: newP,
        rating: rate,
        reviews: rev,
        height: 350,
      ),
    );
  }
}
