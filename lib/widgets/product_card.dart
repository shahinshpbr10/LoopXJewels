import 'package:flutter/material.dart';
import '../theme/app_text_styles.dart';

class ProductCard extends StatefulWidget {
  final String name;
  final String imagePath;
  final String originalPrice;
  final String currentPrice;
  final double rating;
  final int reviews;
  final double? height;

  const ProductCard({
    super.key,
    required this.name,
    required this.imagePath,
    required this.originalPrice,
    required this.currentPrice,
    required this.rating,
    required this.reviews,
    this.height,
  });

  @override
  State<ProductCard> createState() => _ProductCardState();
}

class _ProductCardState extends State<ProductCard> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      cursor: SystemMouseCursors.click,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Image Area with Hover Overlay
          SizedBox(
            height: widget.height ?? 350,
            child: Stack(
              children: [
                // Product Image
                Container(
                  width: double.infinity,
                  decoration: BoxDecoration(
                    image: DecorationImage(
                      image: AssetImage(widget.imagePath),
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
                
                // Wishlist Icon (Top Right)
                Positioned(
                  top: 16,
                  right: 16,
                  child: Container(
                    padding: const EdgeInsets.all(8),
                    decoration: const BoxDecoration(
                      color: Colors.white,
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(
                      Icons.favorite_border,
                      size: 20,
                      color: Colors.black54,
                    ),
                  ),
                ),

                // Hover Overlay
                if (_isHovered)
                  Container(
                    color: Colors.black.withOpacity(0.1),
                    child: Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              _buildHoverButton("BUY NOW", Colors.black, Colors.white),
                              const SizedBox(width: 8),
                              _buildHoverButton("ADD TO CART", Colors.white.withOpacity(0.2), Colors.white, isOutline: true),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                
                // Navigation Arrows (On Hover)
                if (_isHovered) ...[
                  Positioned(
                    left: 8,
                    top: 0,
                    bottom: 0,
                    child: _buildArrow(Icons.chevron_left),
                  ),
                  Positioned(
                    right: 8,
                    top: 0,
                    bottom: 0,
                    child: _buildArrow(Icons.chevron_right),
                  ),
                ],
              ],
            ),
          ),
          
          const SizedBox(height: 12),
          
          // Product Info
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                widget.name.toUpperCase(),
                style: AppTextStyles.productName,
              ),
              Row(
                children: [
                  Text(
                    widget.originalPrice,
                    style: AppTextStyles.priceLight,
                  ),
                  const SizedBox(width: 8),
                  Text(
                    widget.currentPrice,
                    style: AppTextStyles.priceBold,
                  ),
                ],
              ),
            ],
          ),
          
          const SizedBox(height: 4),
          
          // Rating
          Row(
            children: [
              const Icon(Icons.star, color: Colors.amber, size: 14),
              const SizedBox(width: 4),
              Text(
                "${widget.rating} (${widget.reviews} reviews)",
                style: AppTextStyles.ratingText,
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildHoverButton(String text, Color bgColor, Color textColor, {bool isOutline = false}) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(40),
        border: isOutline ? Border.all(color: Colors.white, width: 1) : null,
      ),
      child: Text(
        text,
        style: TextStyle(
          color: textColor,
          fontSize: 10,
          fontWeight: FontWeight.bold,
          letterSpacing: 1.0,
        ),
      ),
    );
  }

  Widget _buildArrow(IconData icon) {
    return Container(
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.8),
        shape: BoxShape.circle,
      ),
      child: Icon(icon, size: 16, color: Colors.black54),
    );
  }
}
