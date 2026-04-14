import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import '../theme/app_text_styles.dart';

class FooterSection extends StatelessWidget {
  const FooterSection({super.key});

  @override
  Widget build(BuildContext context) {
    final double screenWidth = MediaQuery.of(context).size.width;
    final bool isMobile = screenWidth < 768;

    return Container(
      width: double.infinity,
      color: AppColors.footerBackground,
      padding: EdgeInsets.symmetric(
        horizontal: isMobile ? 24 : 48,
        vertical: 80,
      ),
      child: Column(
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Logo and Newsletter
              Expanded(
                flex: isMobile ? 1 : 2,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'GEMGLEAM.',
                      style: AppTextStyles.logo.copyWith(
                        color: Colors.white,
                        fontSize: 32,
                      ),
                    ),
                    const SizedBox(height: 24),
                    SizedBox(
                      width: isMobile ? double.infinity : screenWidth * 0.25,
                      child: Text(
                        'Discover Sustainable Luxury Jewelry, Crafted to Illuminate Your Unique Style with Timeless Elegance.',
                        style: AppTextStyles.body.copyWith(
                          color: Colors.white70,
                          height: 1.6,
                        ),
                      ),
                    ),
                    const SizedBox(height: 48),
                    // Email Subscription
                    Text(
                      'EMAIL',
                      style: AppTextStyles.navLink.copyWith(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        letterSpacing: 1.5,
                      ),
                    ),
                    const SizedBox(height: 12),
                    Container(
                      width: isMobile ? double.infinity : screenWidth * 0.25,
                      decoration: const BoxDecoration(
                        border: Border(
                          bottom: BorderSide(color: Colors.white38, width: 1.0),
                        ),
                      ),
                      child: Row(
                        children: [
                          const Expanded(
                            child: TextField(
                              style: TextStyle(color: Colors.white),
                              decoration: InputDecoration(
                                border: InputBorder.none,
                                hintText: 'Enter your email',
                                hintStyle: TextStyle(color: Colors.white38, fontSize: 13),
                              ),
                            ),
                          ),
                          IconButton(
                            onPressed: () {},
                            icon: const Icon(Icons.arrow_forward, color: Colors.white, size: 20),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 32),
                    // Social Icons
                    const Row(
                      children: [
                        Icon(Icons.facebook, color: Colors.white, size: 24),
                        SizedBox(width: 20),
                        Icon(Icons.camera_alt_outlined, color: Colors.white, size: 24),
                        SizedBox(width: 20),
                        Icon(Icons.alternate_email, color: Colors.white, size: 24),
                        SizedBox(width: 20),
                        Icon(Icons.link, color: Colors.white, size: 24),
                      ],
                    ),
                  ],
                ),
              ),
              
              if (!isMobile) ...[
                const SizedBox(width: 64),
                // Shop Column
                _buildFooterLinkColumn('SHOP', [
                  'Necklaces',
                  'Earrings',
                  'Bracelets',
                  'Rings',
                  'Kids\' Earrings',
                ]),
                const SizedBox(width: 48),
                // Help Column
                _buildFooterLinkColumn('HELP', [
                  'Contact',
                  'FAQ',
                  'Shipping & Return',
                  'Privacy Policy',
                  'About GemGleam',
                ]),
                const SizedBox(width: 48),
                // About Column
                _buildFooterLinkColumn('ABOUT', [
                  'Our Story',
                  'New Collections',
                  'Custom Orders',
                  'Casual Elegance',
                  'Bridal Sets',
                ]),
              ],
            ],
          ),
          
          if (isMobile) ...[
            const SizedBox(height: 64),
            Wrap(
              spacing: 32,
              runSpacing: 48,
              children: [
                _buildFooterLinkColumn('SHOP', ['Necklaces', 'Earrings', 'Bracelets', 'Rings']),
                _buildFooterLinkColumn('HELP', ['Contact', 'FAQ', 'Privacy Policy']),
                _buildFooterLinkColumn('ABOUT', ['Our Story', 'Collections']),
              ],
            ),
          ],
          
          const SizedBox(height: 80),
          const Divider(color: Colors.white10),
          const SizedBox(height: 32),
          
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                '© 2024 GemGleam',
                style: AppTextStyles.body.copyWith(color: Colors.white38, fontSize: 12),
              ),
              if (!isMobile)
                Row(
                  children: [
                    Text('TERMS OF SERVICE', style: AppTextStyles.body.copyWith(color: Colors.white38, fontSize: 10, letterSpacing: 1.0)),
                    const SizedBox(width: 32),
                    Text('PRIVACY POLICY', style: AppTextStyles.body.copyWith(color: Colors.white38, fontSize: 10, letterSpacing: 1.0)),
                  ],
                ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildFooterLinkColumn(String title, List<String> links) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: AppTextStyles.navLink.copyWith(
            color: Colors.white,
            fontWeight: FontWeight.bold,
            letterSpacing: 1.5,
          ),
        ),
        const SizedBox(height: 32),
        ...links.map((link) => Padding(
          padding: const EdgeInsets.only(bottom: 12),
          child: Text(
            link,
            style: AppTextStyles.body.copyWith(
              color: Colors.white60,
              fontSize: 13,
            ),
          ),
        )),
      ],
    );
  }
}
