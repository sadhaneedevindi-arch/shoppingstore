import 'package:flutter/material.dart';
import '../utils/app_theme.dart';
import '../models/product.dart';


class AssetImg extends StatelessWidget {
  final String path;
  final double? width, height;
  final BoxFit fit;
  final BorderRadius? radius;

  const AssetImg({
    super.key,
    required this.path,
    this.width,
    this.height,
    this.fit = BoxFit.contain,
    this.radius,
  });

  @override
  Widget build(BuildContext context) {
    Widget img = Image.asset(
      path,
      width: width,
      height: height,
      fit: fit,
      errorBuilder: (_, __, ___) => Container(
        width: width,
        height: 170,
        color: AppColors.lightBlue,
        child: const Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.image_outlined, color: AppColors.greyText, size: 32),
            SizedBox(height: 4),
            Text('Image not found',
            style: TextStyle(fontSize: 10, color: AppColors.greyText)),
          ],
        ),
      ),
    );
    if (radius != null) return ClipRRect(borderRadius: radius!, child: img);
    return img;
  }
}


class ProductCard extends StatefulWidget {
  final Product product;
  final VoidCallback onTap;
  final VoidCallback onAddToCart;

  const ProductCard({
    super.key,
    required this.product,
    required this.onTap,
    required this.onAddToCart,
  });

  @override
  State<ProductCard> createState() => _ProductCardState();
}

class _ProductCardState extends State<ProductCard> {
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: widget.onTap,
      child: Container(
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.06),
              blurRadius: 6,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            Stack(
              children: [
                Container(
                  color: const Color(0xFFF5F5F5),
                  child :AssetImg(
                    path: widget.product.imagePath,
                    width: double.infinity,
                    height: 150,
                    fit: BoxFit.contain,
                    radius: const BorderRadius.vertical(top: Radius.circular(12)),
                  ),
                ),
                Positioned(
                  top: 8, right: 8,
                  child: GestureDetector(
                    onTap: () => setState(() =>
                        widget.product.isWishlisted = !widget.product.isWishlisted),
                    child: Container(
                      width: 30, height: 30,
                      decoration: const BoxDecoration(
                        color: Colors.white, shape: BoxShape.circle),
                        child: Icon(
                          widget.product.isWishlisted
                              ? Icons.favorite
                              : Icons.favorite_border,
                        size: 16,
                        color: widget.product.isWishlisted
                            ? AppColors.red
                            : AppColors.greyText,
                      ),
                    ),
                  ),
                ),
              ],
            ),

            Padding(
              padding: const EdgeInsets.fromLTRB(10, 8, 10, 10),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(widget.product.brand,
                  style: const TextStyle(
                    fontSize: 10, color: AppColors.greyText)
                  ),
                  const SizedBox(height: 2),
                  Text(widget.product.name,
                  style: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: AppColors.darkText
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis
                  ),
                  const SizedBox(height: 3),
                  StarRating(rating: widget.product.rating, size: 11),
                  const SizedBox(height: 3),
                  Text('Rs. ${fmtPrice(widget.product.price)}',
                  style: const TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.bold,
                    color: AppColors.primary
                  )
                  ),
                  const SizedBox(height: 8),
                  SizedBox(
                    width: double.infinity,
                    height: 32,
                    child: ElevatedButton(
                      onPressed: widget.onAddToCart,
                      style: ElevatedButton.styleFrom(
                        padding: EdgeInsets.zero,
                        minimumSize: Size.zero,
                        textStyle: const TextStyle(
                          fontSize: 11, fontWeight: FontWeight.w600),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8)),
                      ),
                      child: const Text('Add to Cart'),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}


class StarRating extends StatelessWidget {
  final double rating;
  final double size;
  const StarRating({super.key, required this.rating, this.size = 14});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: List.generate(5, (i) {
        if (i < rating.floor()) {
          return Icon(Icons.star, size: size, color: AppColors.star);
        }

        if (i < rating) {
          return Icon(Icons.star_half, size: size, color: AppColors.star);
        }

        return Icon(Icons.star_border, size: size, color: AppColors.star);
      }),
    );
  }
}


class FashionChip extends StatelessWidget {
  final String label;
  final bool isSelected;
  final VoidCallback onTap;
  const FashionChip(
    {super.key,
    required this.label,
    required this.isSelected,
    required this.onTap}
  );

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 150),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 7),
        decoration: BoxDecoration(
          color: isSelected ? AppColors.primary : AppColors.white,
          border: Border.all(
            color: isSelected ? AppColors.primary : AppColors.border,
            width: isSelected ? 1.5 : 0.8,
          ),
          borderRadius: BorderRadius.circular(20),
        ),
        child: Text(label,
        style: TextStyle(
          fontSize: 12,
          color: isSelected ? AppColors.white : AppColors.darkText,
          fontWeight:
            isSelected ? FontWeight.w600 : FontWeight.normal,
        ),
        ),
      ),
    );
  }
}


class CartIcon extends StatelessWidget {
  final int count;
  final VoidCallback onTap;
  const CartIcon({super.key, required this.count, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          const Icon(Icons.shopping_cart_outlined,
          color: AppColors.darkText, size: 24
        ),
        if (count > 0)
          Positioned(
            right: -6, top: -4,
            child: Container(
              width: 17, height: 17,
              decoration: const BoxDecoration(
                color: AppColors.red, shape: BoxShape.circle),
                child: Center(
                  child: Text('$count',
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 10,
                    fontWeight: FontWeight.bold
                  ),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}


String fmtPrice(double price) => price
    .toStringAsFixed(0)
    .replaceAllMapped(
      RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'), (m) => '${m[1]},'
    );
