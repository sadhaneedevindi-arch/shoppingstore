import 'package:flutter/material.dart';
import '../utils/app_theme.dart';
import '../models/cart_provider.dart';
import 'home_screen.dart';
import 'product_list_screen.dart';
import 'cart_screen.dart';
import 'profile_screen.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});
  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _idx = 0;
  final _cart = CartProvider();

  late final List<Widget> _screens;

  @override
  void initState() {
    super.initState();
    _screens = [
      HomeScreen(cart: _cart, onTabChange: (i) => setState(() => _idx = i)),
      ProductListingScreen(cart: _cart),
      CartScreen(cart: _cart),
      const ProfileScreen(),
    ];
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(index: _idx, children: _screens),
      bottomNavigationBar: _buildNav(),
    );
  }

  Widget _buildNav() {
    return ListenableBuilder(
      listenable: _cart,
      builder: (_, __) => Container(
        decoration: const BoxDecoration(
          color: AppColors.white,
          border: Border(top: BorderSide(color: AppColors.border, width: 0.5)),
        ),
        child: SafeArea(
          top: false,
          child: SizedBox(
            height: 58,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _navItem(0, Icons.home_outlined,         Icons.home_rounded,   'Home'),
                _navItem(1, Icons.storefront_outlined, Icons.storefront, 'Women'),                _navFav(),
                _navCart(),
                _navItem(3, Icons.person_outline,        Icons.person_rounded, 'Profile'),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _navItem(int index, IconData icon, IconData activeIcon, String label) {
    final sel = _idx == index;
    return GestureDetector(
      onTap: () => setState(() => _idx = index),
      behavior: HitTestBehavior.opaque,
      child: SizedBox(
        width: 64,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(sel ? activeIcon : icon,
            size: 22, color: sel ? AppColors.primary : AppColors.greyText),
            const SizedBox(height: 3),
            Text(label,
            style: TextStyle(
              fontSize: 10,
              color: sel ? AppColors.primary : AppColors.greyText,
              fontWeight: sel ? FontWeight.w600 : FontWeight.normal)),
          ],
        ),
      ),
    );
  }

  Widget _navFav() => GestureDetector(
    onTap: () {},
    behavior: HitTestBehavior.opaque,
    child: const SizedBox(
      width: 64,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.favorite_border, size: 22, color: AppColors.greyText),
          SizedBox(height: 3),
          Text('Favourite',
          style: TextStyle(fontSize: 10, color: AppColors.greyText)),
        ],
      ),
    ),
  );

  Widget _navCart() {
    final sel = _idx == 2;
    return GestureDetector(
      onTap: () => setState(() => _idx = 2),
      behavior: HitTestBehavior.opaque,
      child: SizedBox(
        width: 64,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Stack(clipBehavior: Clip.none, children: [
              Icon(
                sel ? Icons.shopping_cart : Icons.shopping_cart_outlined,
                size: 22,
                color: sel ? AppColors.primary : AppColors.greyText,
              ),
              if (_cart.itemCount > 0)
                Positioned(
                  top: -4, right: -6,
                  child: Container(
                    width: 16, height: 16,
                    decoration: const BoxDecoration(
                        color: AppColors.red, shape: BoxShape.circle),
                    child: Center(
                      child: Text('${_cart.itemCount}',
                          style: const TextStyle(
                              color: Colors.white,
                              fontSize: 9,
                              fontWeight: FontWeight.bold)),
                    ),
                  ),
                ),
            ]),
            const SizedBox(height: 3),
            Text('Cart',
                style: TextStyle(
                    fontSize: 10,
                    color: sel ? AppColors.primary : AppColors.greyText,
                    fontWeight: sel ? FontWeight.w600 : FontWeight.normal
                ),
            ),
          ],
        ),
      ),
    );
  }
}
