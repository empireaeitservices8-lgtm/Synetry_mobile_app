import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../../core/router/router.dart';

class OnboardingStepModel {
  final String title;
  final List<String> bulletPoints;

  const OnboardingStepModel({required this.title, required this.bulletPoints});
}

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _pageController = PageController();
  int _currentPage = 0;

  static const Color _primaryPurple = Color(0xFF6930EF);
  static const Color _inactiveDot = Color(0xFFE2D8FD);
  static const Color _darkText = Color(0xFF0A0E28);

  static const List<OnboardingStepModel> _steps = [
    OnboardingStepModel(
      title: 'Build Your\nPersonal Journey',
      bulletPoints: [
        'Discover your strengths',
        'Explore real-world paths',
        'Get career guidance',
        'Be part of a supportive community',
      ],
    ),
    // OnboardingStepModel(
    //   title: 'Learn From\nTop Mentors',
    //   bulletPoints: [
    //     'Connect with industry leaders',
    //     'One-on-one session guidance',
    //     'Curated learning roadmaps',
    //     'Real-world project feedback',
    //   ],
    // ),
    // OnboardingStepModel(
    //   title: 'Unlock Real\nCareer Opportunities',
    //   bulletPoints: [
    //     'Direct interview opportunities',
    //     'Verified skill credentials',
    //     'Personalized role matches',
    //     'Accelerate your hiring journey',
    //   ],
    // ),
    // OnboardingStepModel(
    //   title: 'Track & Celebrate\nYour Growth',
    //   bulletPoints: [
    //     'Track milestone achievements',
    //     'Showcase your live portfolio',
    //     'Gain skill progress analytics',
    //     'Collaborate with like-minded peers',
    //   ],
    // ),
  ];

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  void _onNext() {
    if (_currentPage < _steps.length - 1) {
      _pageController.nextPage(
        duration: const Duration(milliseconds: 350),
        curve: Curves.easeInOutCubic,
      );
    } else {
      context.go(AppRouter.pathway);
    }
  }

  TextStyle _getTextStyle({
    required double fontSize,
    required FontWeight fontWeight,
    required Color color,
    double? height,
    double? letterSpacing,
  }) {
    try {
      return GoogleFonts.inter(
        fontSize: fontSize,
        fontWeight: fontWeight,
        color: color,
        height: height,
        letterSpacing: letterSpacing,
      );
    } catch (_) {
      return TextStyle(
        fontFamily: 'Inter',
        fontSize: fontSize,
        fontWeight: fontWeight,
        color: color,
        height: height,
        letterSpacing: letterSpacing,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    // Transparent status bar with dark icons for full-screen appearance
    SystemChrome.setSystemUIOverlayStyle(
      const SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.dark,
        statusBarBrightness: Brightness.light,
      ),
    );

    final mediaQuery = MediaQuery.of(context);
    final screenHeight = mediaQuery.size.height;
    final topPadding = mediaQuery.padding.top;

    // Responsive illustration height: ~36-39% of screen height
    final illustrationHeight = (screenHeight * 0.37).clamp(240.0, 350.0);

    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        children: [
          // 1. Full-bleed Top Illustration (starts from the very top under status bar)
          SizedBox(
            height:
                illustrationHeight + (topPadding > 0 ? topPadding * 0.3 : 0),
            width: double.infinity,
            child: Stack(
              fit: StackFit.expand,
              children: [
                // Illustration asset
                Image.asset(
                  'assets/images/onboarding_journey.png',
                  fit: BoxFit.cover,
                  alignment: Alignment.bottomCenter,
                  errorBuilder: (context, error, stackTrace) {
                    return Container(
                      color: const Color(0xFFF7F4FE),
                      child: const Center(
                        child: Icon(
                          Icons.explore_rounded,
                          size: 64,
                          color: _primaryPurple,
                        ),
                      ),
                    );
                  },
                ),

                // Subtle bottom blend to pure white
                Positioned(
                  left: 0,
                  right: 0,
                  bottom: 0,
                  height: 28,
                  child: Container(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          Colors.white.withValues(alpha: 0.0),
                          Colors.white,
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),

          // 2. Middle Content: Swipeable PageView for steps
          Expanded(
            child: PageView.builder(
              controller: _pageController,
              itemCount: _steps.length,
              physics: const BouncingScrollPhysics(),
              onPageChanged: (index) {
                setState(() {
                  _currentPage = index;
                });
              },
              itemBuilder: (context, index) {
                final step = _steps[index];

                return SingleChildScrollView(
                  physics: const BouncingScrollPhysics(),
                  padding: const EdgeInsets.symmetric(horizontal: 28),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const SizedBox(height: 12),

                      // Heading
                      Text(
                        step.title,
                        style: _getTextStyle(
                          fontSize: 29,
                          fontWeight: FontWeight.w800,
                          height: 1.18,
                          letterSpacing: -0.6,
                          color: _darkText,
                        ),
                      ),

                      const SizedBox(height: 24),

                      // 4 Benefits with Purple Check Icons
                      ...step.bulletPoints.map((point) {
                        return Padding(
                          padding: const EdgeInsets.only(bottom: 16),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              // Purple Checkmark Icon
                              Padding(
                                padding: const EdgeInsets.only(top: 2),
                                child: Container(
                                  width: 22,
                                  height: 22,
                                  alignment: Alignment.center,
                                  child: const Icon(
                                    Icons.check_rounded,
                                    size: 22,
                                    color: _primaryPurple,
                                  ),
                                ),
                              ),
                              const SizedBox(width: 14),

                              // Benefit Text
                              Expanded(
                                child: Text(
                                  point,
                                  style: _getTextStyle(
                                    fontSize: 16.5,
                                    fontWeight: FontWeight.w600,
                                    height: 1.35,
                                    color: _darkText,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        );
                      }),
                    ],
                  ),
                );
              },
            ),
          ),

          // 3. Bottom Controls: Indicator Dots + Rounded Next Button
          Padding(
            padding: const EdgeInsets.fromLTRB(28, 12, 28, 16),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                // 4 Page Indicator Dots
                Row(
                  children: List.generate(_steps.length, (index) {
                    final isActive = index == _currentPage;

                    return GestureDetector(
                      onTap: () {
                        _pageController.animateToPage(
                          index,
                          duration: const Duration(milliseconds: 300),
                          curve: Curves.easeInOut,
                        );
                      },
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 250),
                        margin: const EdgeInsets.only(right: 12),
                        width: 10,
                        height: 10,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: isActive ? _primaryPurple : _inactiveDot,
                        ),
                      ),
                    );
                  }),
                ),

                // Rounded Purple Next Button
                Container(
                  height: 52,
                  decoration: BoxDecoration(
                    color: _primaryPurple,
                    borderRadius: BorderRadius.circular(26),
                    boxShadow: [
                      BoxShadow(
                        color: _primaryPurple.withValues(alpha: 0.38),
                        blurRadius: 18,
                        offset: const Offset(0, 6),
                      ),
                    ],
                  ),
                  child: Material(
                    color: Colors.transparent,
                    child: InkWell(
                      onTap: _onNext,
                      borderRadius: BorderRadius.circular(26),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 38),
                        child: Center(
                          child: Text(
                            _currentPage == _steps.length - 1
                                ? 'Get Started'
                                : 'Next',
                            style: _getTextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w700,
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),

          // 4. Bottom Home Indicator
          Container(
            width: 135,
            height: 4.5,
            margin: const EdgeInsets.only(bottom: 8),
            decoration: BoxDecoration(
              color: const Color(0xFF0F172A),
              borderRadius: BorderRadius.circular(10),
            ),
          ),
        ],
      ),
    );
  }
}
