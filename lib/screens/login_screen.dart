import 'package:flutter/material.dart';
import '../utils/app_theme.dart';
import 'main_screen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  bool _isLogin = true;
  bool _obscure = true;
  final _emailCtrl = TextEditingController();
  final _passCtrl = TextEditingController();

  @override
  void dispose() {
    _emailCtrl.dispose();
    _passCtrl.dispose();
    super.dispose();
  }

  void _go() => Navigator.of(context).pushReplacement(
        MaterialPageRoute(builder: (_) => const MainScreen()),
      );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const SizedBox(height: 44),


              Container(
                width: 120,
                height: 120,
                decoration: BoxDecoration(
                  color: AppColors.lightBlue,
                  borderRadius: BorderRadius.circular(24),
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(24),
                  child: Image.asset(
                    'assets/images/logo.png',
                    fit: BoxFit.contain,
                  ),
                ),
              ),
              const SizedBox(height: 12),
              const Text('AVENIDE',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: AppColors.primary,
                letterSpacing: 3
                ),
                ),
              const SizedBox(height: 4),
              const Text('Your Fashion Destination',
              style: TextStyle(
                fontSize: 13, color: AppColors.greyText
                ),
                ),
              const SizedBox(height: 32),


              Align(
                alignment: Alignment.centerLeft,
                child: Text('Email',
                style: TextStyle(
                  fontSize: 12,
                  color: AppColors.greyText,
                  fontWeight: FontWeight.w500
                ),
                ),
              ),
              const SizedBox(height: 6),
              TextField(
                controller: _emailCtrl,
                keyboardType: TextInputType.emailAddress,
                decoration: const InputDecoration(
                  hintText: 'you@example.com'),
              ),
              const SizedBox(height: 14),


              Align(
                alignment: Alignment.centerLeft,
                child: Text('Password',
                style: TextStyle(
                  fontSize: 12,
                  color: AppColors.greyText,
                  fontWeight: FontWeight.w500
                ),
                ),
              ),
              const SizedBox(height: 6),
              TextField(
                controller: _passCtrl,
                obscureText: _obscure,
                decoration: InputDecoration(
                  hintText: '••••••••',
                  suffixIcon: IconButton(
                    icon: Icon(
                      _obscure
                          ? Icons.visibility_off_outlined
                          : Icons.visibility_outlined,
                      size: 18,
                      color: AppColors.greyText,
                    ),
                    onPressed: () =>
                        setState(() => _obscure = !_obscure),
                  ),
                ),
              ),
              const SizedBox(height: 8),


              Align(
                alignment: Alignment.centerRight,
                child: TextButton(
                  onPressed: () {},
                  style: TextButton.styleFrom(
                    padding: EdgeInsets.zero,
                    minimumSize: Size.zero),
                  child: const Text('Forgot password?',
                  style: TextStyle(
                    fontSize: 12, color: AppColors.primary
                  ),
                  ),
                ),
              ),
              const SizedBox(height: 16),


              ElevatedButton(
                onPressed: _go,
                child: const Text('SIGN IN'),
              ),
              const SizedBox(height: 18),


              Row(children: [
                const Expanded(
                  child: Divider(color: AppColors.border
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 10),
                  child: Text('or continue with',
                  style: TextStyle(
                    fontSize: 12, color: AppColors.greyText
                  ),
                  ),
                ),
                const Expanded(
                  child: Divider(color: AppColors.border)),
              ]),
              const SizedBox(height: 18),


              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  _socialBtn(
                    icon: Image.asset(
                      'assets/images/google_logo.png',
                      width: 22,
                      height: 22,
                    ),
                  ),
                  const SizedBox(width: 16),
                  _socialBtn(
                    icon: const Icon(Icons.facebook,
                        size: 24, color: Color(0xFF1877F2)),
                  ),
                ],
              ),
              const SizedBox(height: 24),


              OutlinedButton(
                onPressed: _go,
                style: OutlinedButton.styleFrom(
                  foregroundColor: AppColors.primary,
                  side: const BorderSide(
                    color: AppColors.primary, width: 1.5),
                    minimumSize:
                      const Size(double.infinity, 52),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12)
                    ),
                  textStyle: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 0.5),
                ),
                child: const Text('CREATE ACCOUNT'),
              ),
              const SizedBox(height: 16),


              TextButton(
                onPressed: _go,
                child: const Text('Skip for now',
                style: TextStyle(
                  fontSize: 13, color: AppColors.greyText
                ),
                ),
              ),
              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }

  Widget _socialBtn({required Widget icon}) => Container(
    width: 78,
    height: 44,
    decoration: BoxDecoration(
      color: AppColors.white,
      border:
        Border.all(color: AppColors.border, width: 0.8),
        borderRadius: BorderRadius.circular(10),
    ),
    child: Center(child: icon),
  );
}

class _LogoPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final blue = Paint()
      ..color = const Color(0xFF1B4B8A)
      ..strokeWidth = 3
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;

    final orange = Paint()
      ..color = const Color(0xFFE07030)
      ..strokeWidth = 2.5
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;


    final path = Path()
      ..moveTo(size.width * 0.5, size.height * 0.1)
      ..lineTo(size.width * 0.85, size.height * 0.75)
      ..moveTo(size.width * 0.15, size.height * 0.75)
      ..lineTo(size.width * 0.5, size.height * 0.1)
      ..moveTo(size.width * 0.28, size.height * 0.52)
      ..lineTo(size.width * 0.72, size.height * 0.52);
    canvas.drawPath(path, blue);


    final arrow = Path()
      ..moveTo(size.width * 0.58, size.height * 0.28)
      ..lineTo(size.width * 0.78, size.height * 0.08)
      ..lineTo(size.width * 0.92, size.height * 0.22);
    canvas.drawPath(arrow, orange);
  }

  @override
  bool shouldRepaint(_) => false;
}
