import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../../core/constants/app_colors.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  Widget build(BuildContext context) {
    // Make status bar transparent with light icons
    SystemChrome.setSystemUIOverlayStyle(
      const SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.light,
        statusBarBrightness: Brightness.dark,
      ),
    );

    final size = MediaQuery.of(context).size;

    return Scaffold(
      backgroundColor: AppColors.splashBgBottom,
      body: Stack(
        children: [
          // 1. Background Gradient
          Positioned.fill(
            child: Container(
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    AppColors.splashBgTop,
                    Color(0xFF0E0B1A),
                    AppColors.splashBgBottom,
                  ],
                  stops: [0.0, 0.45, 1.0],
                ),
              ),
            ),
          ),

          // 2. Subtle Radial Glow behind the Logo
          Positioned(
            top: size.height * 0.16,
            left: 0,
            right: 0,
            child: Center(
              child: Container(
                width: 280,
                height: 280,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: RadialGradient(
                    colors: [
                      const Color(0xFF3730A3).withValues(alpha: 0.30),
                      const Color(0xFF1E1B4B).withValues(alpha: 0.15),
                      Colors.transparent,
                    ],
                    stops: const [0.0, 0.55, 1.0],
                  ),
                ),
              ),
            ),
          ),

          // 3. Bottom Layered Waves
          Positioned(
            left: 0,
            right: 0,
            bottom: 0,
            height: 160,
            child: CustomPaint(
              size: Size(size.width, 160),
              painter: const _BottomWavesPainter(),
            ),
          ),

          // 4. Main Content (Branding + Actions)
          SafeArea(
            child: Column(
              children: [
                const Spacer(flex: 3),

                // Logo Container with Ambient Glow
                Container(
                  width: 108,
                  height: 108,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(26),
                    boxShadow: [
                      BoxShadow(
                        color: const Color(0xFF1E3A8A).withValues(alpha: 0.45),
                        blurRadius: 36,
                        spreadRadius: 4,
                        offset: const Offset(0, 10),
                      ),
                      BoxShadow(
                        color: const Color(0xFF4338CA).withValues(alpha: 0.30),
                        blurRadius: 20,
                        spreadRadius: -2,
                      ),
                    ],
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(26),
                    child: Image.asset(
                      'assets/images/synentry_logo_clean.png',
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) {
                        return Container(
                          decoration: BoxDecoration(
                            color: const Color(0xFF0F172A),
                            borderRadius: BorderRadius.circular(26),
                          ),
                          child: const Icon(
                            Icons.auto_awesome,
                            color: Colors.amber,
                            size: 48,
                          ),
                        );
                      },
                    ),
                  ),
                ),

                const SizedBox(height: 26),

                // App Title
                Text(
                  'Synentry',
                  style: GoogleFonts.inter(
                    fontSize: 34,
                    fontWeight: FontWeight.w700,
                    letterSpacing: -0.6,
                    color: Colors.white,
                  ),
                ),

                const SizedBox(height: 14),

                // Subtitle / Tagline
                Text(
                  'Your Journey to a\nMeaningful Career,\nBegins and Beyond',
                  textAlign: TextAlign.center,
                  style: GoogleFonts.inter(
                    fontSize: 15,
                    fontWeight: FontWeight.w400,
                    height: 1.45,
                    letterSpacing: 0.15,
                    color: AppColors.splashTextSubtitle,
                  ),
                ),

                const Spacer(flex: 4),

                // "Get Started" Button
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 26),
                  child: SizedBox(
                    width: double.infinity,
                    height: 56,
                    child: ElevatedButton(
                      onPressed: () {
                        if (context.mounted) {
                          context.goNamed('pathway');
                        }
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.white,
                        foregroundColor: const Color(0xFF090712),
                        elevation: 0,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(30),
                        ),
                      ),
                      child: Text(
                        'Get Started',
                        style: GoogleFonts.inter(
                          fontSize: 16,
                          fontWeight: FontWeight.w700,
                          letterSpacing: -0.2,
                          color: const Color(0xFF090712),
                        ),
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 18),

                // "Sign In" Button
                GestureDetector(
                  onTap: () {
                    if (context.mounted) {
                      context.goNamed('pathway');
                    }
                  },
                  behavior: HitTestBehavior.opaque,
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 24,
                      vertical: 6,
                    ),
                    child: Text(
                      '',
                      style: GoogleFonts.inter(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: Colors.white,
                        letterSpacing: -0.2,
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 18),

                // iOS-style Home Indicator Bar
                Container(
                  width: 135,
                  height: 4.5,
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.35),
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),

                const SizedBox(height: 8),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// Custom painter for the layered purple waves at the bottom of the screen.
class _BottomWavesPainter extends CustomPainter {
  const _BottomWavesPainter();

  @override
  void paint(Canvas canvas, Size size) {
    final rect = Offset.zero & size;

    // 1. Back Wave (Deep Dark Indigo/Purple)
    final backPaint = Paint()
      ..shader = const LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: [Color(0xFF381267), Color(0xFF260A48), Color(0xFF16042B)],
      ).createShader(rect);

    final backPath = Path()
      ..moveTo(0, size.height * 0.32)
      ..cubicTo(
        size.width * 0.28,
        size.height * 0.12,
        size.width * 0.62,
        size.height * 0.58,
        size.width,
        size.height * 0.28,
      )
      ..lineTo(size.width, size.height)
      ..lineTo(0, size.height)
      ..close();

    canvas.drawPath(backPath, backPaint);

    // 2. Front Wave (Vibrant Electric Violet / Purple)
    final frontPaint = Paint()
      ..shader = const LinearGradient(
        begin: Alignment.centerLeft,
        end: Alignment.centerRight,
        colors: [Color(0xFF8B2FC9), Color(0xFF701EC8), Color(0xFF5311A2)],
      ).createShader(rect);

    final frontPath = Path()
      ..moveTo(0, size.height * 0.56)
      ..cubicTo(
        size.width * 0.32,
        size.height * 0.78,
        size.width * 0.66,
        size.height * 0.34,
        size.width,
        size.height * 0.44,
      )
      ..lineTo(size.width, size.height)
      ..lineTo(0, size.height)
      ..close();

    canvas.drawPath(frontPath, frontPaint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
