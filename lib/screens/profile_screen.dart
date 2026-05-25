import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../utils/app_theme.dart';
import 'login_screen.dart';
import 'order_history_screen.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SingleChildScrollView(
        child: Column(children: [
          _header(),
          _stats(),
          const SizedBox(height: 8),
          _menu(context),
          const SizedBox(height: 100),
        ],
      ),
      ),
    );
  }


  Widget _header() => Container(
    decoration: const BoxDecoration(
      gradient: LinearGradient(
        colors: [Color(0xFF5B4FE8), Color(0xFF7B6FF0)],
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
      ),
    ),
    padding: const EdgeInsets.fromLTRB(20, 56, 20, 24),
    child: Row(children: [
      Container(
        width: 74, height: 74,
        decoration: BoxDecoration(
          color: AppColors.lightBlue,
          shape: BoxShape.circle,
          border: Border.all(color: AppColors.white, width: 2.5),
        ),
        child: ClipOval(
          child: Image.asset(
            'assets/images/icons/profile.png',
            fit: BoxFit.cover,
            errorBuilder: (_, __, ___) => const Icon(
              Icons.person,
              size: 40,
              color: AppColors.primary,
            ),
          ),
        ),
      ),
      const SizedBox(width: 16),
      Expanded(
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(
            FirebaseAuth.instance.currentUser?.displayName ??
                'User',
          style: const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: AppColors.white
          ),
          ),
          
          const SizedBox(height: 4),
          Text(
            FirebaseAuth.instance.currentUser?.email ??
                'No Email',
          style: const TextStyle(fontSize: 12, color: Colors.white70)
          ),
        ]),
      ),
    ]),
  );

  Widget _stats() => Container(
    color: AppColors.white,
    child: Row(children: [
      _stat('5', 'Orders'),
      _div(),
      _stat('3', 'Wishlist'),
      _div(),
      _stat('2', 'Reviews'),
    ]),
  );

  Widget _stat(String n, String label) => Expanded(
    child: Padding(
      padding: const EdgeInsets.symmetric(vertical: 16),
      child: Column(children: [
        Text(n,
        style: const TextStyle(
          fontSize: 20,
          fontWeight: FontWeight.bold,
          color: AppColors.primary
        ),
        ),
        const SizedBox(height: 3),
        Text(label,
        style: const TextStyle(fontSize: 12, color: AppColors.greyText)
        ),
      ]),
    ),
  );

  Widget _div() =>
    Container(width: 0.5, height: 38, color: AppColors.border);

  Widget _menu(BuildContext ctx) => Container(
    color: AppColors.white,
    child: Column(children: [
      _item(
        Icons.shopping_bag_outlined, 
        'My Orders',
        const Color(0xFFFF9800),
        () {
          Navigator.push(
            ctx,
            MaterialPageRoute(
              builder: (_) =>
                const OrderHistoryScreen(),
            ),
          );
        },
      ),
      _item(Icons.favorite_border, 'Wishlist', AppColors.red, () {}),
      _item(Icons.location_on_outlined, 'Saved Addresses',
          AppColors.green, () {}),
      _item(Icons.credit_card_outlined, 'Payment Methods',
          AppColors.primary, () {}),
      const Divider(height: 0, indent: 16, endIndent: 16),
      _item(Icons.settings_outlined, 'Settings', AppColors.greyText, () {}),
      _item(
        Icons.logout,
        'Log Out',
        AppColors.red,
        () async {
          await FirebaseAuth.instance.signOut();

          Navigator.of(ctx).pushAndRemoveUntil(
          MaterialPageRoute(builder: (_) => const LoginScreen()),
          (r) => false,
          );
        },
        labelColor: AppColors.red,
      ),
    ]),
  );

  Widget _item(IconData icon, String label, Color iconColor, VoidCallback onTap,
  {Color labelColor = AppColors.darkText}) =>
  InkWell(
    onTap: onTap,
    child: Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      child: Row(children: [
        Container(
          width: 36, height: 36,
          decoration: BoxDecoration(
            color: iconColor.withValues(alpha: 0.1),
            shape: BoxShape.circle,
          ),
          child: Icon(icon, size: 18, color: iconColor),
        ),
        const SizedBox(width: 14),
        Expanded(
          child: Text(label,
          style: TextStyle(
            fontSize: 14,
            color: labelColor,
            fontWeight: FontWeight.w500
          ),
          ),
        ),
        const Icon(Icons.chevron_right, size: 20, color: AppColors.greyText),
      ]),
    ),
  );
}
