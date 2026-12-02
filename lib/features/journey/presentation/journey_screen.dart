import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:synentry_app/core/router/router.dart';
import 'package:synentry_app/features/home/data/models/home_model.dart';
import 'package:synentry_app/features/home/widgets/home_bottom_nav_bar.dart';

enum StepStatus { completed, inProgress, locked }

class JourneyStepItem {
  final String title;
  final String subtitle;
  final StepStatus status;

  const JourneyStepItem({
    required this.title,
    required this.subtitle,
    required this.status,
  });
}

class JourneyScreen extends StatelessWidget {
  final String categoryTitle;

  const JourneyScreen({super.key, this.categoryTitle = 'Career & Employment'});

  void _handleNavigation(BuildContext context, HomeNavigationTab tab) {
    if (tab == HomeNavigationTab.home) {
      context.go(AppRouter.home);
    } else if (tab == HomeNavigationTab.journey) {
      // Already on Journey
    } else if (tab == HomeNavigationTab.social) {
      context.go(AppRouter.community);
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('${tab.name.toUpperCase()} tab selected'),
          duration: const Duration(seconds: 1),
        ),
      );
    }
  }

  static const List<JourneyStepItem> _defaultSteps = [
    JourneyStepItem(
      title: 'Assessment & Onboarding',
      subtitle: 'Completed',
      status: StepStatus.completed,
    ),
    JourneyStepItem(
      title: 'Month 1: Self & Career Clarity',
      subtitle: 'In Progress (17% Complete)',
      status: StepStatus.inProgress,
    ),
    JourneyStepItem(
      title: 'Month 2: Skills & Readiness',
      subtitle: 'Starts in 19 days',
      status: StepStatus.locked,
    ),
    JourneyStepItem(
      title: 'Month 3: Project Experience',
      subtitle: 'Starts in 39 days',
      status: StepStatus.locked,
    ),
    JourneyStepItem(
      title: 'Month 4: Industry & Exposure',
      subtitle: 'Starts in 49 days',
      status: StepStatus.locked,
    ),
    JourneyStepItem(
      title: 'Month 5: Growth & Results',
      subtitle: 'Starts in 69 days',
      status: StepStatus.locked,
    ),
    JourneyStepItem(
      title: 'Month 6: Outcome & Next Steps',
      subtitle: 'Starts in 149 days',
      status: StepStatus.locked,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
        automaticallyImplyLeading: false,
        title: const Text(
          'Your Journey',
          style: TextStyle(
            fontFamily: 'Inter',
            fontSize: 20,
            fontWeight: FontWeight.w800,
            color: Color(0xFF0F172A),
            letterSpacing: -0.3,
          ),
        ),
      ),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: ListView.builder(
                padding: const EdgeInsets.symmetric(
                  horizontal: 24,
                  vertical: 20,
                ),
                itemCount: _defaultSteps.length,
                itemBuilder: (context, index) {
                  final step = _defaultSteps[index];
                  final isFirst = index == 0;
                  final isLast = index == _defaultSteps.length - 1;

                  return InkWell(
                    onTap: () {
                      context.push(AppRouter.assessment);
                    },
                    borderRadius: BorderRadius.circular(16),
                    child: _TimelineItem(
                      step: step,
                      isFirst: isFirst,
                      isLast: isLast,
                    ),
                  );
                },
              ),
            ),
            HomeBottomNavBar(
              currentTab: HomeNavigationTab.journey,
              onTabChanged: (tab) => _handleNavigation(context, tab),
            ),
          ],
        ),
      ),
    );
  }
}

class _TimelineItem extends StatelessWidget {
  final JourneyStepItem step;
  final bool isFirst;
  final bool isLast;

  const _TimelineItem({
    required this.step,
    required this.isFirst,
    required this.isLast,
  });

  static const Color _green = Color(0xFF10B981);
  static const Color _purple = Color(0xFF6B46C1);
  static const Color _purpleBg = Color(0xFFF7F3FF);
  static const Color _purpleBorder = Color(0xFFE9D5FF);
  static const Color _inactiveCircle = Color(0xFFF1F5F9);
  static const Color _inactiveBorder = Color(0xFFE2E8F0);
  static const Color _lineColor = Color(0xFFE2E8F0);

  @override
  Widget build(BuildContext context) {
    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Timeline indicator column (Line + Circle + Line)
          SizedBox(
            width: 38,
            child: Column(
              children: [
                // Top line
                Container(
                  width: 2,
                  height: isFirst ? 8 : 14,
                  color: isFirst ? Colors.transparent : _lineColor,
                ),
                // Indicator Node
                _buildIndicatorNode(),
                // Bottom line
                Expanded(
                  child: Container(
                    width: 2,
                    color: isLast ? Colors.transparent : _lineColor,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 16),
          // Content block
          Expanded(
            child: Padding(
              padding: const EdgeInsets.only(bottom: 24),
              child: _buildContent(),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildIndicatorNode() {
    switch (step.status) {
      case StepStatus.completed:
        return Container(
          width: 32,
          height: 32,
          decoration: const BoxDecoration(
            color: _green,
            shape: BoxShape.circle,
          ),
          child: const Icon(Icons.check, color: Colors.white, size: 18),
        );
      case StepStatus.inProgress:
        return Container(
          width: 32,
          height: 32,
          decoration: const BoxDecoration(
            color: _purple,
            shape: BoxShape.circle,
          ),
          child: const Icon(Icons.check, color: Colors.white, size: 18),
        );
      case StepStatus.locked:
        return Container(
          width: 32,
          height: 32,
          decoration: BoxDecoration(
            color: _inactiveCircle,
            shape: BoxShape.circle,
            border: Border.all(color: _inactiveBorder, width: 1.5),
          ),
        );
    }
  }

  Widget _buildContent() {
    switch (step.status) {
      case StepStatus.completed:
        return Padding(
          padding: const EdgeInsets.symmetric(vertical: 4),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                step.title,
                style: GoogleFonts.inter(
                  fontSize: 16,
                  fontWeight: FontWeight.w700,
                  color: const Color(0xFF0F172A),
                ),
              ),
              const SizedBox(height: 6),
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(Icons.check, color: _green, size: 15),
                  const SizedBox(width: 4),
                  Text(
                    step.subtitle,
                    style: GoogleFonts.inter(
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                      color: _green,
                    ),
                  ),
                ],
              ),
            ],
          ),
        );

      case StepStatus.inProgress:
        return Container(
          padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 16),
          decoration: BoxDecoration(
            color: _purpleBg,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: _purpleBorder, width: 1.2),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                step.title,
                style: GoogleFonts.inter(
                  fontSize: 15.5,
                  fontWeight: FontWeight.w700,
                  color: const Color(0xFF0F172A),
                ),
              ),
              const SizedBox(height: 6),
              Text(
                step.subtitle,
                style: GoogleFonts.inter(
                  fontSize: 13,
                  fontWeight: FontWeight.w500,
                  color: const Color(0xFF7C3AED),
                ),
              ),
            ],
          ),
        );

      case StepStatus.locked:
        return Padding(
          padding: const EdgeInsets.symmetric(vertical: 4),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                step.title,
                style: GoogleFonts.inter(
                  fontSize: 15.5,
                  fontWeight: FontWeight.w700,
                  color: const Color(0xFF1E293B),
                ),
              ),
              const SizedBox(height: 4),
              Text(
                step.subtitle,
                style: GoogleFonts.inter(
                  fontSize: 13,
                  fontWeight: FontWeight.w400,
                  color: const Color(0xFF94A3B8),
                ),
              ),
            ],
          ),
        );
    }
  }
}
