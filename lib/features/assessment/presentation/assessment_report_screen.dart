import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';

class AssessmentReportScreen extends StatelessWidget {
  final int readinessScore;
  final String keyStrengths;
  final String skillGaps;
  final String nextSteps;

  const AssessmentReportScreen({
    super.key,
    this.readinessScore = 82,
    this.keyStrengths = 'Problem Solving, Communication',
    this.skillGaps = 'Advanced Tools, Industry Exposure',
    this.nextSteps = 'Practice, Projects, Mentors',
  });

  static const Color _primaryPurple = Color(0xFF6B46C1);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(
            Icons.arrow_back,
            color: Color(0xFF0F172A),
            size: 24,
          ),
          onPressed: () {
            if (context.canPop()) {
              context.pop();
            }
          },
        ),
        title: Text(
          'Your Assessment Report',
          style: GoogleFonts.inter(
            fontSize: 18,
            fontWeight: FontWeight.w700,
            color: const Color(0xFF0F172A),
          ),
        ),
      ),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
                child: Column(
                  children: [
                    const SizedBox(height: 16),

                    // Circular Progress Readiness Score Gauge with multi-color dotted orbit
                    Center(
                      child: SizedBox(
                        width: 220,
                        height: 220,
                        child: CustomPaint(
                          painter: _ReadinessGaugePainter(
                            percentage: readinessScore / 100,
                            primaryColor: _primaryPurple,
                          ),
                          child: Center(
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Text(
                                  '$readinessScore%',
                                  style: GoogleFonts.inter(
                                    fontSize: 44,
                                    fontWeight: FontWeight.w800,
                                    letterSpacing: -1,
                                    color: const Color(0xFF0F172A),
                                  ),
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  'READINESS SCORE',
                                  style: GoogleFonts.inter(
                                    fontSize: 11,
                                    fontWeight: FontWeight.w600,
                                    letterSpacing: 1.1,
                                    color: const Color(0xFF64748B),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),

                    const SizedBox(height: 38),

                    // Card 1: Your Key Strengths
                    _buildReportCard(
                      icon: Icons.check,
                      iconColor: const Color(0xFF10B981),
                      iconBgColor: const Color(0xFFE8FDF3),
                      title: 'Your Key Strengths',
                      subtitle: keyStrengths,
                    ),

                    const SizedBox(height: 16),

                    // Card 2: Skill Gaps
                    _buildReportCard(
                      icon: Icons.track_changes_rounded,
                      iconColor: const Color(0xFFF43F5E),
                      iconBgColor: const Color(0xFFFFEEF2),
                      title: 'Skill Gaps',
                      subtitle: skillGaps,
                    ),

                    const SizedBox(height: 16),

                    // Card 3: Recommended Next Steps
                    _buildReportCard(
                      icon: Icons.people_alt_rounded,
                      iconColor: const Color(0xFF0EA5E9),
                      iconBgColor: const Color(0xFFE0F2FE),
                      title: 'Recommended Next Steps',
                      subtitle: nextSteps,
                    ),

                    const SizedBox(height: 24),
                  ],
                ),
              ),
            ),

            // Bottom CTA Button: "See Detailed Report"
            Padding(
              padding: const EdgeInsets.fromLTRB(24, 12, 24, 20),
              child: SizedBox(
                width: double.infinity,
                height: 56,
                child: Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(28),
                    boxShadow: [
                      BoxShadow(
                        color: _primaryPurple.withValues(alpha: 0.35),
                        blurRadius: 18,
                        offset: const Offset(0, 8),
                      ),
                    ],
                  ),
                  child: ElevatedButton(
                    onPressed: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('Detailed Report feature coming soon!'),
                          behavior: SnackBarBehavior.floating,
                        ),
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: _primaryPurple,
                      foregroundColor: Colors.white,
                      elevation: 0,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(28),
                      ),
                    ),
                    child: Text(
                      'See Detailed Report',
                      style: GoogleFonts.inter(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        letterSpacing: -0.2,
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildReportCard({
    required IconData icon,
    required Color iconColor,
    required Color iconBgColor,
    required String title,
    required String subtitle,
  }) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: const Color(0xFFF1F5F9),
          width: 1.5,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.02),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: [
          // Icon Container
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              color: iconBgColor,
              shape: BoxShape.circle,
            ),
            child: Icon(
              icon,
              color: iconColor,
              size: 22,
            ),
          ),

          const SizedBox(width: 16),

          // Texts
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: GoogleFonts.inter(
                    fontSize: 15,
                    fontWeight: FontWeight.w700,
                    color: const Color(0xFF0F172A),
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  subtitle,
                  style: GoogleFonts.inter(
                    fontSize: 13,
                    fontWeight: FontWeight.w400,
                    color: const Color(0xFF64748B),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// Custom painter for the circular readiness gauge with colorful dotted outer arc
class _ReadinessGaugePainter extends CustomPainter {
  final double percentage;
  final Color primaryColor;

  _ReadinessGaugePainter({
    required this.percentage,
    required this.primaryColor,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = size.width / 2 - 20;

    // Background track (subtle light gray full circle)
    final trackPaint = Paint()
      ..color = const Color(0xFFF1F5F9)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 14
      ..strokeCap = StrokeCap.round;

    canvas.drawCircle(center, radius, trackPaint);

    // Active progress arc (Purple)
    final progressPaint = Paint()
      ..color = primaryColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = 14
      ..strokeCap = StrokeCap.round;

    // Start from top-right (-math.pi / 2) clockwise
    const startAngle = -math.pi / 2;
    final sweepAngle = 2 * math.pi * percentage;

    canvas.drawArc(
      Rect.fromCircle(center: center, radius: radius),
      startAngle,
      sweepAngle,
      false,
      progressPaint,
    );

    // Dotted confetti ring along the outer perimeter of the uncompleted arc
    final outerRadius = radius + 15;
    const dotColors = [
      Color(0xFFE879F9), // pink
      Color(0xFFFACC15), // yellow
      Color(0xFF38BDF8), // sky blue
      Color(0xFFA855F7), // purple
      Color(0xFFFB923C), // orange
      Color(0xFF34D399), // green
    ];

    // Draw dots around the circumference
    const int totalDots = 14;
    for (int i = 0; i < totalDots; i++) {
      final angle = startAngle + (i / totalDots) * (2 * math.pi);
      // Place dots mostly in the top-left / trailing area as seen in the mockup
      final dotX = center.dx + outerRadius * math.cos(angle);
      final dotY = center.dy + outerRadius * math.sin(angle);

      final dotPaint = Paint()
        ..color = dotColors[i % dotColors.length].withValues(
          alpha: (i % 2 == 0) ? 0.8 : 0.4,
        )
        ..style = PaintingStyle.fill;

      final dotSize = (i % 3 == 0) ? 3.5 : 2.5;
      canvas.drawCircle(Offset(dotX, dotY), dotSize, dotPaint);
    }
  }

  @override
  bool shouldRepaint(covariant _ReadinessGaugePainter oldDelegate) {
    return oldDelegate.percentage != percentage ||
        oldDelegate.primaryColor != primaryColor;
  }
}
