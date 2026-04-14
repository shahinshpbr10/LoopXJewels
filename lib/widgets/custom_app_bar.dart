import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import '../theme/app_text_styles.dart';

class CustomAppBar extends StatelessWidget {
  const CustomAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // Top Banner
        Container(
          height: 36,
          width: double.infinity,
          color: AppColors.footerBackground,
          alignment: Alignment.center,
          child: const Text(
            'Sparkle with Savings! Free Shipping on All Jewelry Orders Over \$300 - Shop Now and Shine with GemGleam.',
            style: TextStyle(color: Colors.white, fontSize: 12),
          ),
        ),
        // Main Nav
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 48, vertical: 24),
          color: AppColors.background,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              // Left Links
              Row(
                children: [
                  _navLink('Product'),
                  const SizedBox(width: 32),
                  _navLink('Blogs'),
                  const SizedBox(width: 32),
                  _navLink('Contact Us'),
                ],
              ),
              // Logo
              Text('GEMGLEAM.', style: AppTextStyles.logo),
              // Right Icons
              Row(
                children: [
                  IconButton(
                    icon: const Icon(Icons.search, color: AppColors.primaryText),
                    onPressed: () {},
                  ),
                  const SizedBox(width: 16),
                  IconButton(
                    icon: const Icon(Icons.shopping_bag_outlined, color: AppColors.primaryText),
                    onPressed: () {},
                  ),
                  const SizedBox(width: 16),
                  IconButton(
                    icon: const Icon(Icons.person_outline, color: AppColors.primaryText),
                    onPressed: () {},
                  ),
                ],
              ),
            ],
          ),
        ),
        const Divider(height: 1, color: Colors.black12),
      ],
    );
  }

  Widget _navLink(String text) {
    return InkWell(
      onTap: () {},
      child: Text(text, style: AppTextStyles.navLink),
    );
  }
}
