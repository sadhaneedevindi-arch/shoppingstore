import 'package:flutter/material.dart';
import '../utils/app_theme.dart';
import '../models/product.dart';
import '../models/cart_provider.dart';
import '../widgets/widget.dart';
import 'product_list_screen.dart';
import 'product_detail_screen.dart';

class HomeScreen extends StatefulWidget {
  final CartProvider cart;
  final void Function(int) onTabChange;

  const HomeScreen(
      {super.key, required this.cart, required this.onTabChange});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _emjIdx = 0;

  final _emjs = [
    {'label': 'New In',  'icon': AppImages.iconNewIn},
    {'label': 'Men',     'icon': AppImages.iconMen},
    {'label': 'Women',   'icon': AppImages.iconWomen},
    {'label': 'Shoes',   'icon': AppImages.iconShoes},
    {'label': 'Bags',    'icon': AppImages.iconBags},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            SliverToBoxAdapter(child: _header()),
            SliverToBoxAdapter(child: _searchBar()),
            SliverToBoxAdapter(child: _banner()),
            SliverToBoxAdapter(child: _categories()),
            SliverToBoxAdapter(
              child: _sectionRow('Featured Products', () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => ProductListingScreen(cart: widget.cart),
                  ),
                );
              }),
            ),
            SliverPadding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              sliver: SliverGrid(
                gridDelegate:
                    const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      childAspectRatio: 0.52,
                      crossAxisSpacing: 12,
                      mainAxisSpacing: 12,
                    ),
                delegate: SliverChildBuilderDelegate(
                  (ctx, i) => ProductCard(
                    product: sampleProducts[i],
                    onTap: () => _toDetail(sampleProducts[i]),
                    onAddToCart: () => _addCart(sampleProducts[i]),
                  ),
                  childCount: 2,
                ),
              ),
            ),
            const SliverToBoxAdapter(child: SizedBox(height: 80)),
          ],
        ),
      ),
    );
  }

  Widget _header() => Container(
    color: AppColors.white,
    padding:
      const EdgeInsets.fromLTRB(16, 12, 16, 10),
      child: Row(
        children: [
          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Good morning,',
                style: TextStyle(
                  fontSize: 12, color: AppColors.greyText
                ),
                ),
                SizedBox(height: 2),
                Text('John 🌟',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: AppColors.darkText)),
              ],
            ),
          ),
          ListenableBuilder(
            listenable: widget.cart,
            builder: (_, __) => CartIcon(
              count: widget.cart.itemCount,
              onTap: () => widget.onTabChange(2),
            ),
          ),
        ],
      ),
  );

  Widget _searchBar() => Container(
    color: AppColors.white,
    padding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
    child: Container(
      padding:
        const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
        decoration: BoxDecoration(
          color: AppColors.background,
          borderRadius: BorderRadius.circular(24),
        ),
        child: const Row(
          children: [
            Icon(Icons.search, color: AppColors.greyText, size: 18),
            SizedBox(width: 8),
            Text('Search for fashion...',
            style: TextStyle(
              color: AppColors.greyText, fontSize: 13)),
          ],
        ),
    ),
  );

  Widget _banner() => Container(
    margin: const EdgeInsets.fromLTRB(16, 10, 16, 0),
    height: 185,
    decoration: BoxDecoration(
      borderRadius: BorderRadius.circular(16),
      gradient: const LinearGradient(
        colors: [Color(0xFF1B3A6B), Color(0xFF6B3A2A), Color(0xFF8B5E3C)],
        begin: Alignment.centerLeft,
        end: Alignment.centerRight,
      ),
    ),
    child: Stack(
      children: [
        Positioned(
          right: 0,
          top: 0,
          bottom: 0,
          width: 140,
          child: ClipRRect(
            borderRadius: const BorderRadius.horizontal(
              right: Radius.circular(16)),
              child: Image.asset(
                'assets/images/elegant-beige-pantsuit.jpg',
                fit: BoxFit.cover,
                errorBuilder: (_, __, ___) => Container(
                  color: const Color(0xFF2756A8)),
              ),
          ),
        ),

        Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('NEW COLLECTION',
              style: TextStyle(
                fontSize: 9,
                color: Colors.white70,
                letterSpacing: 2)),
              const SizedBox(height: 4),
              const Text('SUMMER\nVIBES',
              style: TextStyle(
                fontSize: 26,
                fontWeight: FontWeight.bold,
                color: Colors.white,
                height: 1.1)),
              const SizedBox(height: 6),
              const Text('Up to 40% off on select styles',
              style: TextStyle(
                fontSize: 11, color: Colors.white70)),
              const SizedBox(height: 12),
              GestureDetector(
                onTap: () {},
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 14, vertical: 7),
                    decoration: BoxDecoration(
                      color: AppColors.accent,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: const Text('Shop Now',
                    style: TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.bold,
                      color: Colors.white)),
                ),
              ),
            ],
          ),
        ),
      ],
    ),
  );


  Widget _categories() => Padding(
    padding: const EdgeInsets.fromLTRB(16, 14, 16, 0),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('Categories',
        style: TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.bold,
          color: AppColors.darkText,
        ),
        ),
        const SizedBox(height: 10),
        SizedBox(
          height: 78,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            itemCount: _emjs.length,
            separatorBuilder: (_, __) => const SizedBox(width: 16),
            itemBuilder: (ctx, i) => GestureDetector(
              onTap: () => _onCategoryTap(i),

              child: Column(
                children: [
                  Container(
                    width: 52,
                    height: 52,
                    decoration: BoxDecoration(
                      color: _emjIdx == i
                          ? AppColors.primary
                          : AppColors.lightBlue,
                      shape: BoxShape.circle,
                    ),
                    child: Center(
                      child: Image.asset(
                        _emjs[i]['icon']!,
                        width: 24,
                        height: 24,
                        color: _emjIdx == i ? Colors.white : AppColors.darkText,
                      ),
                    ),
                  ),
                
                  
                  const SizedBox(height: 5),
                  Text(
                    _emjs[i]['label']!,
                    style: TextStyle(
                      fontSize: 11,
                      color: _emjIdx == i
                          ? AppColors.primary
                          : AppColors.greyText,
                      fontWeight: _emjIdx == i
                          ? FontWeight.w600
                          : FontWeight.normal,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
            
        const SizedBox(height: 4),
      ],  
    ),
  );

  Widget _sectionRow(String title, VoidCallback onSeeAll) => Padding(
    padding: const EdgeInsets.fromLTRB(16, 14, 16, 10),
    child: Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(title,
        style: const TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.bold,
          color: AppColors.darkText)),
        GestureDetector(
          onTap: onSeeAll,
          child: const Text('See All',
          style: TextStyle(
            fontSize: 12, color: AppColors.primary)),
        ),
      ],
    ),
  );

  

  void _toDetail(Product p) => Navigator.push(context,
  MaterialPageRoute(
    builder: (_) =>
     ProductDetailScreen(product: p, cart: widget.cart)
    ),
  );


  void _onCategoryTap(int i) {
    setState(() => _emjIdx = i);
    final label = _emjs[i]['label']!;

    ProductListingScreen screen;
    switch (label) {
      case 'New In':
        screen = ProductListingScreen(
          cart: widget.cart,
          title: 'New In',
          filters: const ['All', 'Shirts', 'Dresses', 'Jeans', 'Skirts', 'Saree'],
        );
        break;
      case 'Men':
        screen = ProductListingScreen(
          cart: widget.cart,
          title: 'Men',
          filters: const ['All', 'Shirts', 'T-Shirts', 'Trousers', 'Jackets'],
        );
        break;
      case 'Women':
        screen = ProductListingScreen(
          cart: widget.cart,
          title: 'Women',
          filters: const ['All', 'Blouses', 'Dresses', 'Jeans', 'Skirts', 'Saree'],
        );
        break;
      case 'Shoes':
        screen = ProductListingScreen(
          cart: widget.cart,
          title: 'Shoes',
          filters: const ['All', 'Shoes', 'Sandals', 'Boots', 'Cleats'],
        );
        break;
      case 'Bags':
        screen = ProductListingScreen(
          cart: widget.cart,
          title: 'Bags',
          filters: const ['All', 'Backpack', 'Tote', 'Shoulder', 'Duffle'],
        );
        break;
      default:
        screen = ProductListingScreen(cart: widget.cart);
    }
    Navigator.push(context, MaterialPageRoute(builder: (_) => screen));
  }

  void _addCart(Product p) {
    widget.cart.addItem(p, p.sizes.first, p.colorHex.first);
    ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
        content: Text('Added to cart!'),
        duration: Duration(seconds: 1),
        backgroundColor: AppColors.primary));
  }
}