import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:synentry_app/core/router/router.dart';

import '../models/home_model.dart';
import '../viewmodels/home_viewmodel.dart';
import '../widgets/career_journey_card.dart';
import '../widgets/home_bottom_nav_bar.dart';
import '../widgets/quick_access_section.dart';
import '../widgets/weekly_focus_card.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  late final HomeViewModel _viewModel;

  @override
  void initState() {
    super.initState();
    _viewModel = HomeViewModel();
  }

  @override
  void dispose() {
    _viewModel.dispose();
    super.dispose();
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
    // Transparent status bar with dark icons
    SystemChrome.setSystemUIOverlayStyle(
      const SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.dark,
        statusBarBrightness: Brightness.light,
      ),
    );

    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FD),
      body: SafeArea(
        child: AnimatedBuilder(
          animation: _viewModel,
          builder: (context, _) {
            return Column(
              children: [
                // Scrollable Main Content
                Expanded(
                  child: SingleChildScrollView(
                    physics: const BouncingScrollPhysics(),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 20,
                      vertical: 16,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // 1. Top Header: Greeting, Subtitle and Notification Bell
                        _buildTopHeader(),

                        const SizedBox(height: 20),

                        // 2. Career Journey Card (Dark Navy)
                        CareerJourneyCard(
                          journey: _viewModel.journey,
                        ),

                        const SizedBox(height: 18),

                        // 3. Weekly Focus Card (Purple Gradient)
                        WeeklyFocusCard(
                          focus: _viewModel.weeklyFocus,
                          onContinue: () {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text('Continuing Session 2: Career Clarity'),
                                duration: Duration(seconds: 2),
                              ),
                            );
                          },
                        ),

                        const SizedBox(height: 22),

                        // 4. Quick Access Cards (Tasks, Studies, Community, Tools)
                        QuickAccessSection(
                          items: _viewModel.quickAccessItems,
                          onItemTap: (title) {
                            if (title == 'Community') {
                              context.push(AppRouter.community);
                            } else if (title == 'Tools') {
                              context.push(AppRouter.careerToolkit);
                            } else {
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Text('$title selected'),
                                  duration: const Duration(seconds: 1),
                                ),
                              );
                            }
                          },
                        ),

                        const SizedBox(height: 20),
                      ],
                    ),
                  ),
                ),

                // 5. Bottom Navigation Bar (Home, Journey, Social, Profile)
                HomeBottomNavBar(
                  currentTab: _viewModel.currentTab,
                  onTabChanged: (tab) {
                    if (tab == HomeNavigationTab.social) {
                      context.push(AppRouter.community);
                    } else if (tab == HomeNavigationTab.journey) {
                      context.push(AppRouter.journey);
                    } else if (tab == HomeNavigationTab.profile) {
                      context.push(AppRouter.profile);
                    } else {
                      _viewModel.setTab(tab);
                    }
                  },
                ),
              ],
            );
          },
        ),
      ),
    );
  }

  Widget _buildTopHeader() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        // Left Column: Greeting and Level Subtitle
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              _viewModel.user.greeting,
              style: _getTextStyle(
                fontSize: 24,
                fontWeight: FontWeight.w800,
                color: const Color(0xFF0F172A),
                letterSpacing: -0.4,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              _viewModel.user.levelSubtitle,
              style: _getTextStyle(
                fontSize: 13.5,
                fontWeight: FontWeight.w500,
                color: const Color(0xFF64748B),
              ),
            ),
          ],
        ),

        // Right: Notification Bell in Circular White Button
        Container(
          width: 44,
          height: 44,
          decoration: BoxDecoration(
            color: Colors.white,
            shape: BoxShape.circle,
            border: Border.all(
              color: const Color(0xFFE2E8F0),
              width: 1,
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.04),
                blurRadius: 8,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: Material(
            color: Colors.transparent,
            child: InkWell(
              borderRadius: BorderRadius.circular(22),
              onTap: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('No new notifications'),
                    duration: Duration(seconds: 1),
                  ),
                );
              },
              child: const Center(
                child: Icon(
                  Icons.notifications_none_rounded,
                  color: Color(0xFF0F172A),
                  size: 22,
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
