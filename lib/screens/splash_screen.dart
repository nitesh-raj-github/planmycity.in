import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'package:google_fonts/google_fonts.dart';
import '../utils/app_theme.dart';
import 'main_tab_screen.dart';
import 'dart:async';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with TickerProviderStateMixin {
  late AnimationController _logoController;
  late AnimationController _textController;
  late Animation<double> _logoScale;
  late Animation<double> _logoOpacity;
  late Animation<double> _textOpacity;
  late Animation<Offset> _textSlide;

  @override
  void initState() {
    super.initState();

    _logoController = AnimationController(
      duration: const Duration(milliseconds: 900),
      vsync: this,
    );

    _textController = AnimationController(
      duration: const Duration(milliseconds: 700),
      vsync: this,
    );

    _logoScale = Tween<double>(begin: 0.5, end: 1.0).animate(
      CurvedAnimation(parent: _logoController, curve: Curves.easeOutBack),
    );
    _logoOpacity = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _logoController, curve: Curves.easeIn),
    );
    _textOpacity = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _textController, curve: Curves.easeIn),
    );
    _textSlide = Tween<Offset>(
      begin: const Offset(0, 0.3),
      end: Offset.zero,
    ).animate(CurvedAnimation(parent: _textController, curve: Curves.easeOut));

    _logoController.forward().then((_) {
      _textController.forward();
    });

    Timer(const Duration(milliseconds: 2800), () {
      if (mounted) {
        Navigator.pushReplacement(
          context,
          PageRouteBuilder(
            pageBuilder: (_, __, ___) => const MainTabScreen(),
            transitionsBuilder: (_, anim, __, child) =>
                FadeTransition(opacity: anim, child: child),
            transitionDuration: const Duration(milliseconds: 500),
          ),
        );
      }
    });
  }
  @override
  void dispose() {
    _logoController.dispose();
    _textController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Logo
            AnimatedBuilder(
              animation: _logoController,
              builder: (_, __) {
                return Transform.scale(
                  scale: _logoScale.value,
                  child: Opacity(
                    opacity: _logoOpacity.value,
                    child: _buildLogo(),
                  ),
                );
              },
            ),
            const SizedBox(height: 24),
            // App name
            AnimatedBuilder(
              animation: _textController,
              builder: (_, __) {
                return SlideTransition(
                  position: _textSlide,
                  child: Opacity(
                    opacity: _textOpacity.value,
                    child: Column(
                      children: [
                        Text(
                          'PlanMyCity',
                          style: GoogleFonts.poppins(
                            fontSize: 36,
                            fontWeight: FontWeight.w700,
                            color: AppTheme.textPrimary,
                            letterSpacing: -0.5,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          'Your City, Your Way',
                          style: GoogleFonts.poppins(
                            fontSize: 17,
                            fontWeight: FontWeight.w400,
                            color: AppTheme.textSecondary,
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
            const SizedBox(height: 80),
            AnimatedBuilder(
              animation: _textController,
              builder: (_, __) {
                return Opacity(
                  opacity: _textOpacity.value,
                  child: const CupertinoActivityIndicator(
                    color: AppTheme.primaryBlue,
                    radius: 12,
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildLogo() {
    return Container(
      width: 120,
      height: 120,
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFF007AFF), Color(0xFF0040DD)],
        ),
        borderRadius: BorderRadius.circular(30),
        boxShadow: [
          BoxShadow(
            color: AppTheme.primaryBlue.withValues(alpha: 0.35),
            blurRadius: 30,
            offset: const Offset(0, 12),
          ),
        ],
      ),
      child: Stack(
        children: [
          // City skyline icon
          Center(
            child: CustomPaint(
              size: const Size(80, 60),
              painter: CityLogoPainter(),
            ),
          ),
        ],
      ),
    );
  }
}

class CityLogoPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.white
      ..style = PaintingStyle.fill;

    // Draw city skyline silhouette
    final path = Path();

    // Ground
    path.moveTo(0, size.height);
    path.lineTo(0, size.height * 0.7);

    // Building 1
    path.lineTo(size.width * 0.1, size.height * 0.7);
    path.lineTo(size.width * 0.1, size.height * 0.45);
    path.lineTo(size.width * 0.22, size.height * 0.45);
    path.lineTo(size.width * 0.22, size.height * 0.7);

    // Building 2 (tall)
    path.lineTo(size.width * 0.3, size.height * 0.7);
    path.lineTo(size.width * 0.3, size.height * 0.15);
    // Antenna
    path.lineTo(size.width * 0.36, size.height * 0.15);
    path.lineTo(size.width * 0.36, size.height * 0.05);
    path.lineTo(size.width * 0.38, size.height * 0.05);
    path.lineTo(size.width * 0.38, size.height * 0.15);
    path.lineTo(size.width * 0.44, size.height * 0.15);
    path.lineTo(size.width * 0.44, size.height * 0.7);

    // Building 3 (medium)
    path.lineTo(size.width * 0.52, size.height * 0.7);
    path.lineTo(size.width * 0.52, size.height * 0.35);
    path.lineTo(size.width * 0.64, size.height * 0.35);
    path.lineTo(size.width * 0.64, size.height * 0.7);

    // Building 4 (small)
    path.lineTo(size.width * 0.7, size.height * 0.7);
    path.lineTo(size.width * 0.7, size.height * 0.55);
    path.lineTo(size.width * 0.82, size.height * 0.55);
    path.lineTo(size.width * 0.82, size.height * 0.7);

    // Building 5
    path.lineTo(size.width * 0.88, size.height * 0.7);
    path.lineTo(size.width * 0.88, size.height * 0.3);
    path.lineTo(size.width, size.height * 0.3);
    path.lineTo(size.width, size.height * 0.7);
    path.lineTo(size.width, size.height);

    path.close();

    canvas.drawPath(path, paint);

    // Draw location pin
    final pinPaint = Paint()
      ..color = Colors.white.withValues(alpha: 0.9)
      ..style = PaintingStyle.fill;

    final pinX = size.width * 0.37;
    final pinY = size.height * 0.02;

    // Small circle for pin head
    canvas.drawCircle(Offset(pinX, pinY), 4, pinPaint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
