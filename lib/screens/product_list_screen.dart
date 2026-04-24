import 'package:flutter/material.dart';
import '../utils/app_theme.dart';
import '../models/product.dart';
import '../models/cart_provider.dart';
import '../widgets/widget.dart';
import 'product_detail_screen.dart';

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

  List<Product> get _products {
    return sampleProducts.where((p) {

      if (widget.title != 'New In' && p.category != widget.title) {
        return false;
      }

      if (_filter != 'All' && p.subCategory != _filter) {
        return false;
      }

      return true;
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Column(
          children: [_header(), _filterBar(), Expanded(child: _grid())],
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
          style: TextStyle(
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
    final products = _products;
    if (products.isEmpty) {
      return const Center(
        child: Text('No products found',
        style: TextStyle(color: AppColors.greyText)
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
      itemBuilder: (ctx, i) => ProductCard(
        product: products[i],
        onTap: () => Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) =>
                ProductDetailScreen(product: products[i], cart: widget.cart),
          ),
        ),
        onAddToCart: () => Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => ProductDetailScreen(
              product: products[i], cart: widget.cart),
          ),
        ),
      ),
    );
  }
}
