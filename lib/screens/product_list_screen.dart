import 'package:flutter/material.dart';
import '../utils/app_theme.dart';
import '../models/product.dart';
import '../models/cart_provider.dart';
import '../widgets/widget.dart';
import 'product_detail_screen.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/firebase_product.dart';

class ProductListingScreen extends StatefulWidget {
  final CartProvider cart;
  final String initialFilter;
  final String title;
  final List<String> filters;
  final List<String> excludeCategories;

  const ProductListingScreen({
    super.key,
    required this.cart,
    this.initialFilter = 'All',
    this.title = 'Women',
    this.filters = const ['All', 'Blouses', 'Dresses', 'Jeans', 'Skirts'],
    this.excludeCategories = const ['Men'],
  });

  @override
  State<ProductListingScreen> createState() => _ProductListingScreenState();
}


class _ProductListingScreenState extends State<ProductListingScreen> {
  late String _filter;
  
  @override
  void initState() {
    super.initState();
    _filter = widget.initialFilter;
  }

  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Column(
          children: [
            _header(), 
            _filterBar(), 
            Expanded(child: _grid())],
        ),
      ),
    );
  }

  Widget _header() => Container(
    color: AppColors.white,
    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
    child: Row(
      children: [
        if (Navigator.canPop(context))
        GestureDetector(
          onTap: () => Navigator.pop(context),
          child: const Padding(
            padding: EdgeInsets.only(right: 10),
            child: Icon(Icons.arrow_back_ios,
            size: 18, color: AppColors.darkText),
          ),
        ),
        Expanded(
          child: Text(widget.title,
          style: const TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: AppColors.primary
          ),
          ),
        ),
        const Icon(Icons.search, size: 22, color: AppColors.darkText),
      ],
    ),
  );

  Widget _filterBar() => Container(
    color: AppColors.white,
    padding: const EdgeInsets.fromLTRB(16, 0, 16, 10),
    child: SizedBox(
      height: 36,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: widget.filters.length,
        separatorBuilder: (_, __) => const SizedBox(width: 8),
        itemBuilder: (ctx, i) => FashionChip(
          label: widget.filters[i],
          isSelected: _filter == widget.filters[i],
          onTap: () => setState(() => _filter = widget.filters[i]),
        ),
      ),
    ),
  );

  Widget _grid() {
    return StreamBuilder<QuerySnapshot>(
      stream: FirebaseFirestore.instance.collection('products').snapshots(),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(
              child: CircularProgressIndicator(color: AppColors.primary));
        }

        if (snapshot.hasError) {
          return Center(
            child: Text('Error: ${snapshot.error}',
                style: const TextStyle(color: AppColors.greyText)),
          );
        }

        if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
          return const Center(
            child: Text('No products found',
                style: TextStyle(color: AppColors.greyText)),
          );
        }

        final List<FirebaseProduct> allProducts = [];
        for (final doc in snapshot.data!.docs) {
          try {
            allProducts.add(FirebaseProduct.fromMap(
              doc.id,
              doc.data() as Map<String, dynamic>,
            ));
          } catch (e) {
            debugPrint('Skipping doc ${doc.id}: $e');
          }
        }

        final products = allProducts.where((p) {
          if (widget.title == 'New In') {
            return _filter == 'All' || p.subCategory == _filter;
          }
          final catMatch = p.category.trim().toLowerCase() ==
              widget.title.trim().toLowerCase();
          if (!catMatch) return false;
          if (_filter == 'All') return true;
          return p.subCategory.trim().toLowerCase() ==
              _filter.trim().toLowerCase();
        }).toList();

  
        if (products.isEmpty) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(Icons.search_off,
                size: 56, color: AppColors.greyText),
                const SizedBox(height: 12),
                Text('No ${widget.title} products found',
                    style: const TextStyle(
                      color: AppColors.greyText, fontSize: 14)),
              ],
            ),
          );
        }

        return GridView.builder(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 80),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            childAspectRatio: 0.57,
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
          ),
          itemCount: products.length,
          itemBuilder: (ctx, i) => _productCard(products[i]),
        );
      },
    );
  }

  Widget _productCard(FirebaseProduct p) {
    return GestureDetector(
      onTap: () => Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => ProductDetailScreen(
            product: Product(
              id: p.id,
              name: p.name,
              brand: p.brand,
              price: p.price,
              rating: p.rating,
              reviewCount: p.reviewCount,
              imagePath: p.image,
              category: p.category,
              subCategory: p.subCategory,
              description: p.description,
              sizes: p.sizes,
              colorHex: p.colors,
            ),
            cart: widget.cart,
          ),
        ),
      ),
      child: Container(
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.06),
              blurRadius: 6,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Stack(
              children: [
                ClipRRect(
                  borderRadius: const BorderRadius.vertical(
                      top: Radius.circular(12)),
                  child: p.image.isEmpty
                      ? Container(
                          height: 150,
                          width: double.infinity,
                          color: AppColors.lightBlue,
                          child: const Icon(Icons.image_outlined,
                              color: AppColors.greyText, size: 40),
                        )
                      : Image.network(
                          p.image,
                          height: 150,
                          width: double.infinity,
                          fit: BoxFit.cover,
                          loadingBuilder: (_, child, progress) {
                            if (progress == null) return child;
                            return Container(
                              height: 150,
                              color: AppColors.lightBlue,
                              child: const Center(
                                child: CircularProgressIndicator(
                                  strokeWidth: 2,
                                  color: AppColors.primary,
                                ),
                              ),
                            );
                          },
                          errorBuilder: (_, __, ___) => Container(
                            height: 150,
                            color: AppColors.lightBlue,
                            child: const Icon(Icons.broken_image_outlined,
                                color: AppColors.greyText, size: 40),
                          ),
                        ),
                ),

                Positioned(
                  top: 8,
                  right: 8,
                  child: StatefulBuilder(
                    builder: (ctx, setInner) => GestureDetector(
                      onTap: () =>
                          setInner(() => p.isWishlisted = !p.isWishlisted),
                      child: Container(
                        width: 30,
                        height: 30,
                        decoration: const BoxDecoration(
                          color: Colors.white,
                          shape: BoxShape.circle,
                        ),
                        child: Icon(
                          p.isWishlisted
                              ? Icons.favorite
                              : Icons.favorite_border,
                          size: 16,
                          color: p.isWishlisted
                              ? AppColors.red
                              : AppColors.greyText,
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),


            Expanded(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(10, 8, 10, 10),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Brand
                    Text(
                      p.brand,
                      style: const TextStyle(
                          fontSize: 10, color: AppColors.greyText),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 2),
                    // Product name
                    Text(
                      p.name,
                      style: const TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color: AppColors.darkText,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 4),
                    // Star rating
                    Row(
                      children: [
                        ...List.generate(5, (i) {
                          if (i < p.rating.floor()) {
                            return const Icon(Icons.star,
                                size: 11, color: Color(0xFFF5A623));
                          } else if (i < p.rating) {
                            return const Icon(Icons.star_half,
                                size: 11, color: Color(0xFFF5A623));
                          }
                          return const Icon(Icons.star_border,
                              size: 11, color: Color(0xFFF5A623));
                        }),
                        const SizedBox(width: 4),
                        Text(
                          '(${p.reviewCount})',
                          style: const TextStyle(
                              fontSize: 10, color: AppColors.greyText),
                        ),
                      ],
                    ),
                    const SizedBox(height: 4),
                    // Price
                    Text(
                      'Rs. ${p.price.toStringAsFixed(0)}',
                      style: const TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.bold,
                        color: AppColors.primary,
                      ),
                    ),
                    const Spacer(),
                    // Add to Cart button
                    SizedBox(
                      width: double.infinity,
                      height: 32,
                      child: ElevatedButton(
                        onPressed: () {
                          widget.cart.addItem(
                            Product(
                              id: p.id,
                              name: p.name,
                              brand: p.brand,
                              price: p.price,
                              rating: p.rating,
                              reviewCount: p.reviewCount,
                              imagePath: p.image,
                              category: p.category,
                              subCategory: p.subCategory,
                              description: p.description,
                              sizes: p.sizes,
                              colorHex: p.colors,
                            ),
                            p.sizes.first,
                            p.colors.first,
                          );
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text('Added to cart!'),
                              duration: Duration(seconds: 1),
                              backgroundColor: AppColors.primary,
                            ),
                          );
                        },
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
            ),
          ],
        ),
      ),
    );
  }
}