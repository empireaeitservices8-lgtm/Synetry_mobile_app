import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:synentry_app/core/router/router.dart';

class InitialAssessmentScreen extends StatefulWidget {
  const InitialAssessmentScreen({super.key});

  @override
  State<InitialAssessmentScreen> createState() =>
      _InitialAssessmentScreenState();
}

class _InitialAssessmentScreenState extends State<InitialAssessmentScreen> {
  int _currentStep = 1;
  static const int _totalSteps = 3;

  // Selected option index for each step (1-indexed key)
  final Map<int, int?> _selectedOptions = {
    1: null,
    2: null,
    3: null,
  };

  static const List<String> _options = [
    'I seek a new project or topic',
    'I enjoy guidance and clear steps',
    'I try different solutions quickly',
    'I prefer to watch how others do it',
  ];

  static const Color _primaryPurple = Color(0xFF6B46C1);
  static const Color _unselectedBorder = Color(0xFFE2E8F0);
  static const Color _selectedBorder = Color(0xFF6B46C1);
  static const Color _selectedBg = Color(0xFFF7F3FF);

  void _onOptionSelected(int index) {
    setState(() {
      _selectedOptions[_currentStep] = index;
    });
  }

  void _onNext() {
    if (_currentStep < _totalSteps) {
      setState(() {
        _currentStep++;
      });
    } else {
      // Navigate to the Assessment Report screen
      context.push(AppRouter.assessmentReport);
    }
  }

  void _onBack() {
    if (_currentStep > 1) {
      setState(() {
        _currentStep--;
      });
    } else {
      if (context.canPop()) {
        context.pop();
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final selectedOption = _selectedOptions[_currentStep];
    final progress = _currentStep / _totalSteps;

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: true,
        title: Text(
          'Initial Assessment',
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
            // Top Progress Indicator Bar
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(4),
                child: LinearProgressIndicator(
                  value: progress,
                  minHeight: 4,
                  backgroundColor: const Color(0xFFF1F5F9),
                  valueColor: const AlwaysStoppedAnimation<Color>(_primaryPurple),
                ),
              ),
            ),

            const SizedBox(height: 12),

            // Step Indicator Text
            Text(
              'Step $_currentStep of $_totalSteps',
              style: GoogleFonts.inter(
                fontSize: 13,
                fontWeight: FontWeight.w600,
                color: _primaryPurple,
              ),
            ),

            const SizedBox(height: 14),

            // Scrollable Content
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Video / Media Preview Card with Play Button
                    _buildVideoCard(),

                    const SizedBox(height: 24),

                    // Question Title
                    Text(
                      'Which situations best describes your approach to a new challenge?',
                      style: GoogleFonts.inter(
                        fontSize: 17,
                        fontWeight: FontWeight.w700,
                        height: 1.35,
                        color: const Color(0xFF0F172A),
                      ),
                    ),

                    const SizedBox(height: 18),

                    // Options List
                    ...List.generate(_options.length, (index) {
                      final isSelected = selectedOption == index;
                      return Padding(
                        padding: const EdgeInsets.only(bottom: 12),
                        child: _buildOptionTile(
                          index: index,
                          text: _options[index],
                          isSelected: isSelected,
                        ),
                      );
                    }),

                    const SizedBox(height: 20),
                  ],
                ),
              ),
            ),

            // Bottom Navigation Buttons: "Back" & "Next"
            Padding(
              padding: const EdgeInsets.fromLTRB(24, 12, 24, 20),
              child: Row(
                children: [
                  // Back Button (Pill shaped, subtle background)
                  Expanded(
                    child: SizedBox(
                      height: 52,
                      child: ElevatedButton(
                        onPressed: _onBack,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFFF1F5F9),
                          foregroundColor: const Color(0xFF1E293B),
                          elevation: 0,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(26),
                          ),
                        ),
                        child: Text(
                          'Back',
                          style: GoogleFonts.inter(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(width: 16),

                  // Next Button (Vibrant purple pill)
                  Expanded(
                    child: SizedBox(
                      height: 52,
                      child: ElevatedButton(
                        onPressed: _onNext,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: _primaryPurple,
                          foregroundColor: Colors.white,
                          elevation: 0,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(26),
                          ),
                        ),
                        child: Text(
                          _currentStep == _totalSteps ? 'Submit' : 'Next',
                          style: GoogleFonts.inter(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildVideoCard() {
    return Container(
      width: double.infinity,
      height: 210,
      decoration: BoxDecoration(
        color: const Color(0xFF1E293B),
        borderRadius: BorderRadius.circular(22),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.08),
            blurRadius: 16,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(22),
        child: Stack(
          alignment: Alignment.center,
          children: [
            // Background Illustration/Image or Stylized Workshop Backdrop
            Container(
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [
                    Color(0xFF2C2A4A),
                    Color(0xFF1E1B38),
                    Color(0xFF110E26),
                  ],
                ),
              ),
              child: Center(
                child: Icon(
                  Icons.videocam_rounded,
                  color: Colors.white.withValues(alpha: 0.15),
                  size: 96,
                ),
              ),
            ),

            // Semi-transparent Overlay
            Container(
              color: Colors.black.withValues(alpha: 0.15),
            ),

            // Circular Play Button with Translucent Outer Ring
            Container(
              width: 62,
              height: 62,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.white.withValues(alpha: 0.28),
              ),
              child: Center(
                child: Container(
                  width: 48,
                  height: 48,
                  decoration: const BoxDecoration(
                    shape: BoxShape.circle,
                    color: Color(0xFF6B46C1),
                  ),
                  child: const Icon(
                    Icons.play_arrow_rounded,
                    color: Colors.white,
                    size: 30,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildOptionTile({
    required int index,
    required String text,
    required bool isSelected,
  }) {
    return InkWell(
      onTap: () => _onOptionSelected(index),
      borderRadius: BorderRadius.circular(16),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 18),
        decoration: BoxDecoration(
          color: isSelected ? _selectedBg : Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: isSelected ? _selectedBorder : _unselectedBorder,
            width: isSelected ? 1.8 : 1.2,
          ),
        ),
        child: Row(
          children: [
            // Rounded Checkbox Box
            Container(
              width: 22,
              height: 22,
              decoration: BoxDecoration(
                color: isSelected ? _primaryPurple : Colors.white,
                borderRadius: BorderRadius.circular(6),
                border: Border.all(
                  color: isSelected ? _primaryPurple : const Color(0xFFCBD5E1),
                  width: 1.5,
                ),
              ),
              child: isSelected
                  ? const Icon(
                      Icons.check,
                      size: 16,
                      color: Colors.white,
                    )
                  : null,
            ),

            const SizedBox(width: 14),

            // Option Text
            Expanded(
              child: Text(
                text,
                style: GoogleFonts.inter(
                  fontSize: 15,
                  fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500,
                  color: isSelected
                      ? const Color(0xFF0F172A)
                      : const Color(0xFF334155),
                  height: 1.3,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
