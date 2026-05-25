import 'package:flutter/material.dart';
import '../utils/app_theme.dart';
import '../models/product.dart';
import '../models/cart_provider.dart';
import '../widgets/widget.dart';

class ProductDetailScreen extends StatefulWidget {
  final Product product;
  final CartProvider cart;
  const ProductDetailScreen(
      {super.key, required this.product, required this.cart});

  @override
  State<ProductDetailScreen> createState() => _ProductDetailScreenState();
}

class _ProductDetailScreenState extends State<ProductDetailScreen> {
  late String _size;
  late String _color;
  int _qty = 1;
  bool _wishlisted = false;

  @override
  void initState() {
    super.initState();
    _size  = widget.product.sizes.first;
    _color = widget.product.colorHex.first;
    _wishlisted = widget.product.isWishlisted;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, size: 18),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text('Product Details'),
        actions: [
          IconButton(
            icon: Icon(
              _wishlisted ? Icons.favorite : Icons.favorite_border,
              color: _wishlisted ? AppColors.red : AppColors.darkText,
            ),
            onPressed: () => setState(() => _wishlisted = !_wishlisted),
          ),
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _mainImage(),
                  _thumbnailRow(),
                  _infoSection(),
                  _sizeSection(),
                  _colorSection(),
                  _noteSection(),
                  const SizedBox(height: 20),
                ],
              ),
            ),
          ),
          _bottomBar(),
        ],
      ),
    );
  }


  Widget _mainImage() => Image.network(
    widget.product.imagePath,
    width: double.infinity,
    height: 300,
    fit: BoxFit.cover,

    errorBuilder: (context, error, stackTrace) {
      return Container (
        height: 300,
        color: Colors.grey.shade200,
        child: const Center(
          child: Icon(Icons.image_not_supported, size: 50),
        ),
      );
    },
  );


  Widget _thumbnailRow() => Padding(
    padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
    child: Row(
      children: List.generate(3, (i) {
        final sel = i == 0;
        return GestureDetector(
          child: Container(
            width: 62, height: 62,
            margin: const EdgeInsets.only(right: 10),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(8),
              border: Border.all(
                color: sel ? AppColors.primary : AppColors.border,
                width: sel ? 2 : 0.8,
              ),
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(7),
              child: Image.network(
                widget.product.imagePath,
                width: 62, 
                height: 89,
                fit: BoxFit.cover,

                errorBuilder: (context, error, stackTrace) {
                  return const Icon(Icons.broken_image);
                },
              ),
            ),
          ),
        );
      }),
    ),
  );

  Widget _infoSection() => Padding(
    padding: const EdgeInsets.fromLTRB(16, 14, 16, 0),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(widget.product.brand,
        style: const TextStyle(fontSize: 12, color: AppColors.greyText)
        ),
        const SizedBox(height: 4),
        Text(widget.product.name,
        style: const TextStyle(
          fontSize: 20,
          fontWeight: FontWeight.bold,
          color: AppColors.darkText
        ),
        ),
        const SizedBox(height: 8),
        Row(children: [
          StarRating(rating: widget.product.rating, size: 16),
          const SizedBox(width: 6),
          Text('(${widget.product.reviewCount} Reviews)',
          style: const TextStyle(fontSize: 12, color: AppColors.greyText)
          ),
        ]),
        const SizedBox(height: 8),
        Row(children: [
          Text('Rs. ${fmtPrice(widget.product.price)}',
          style: const TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.bold,
            color: AppColors.primary
          ),
          ),
          const Spacer(),
          _qtyRow(),
        ]),
      ],
    ),
  );

  Widget _qtyRow() => Row(children: [
    _qBtn(Icons.remove, () { if (_qty > 1) setState(() => _qty--); }
    ),
    Padding(
      padding: const EdgeInsets.symmetric(horizontal: 14),
      child: Text('$_qty',
      style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
    ),
    _qBtn(Icons.add, () => setState(() => _qty++)),
  ]);

  Widget _qBtn(IconData icon, VoidCallback fn) => GestureDetector(
    onTap: fn,
    child: Container(
      width: 32, height: 32,
      decoration: BoxDecoration(
        border: Border.all(color: AppColors.border),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Icon(icon, size: 16, color: AppColors.darkText),
    ),
  );

  Widget _sizeSection() => Padding(
    padding: const EdgeInsets.fromLTRB(16, 18, 16, 0),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('Select Size',
        style: TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.bold,
          color: AppColors.darkText
        ),
        ),
        const SizedBox(height: 10),
        Wrap(
          spacing: 10,
          runSpacing: 8,
          children: widget.product.sizes.map((s) {
            final sel = _size == s;
            return GestureDetector(
              onTap: () => setState(() => _size = s),
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 18, vertical: 8),
                  decoration: BoxDecoration(
                    color: sel ? AppColors.primary : AppColors.white,
                    border: Border.all(
                      color: sel ? AppColors.primary : AppColors.border,
                      width: sel ? 1.5 : 0.8,
                    ),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(s,
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight:
                        sel ? FontWeight.bold : FontWeight.normal,
                        color: sel ? AppColors.white : AppColors.darkText)),
              ),
            );
          }).toList(),
        ),
      ],
    ),
  );

  Widget _colorSection() => Padding(
    padding: const EdgeInsets.fromLTRB(16, 18, 16, 0),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('Select Color',
        style: TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.bold,
          color: AppColors.darkText
        ),
        ),
        const SizedBox(height: 10),
        Row(
          children: widget.product.colorHex.map((hex) {
            final sel = _color == hex;
            Color c;
            try {
              c = Color(
                int.parse(hex.replaceFirst('#', 'FF'), radix: 16));
            } catch (_) {
              c = AppColors.greyText;
            }
            return GestureDetector(
              onTap: () => setState(() => _color = hex),
              child: Container(
                width: 32, height: 32,
                margin: const EdgeInsets.only(right: 10),
                decoration: BoxDecoration(
                  color: c,
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: sel ? AppColors.darkText : Colors.transparent,
                    width: 2.5,
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.12),
                      blurRadius: 4
                    ),
                  ],
                ),
              ),
            );
          }).toList(),
        ),
      ],
    ),
  );

  Widget _noteSection() => Padding(
    padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
    child: Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppColors.background,
        borderRadius: BorderRadius.circular(8),
      ),
      child: const Text(
        'Note: Product colour may slightly vary due to photographic lighting sources or your monitor setting.',
        style: TextStyle(fontSize: 11, color: AppColors.greyText, height: 1.5),
      ),
    ),
  );

  Widget _bottomBar() => Container(
    padding: const EdgeInsets.fromLTRB(16, 12, 16, 28),
    decoration: const BoxDecoration(
      color: AppColors.white,
      border: Border(top: BorderSide(color: AppColors.border, width: 0.5)),
    ),
    child: ElevatedButton(
      onPressed: () {
        for (int i = 0; i < _qty; i++) {
          widget.cart.addItem(widget.product, _size, _color);
        }
        ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
          content: Text('Added to cart!'),
          duration: Duration(seconds: 1),
          backgroundColor: AppColors.primary
        ));
        Navigator.pop(context);
      },
      child: const Text('Add to Cart'),
    ),
  );
}

