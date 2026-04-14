import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../theme/app_text_styles.dart';

class HeroSlide {
  final String imagePath;
  final String tag;
  final String title;

  HeroSlide({required this.imagePath, required this.tag, required this.title});
}

class HeroSection extends StatefulWidget {
  const HeroSection({super.key});

  @override
  State<HeroSection> createState() => _HeroSectionState();
}

class _HeroSectionState extends State<HeroSection> {
  late final PageController _pageController;
  late final ScrollController _marqueeController;
  int _currentPage = 0;

  final List<HeroSlide> _slides = [
    HeroSlide(
      imagePath: 'assets/images/hero_necklace.png',
      tag: '#JewelryOfTheDay',
      title: 'UNVEIL THE GLAMOUR\nWITH GEMGLEAM',
    ),
    HeroSlide(
      imagePath: 'assets/images/hero_rings.png',
      tag: '#BridalSpecial',
      title: 'ETERNAL PROMISE\nIN EVERY DETAIL',
    ),
    HeroSlide(
      imagePath: 'assets/images/hero_earrings.png',
      tag: '#SignatureStyle',
      title: 'RADIANT ELEGANCE\nFOR EVERY MOMENT',
    ),
  ];

  @override
  void initState() {
    super.initState();
    _pageController = PageController(viewportFraction: 0.5, initialPage: 0);
    _marqueeController = ScrollController();

    // Start marquee animation after build
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _startMarqueeScroll();
    });
  }

  void _startMarqueeScroll() {
    if (!_marqueeController.hasClients) return;

    final double maxScroll = _marqueeController.position.maxScrollExtent;
    final double currentScroll = _marqueeController.offset;
    final double remainingDistance = maxScroll - currentScroll;

    // Adjust speed here: duration proportional to remaining distance
    final int durationMs = (remainingDistance * 20).toInt();

    if (durationMs > 0) {
      _marqueeController
          .animateTo(
            maxScroll,
            duration: Duration(milliseconds: durationMs),
            curve: Curves.linear,
          )
          .then((_) {
            if (_marqueeController.hasClients) {
              _marqueeController.jumpTo(0);
              _startMarqueeScroll();
            }
          });
    }
  }

  @override
  void dispose() {
    _pageController.dispose();
    _marqueeController.dispose();
    super.dispose();
  }

  void _manualNavigate(int offset) {
    int target = _currentPage + offset;
    if (target < 0) target = _slides.length - 1;
    if (target >= _slides.length) target = 0;

    _currentPage = target;
    _pageController.animateToPage(
      _currentPage,
      duration: const Duration(milliseconds: 800),
      curve: Curves.easeInOutCubic,
    );
  }

  @override
  Widget build(BuildContext context) {
    final double screenWidth = MediaQuery.of(context).size.width;
    final bool isMobile = screenWidth < 768;

    return Container(
      width: double.infinity,
      color: Colors.white,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Typography Section
          Padding(
            padding: EdgeInsets.only(
              left: isMobile ? 24 : 48,
              right: isMobile ? 24 : 48,
              top: isMobile ? 24 : 32,
              bottom: isMobile ? 16 : 24,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'UNVEIL TIMELESS ELEGANCE'.toUpperCase(),
                  style: AppTextStyles.headingHero.copyWith(
                    fontSize: isMobile ? 42 : screenWidth * 0.078,
                  ),
                ).animate().fade(duration: 800.ms).slideY(begin: 0.2, end: 0),
                const SizedBox(height: 4),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    if (!isMobile)
                      Expanded(
                        flex: 1,
                        child: Padding(
                          padding: const EdgeInsets.only(bottom: 16, right: 48),
                          child: Text(
                            'Express Your Unique Style with Our Jewelry\nCollection, Where Each Piece is Crafted to Highlight\nYour Individuality and Make a Statement of Elegance.',
                            style: AppTextStyles.body.copyWith(
                              color: Colors.black87,
                              fontWeight: FontWeight.w600,
                              fontSize: 16,
                              height: 1.3,
                            ),
                          ).animate().fade(delay: 400.ms, duration: 800.ms),
                        ),
                      ),
                    Expanded(
                      flex: isMobile ? 1 : 2,
                      child:
                          Text(
                                'WITH OUR JEWELRY'.toUpperCase(),
                                style: AppTextStyles.headingHero.copyWith(
                                  fontSize: isMobile ? 42 : screenWidth * 0.078,
                                ),
                                textAlign: TextAlign.right,
                              )
                              .animate()
                              .fade(delay: 200.ms, duration: 800.ms)
                              .slideY(begin: 0.2, end: 0),
                    ),
                  ],
                ),
                if (isMobile)
                  Padding(
                    padding: const EdgeInsets.only(top: 8),
                    child: Text(
                      'Express Your Unique Style with Our Jewelry Collection, Crafted to Highlight Your Individuality.',
                      style: AppTextStyles.body.copyWith(
                        color: Colors.black87,
                        fontWeight: FontWeight.bold,
                        fontSize: 14,
                      ),
                    ).animate().fade(delay: 400.ms),
                  ),
              ],
            ),
          ),

          // Updated Hero Section - Dual Card No Auto-scroll
          SizedBox(
            height: isMobile ? 350 : 350,
            child: Stack(
              alignment: Alignment.center,
              children: [
                PageView.builder(
                  controller: _pageController,
                  padEnds: false,
                  onPageChanged: (index) {
                    setState(() {
                      _currentPage = index;
                    });
                  },
                  itemCount: _slides.length,
                  itemBuilder: (context, index) {
                    final slide = _slides[index];
                    return Container(
                      margin: const EdgeInsets.symmetric(horizontal: 10),
                      decoration: BoxDecoration(
                        image: DecorationImage(
                          image: AssetImage(slide.imagePath),
                          fit: BoxFit.cover,
                        ),
                      ),
                      child: Container(
                        padding: EdgeInsets.all(isMobile ? 24 : 48),
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            begin: Alignment.topCenter,
                            end: Alignment.bottomCenter,
                            colors: [
                              Colors.transparent,
                              Colors.black.withOpacity(0.55),
                            ],
                            stops: const [0.55, 1.0],
                          ),
                        ),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Expanded(
                              child: Column(
                                mainAxisSize: MainAxisSize.min,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    slide.tag.toUpperCase(),
                                    style: TextStyle(
                                      color: Colors.white,
                                      fontSize: isMobile ? 12 : 14,
                                      letterSpacing: 1.5,
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                  const SizedBox(height: 8),
                                  Text(
                                    slide.title.toUpperCase(),
                                    style: AppTextStyles.headingSection
                                        .copyWith(
                                          color: Colors.white,
                                          fontSize: isMobile ? 24 : 36,
                                          height: 1.0,
                                          fontWeight: FontWeight.w800,
                                        ),
                                  ),
                                ],
                              ),
                            ),
                            Container(
                              padding: EdgeInsets.symmetric(
                                horizontal: isMobile ? 20 : 28,
                                vertical: isMobile ? 10 : 14,
                              ),
                              decoration: BoxDecoration(
                                border: Border.all(
                                  color: Colors.white,
                                  width: 1.5,
                                ),
                                borderRadius: BorderRadius.circular(40),
                              ),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Text(
                                    'SHOP NOW',
                                    style: TextStyle(
                                      color: Colors.white,
                                      fontSize: isMobile ? 12 : 14,
                                      fontWeight: FontWeight.w800,
                                      letterSpacing: 1.0,
                                    ),
                                  ),
                                  const SizedBox(width: 8),
                                  Icon(
                                    Icons.arrow_outward,
                                    color: Colors.white,
                                    size: isMobile ? 14 : 16,
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),

                Positioned(
                  left: 20,
                  child: _buildNavButton(
                    icon: Icons.arrow_back,
                    onTap: () => _manualNavigate(-1),
                  ),
                ),
                Positioned(
                  right: 20,
                  child: _buildNavButton(
                    icon: Icons.arrow_forward,
                    onTap: () => _manualNavigate(1),
                  ),
                ),
              ],
            ),
          ).animate().fade(delay: 400.ms, duration: 800.ms),

          const SizedBox(height: 32),

          // Marquee Bar - Automated Scrolling
          Container(
            height: 54,
            width: double.infinity,
            color: Colors.black,
            alignment: Alignment.center,
            child: SingleChildScrollView(
              controller: _marqueeController,
              scrollDirection: Axis.horizontal,
              physics: const NeverScrollableScrollPhysics(),
              child: Row(
                children: List.generate(
                  4, // Increased multiplier for seamless infinite loop
                  (index) => const Padding(
                    padding: EdgeInsets.symmetric(horizontal: 24),
                    child: Text(
                      '+    CUFFLINKS    +    BROOCHES AND PINS    +    EARRINGS    +    RINGS    +    NECKLACES    +    BRACELETS    +    WATCHES    +    ANKLETS',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 18,
                        fontWeight: FontWeight.w900,
                        letterSpacing: 2.5,
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ).animate().fade(delay: 600.ms),
        ],
      ),
    );
  }

  Widget _buildNavButton({
    required IconData icon,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: MouseRegion(
        cursor: SystemMouseCursors.click,
        child: Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.95),
            shape: BoxShape.circle,
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.15),
                blurRadius: 10,
                offset: const Offset(0, 5),
              ),
            ],
          ),
          child: Icon(icon, color: Colors.black, size: 22),
        ),
      ),
    );
  }
}
