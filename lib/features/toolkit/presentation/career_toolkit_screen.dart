import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';

class CareerToolkitScreen extends StatelessWidget {
  const CareerToolkitScreen({super.key});

  static const Color _darkNavy = Color(0xFF0F172A);
  static const Color _neutralGrey = Color(0xFF64748B);
  static const Color _primaryPurple = Color(0xFF6727E1);

  void _showToolDetails(BuildContext context, _ToolItem item) {
    showModalBottomSheet<void>(
      context: context,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (bottomSheetContext) {
        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Center(
                  child: Container(
                    width: 44,
                    height: 4,
                    decoration: BoxDecoration(
                      color: const Color(0xFFE2E8F0),
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),
                ),
                const SizedBox(height: 20),
                Row(
                  children: [
                    Container(
                      width: 52,
                      height: 52,
                      decoration: BoxDecoration(
                        color: item.bgColor,
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Center(child: item.iconWidget),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            item.title,
                            style: const TextStyle(
                              fontFamily: 'Inter',
                              fontSize: 18,
                              fontWeight: FontWeight.w800,
                              color: _darkNavy,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            item.subtitle,
                            style: const TextStyle(
                              fontFamily: 'Inter',
                              fontSize: 13,
                              color: _neutralGrey,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 20),
                Text(
                  item.detailedDescription,
                  style: const TextStyle(
                    fontFamily: 'Inter',
                    fontSize: 14,
                    color: Color(0xFF475569),
                    height: 1.5,
                  ),
                ),
                const SizedBox(height: 24),
                SizedBox(
                  width: double.infinity,
                  height: 52,
                  child: ElevatedButton(
                    onPressed: () {
                      Navigator.of(bottomSheetContext).pop();
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Row(
                            children: [
                              const Icon(
                                Icons.check_circle_rounded,
                                color: Colors.white,
                                size: 20,
                              ),
                              const SizedBox(width: 10),
                              Text('Opening ${item.title}...'),
                            ],
                          ),
                          backgroundColor: _primaryPurple,
                          behavior: SnackBarBehavior.floating,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                          duration: const Duration(seconds: 2),
                        ),
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: _primaryPurple,
                      foregroundColor: Colors.white,
                      elevation: 0,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                    ),
                    child: Text(
                      item.actionButtonText,
                      style: const TextStyle(
                        fontFamily: 'Inter',
                        fontSize: 15.5,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 8),
              ],
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    SystemChrome.setSystemUIOverlayStyle(
      const SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.dark,
        statusBarBrightness: Brightness.light,
      ),
    );

    final tools = <_ToolItem>[
      _ToolItem(
        id: 'cv_builder',
        title: 'AI CV Builder',
        subtitle: 'Create a standout CV in minutes',
        bgColor: const Color(0xFFE0F2FE),
        detailedDescription:
            'Craft an industry-tailored, ATS-compliant curriculum vitae powered by SyNentry AI. Automatically analyze job descriptions and optimize your skills and experiences.',
        actionButtonText: 'Start Building CV',
        iconWidget: Stack(
          alignment: Alignment.center,
          children: [
            Container(
              width: 26,
              height: 30,
              decoration: BoxDecoration(
                border: Border.all(color: const Color(0xFF0284C7), width: 2),
                borderRadius: BorderRadius.circular(6),
              ),
              child: const Center(
                child: Icon(
                  Icons.bolt_rounded,
                  color: Color(0xFF0284C7),
                  size: 16,
                ),
              ),
            ),
          ],
        ),
      ),
      _ToolItem(
        id: 'linkedin_coach',
        title: 'LinkedIn Coach',
        subtitle: 'Improve your profile and visibility',
        bgColor: const Color(0xFFEBF3FF),
        detailedDescription:
            'Receive actionable insights to optimize your LinkedIn headline, summary, and experience section to increase recruiter outreach and network growth.',
        actionButtonText: 'Optimize LinkedIn Profile',
        iconWidget: Container(
          width: 26,
          height: 26,
          decoration: BoxDecoration(
            color: const Color(0xFF0A66C2),
            borderRadius: BorderRadius.circular(6),
          ),
          alignment: Alignment.center,
          child: const Text(
            'in',
            style: TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.w900,
              fontFamily: 'Inter',
              fontSize: 16,
              letterSpacing: -0.5,
              height: 1.1,
            ),
          ),
        ),
      ),
      _ToolItem(
        id: 'job_explorer',
        title: 'Job Explorer',
        subtitle: 'Find relevant jobs and internships',
        bgColor: const Color(0xFFFFF7ED),
        detailedDescription:
            'Search curated career opportunities, verified internships, and early-career entry positions matched to your personalized career roadmap.',
        actionButtonText: 'Explore Opportunities',
        iconWidget: Container(
          width: 28,
          height: 28,
          alignment: Alignment.center,
          child: const Icon(
            Icons.search_rounded,
            color: Color(0xFFEA580C),
            size: 26,
          ),
        ),
      ),
      _ToolItem(
        id: 'book_mentor',
        title: 'Book a Mentor',
        subtitle: '1:1 guidance with experts',
        bgColor: const Color(0xFFFFF1F2),
        detailedDescription:
            'Connect directly with verified mentors and industry professionals for personalized 1-on-1 coaching, mock interviews, and career clarity sessions.',
        actionButtonText: 'Book a Session',
        iconWidget: const Icon(
          Icons.videocam_outlined,
          color: Color(0xFFE11D48),
          size: 27,
        ),
      ),
      _ToolItem(
        id: 'my_portfolio',
        title: 'My Portfolio',
        subtitle: 'Showcase your projects and achievements',
        bgColor: const Color(0xFFFEFCE8),
        detailedDescription:
            'Create a professional digital portfolio showcasing your top projects, verified credentials, and GitHub repositories with shareable custom links.',
        actionButtonText: 'View & Edit Portfolio',
        iconWidget: const Icon(
          Icons.business_center_outlined,
          color: Color(0xFFCA8A04),
          size: 25,
        ),
      ),
    ];

    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FD),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(
            Icons.arrow_back_rounded,
            color: _darkNavy,
            size: 24,
          ),
          onPressed: () {
            if (context.canPop()) {
              context.pop();
            } else {
              context.go('/home');
            }
          },
        ),
        title: const Text(
          'Career Toolkit',
          style: TextStyle(
            fontFamily: 'Inter',
            fontSize: 20,
            fontWeight: FontWeight.w800,
            color: _darkNavy,
            letterSpacing: -0.4,
          ),
        ),
        actions: [
          PopupMenuButton<String>(
            icon: const Icon(
              Icons.more_vert_rounded,
              color: _darkNavy,
              size: 22,
            ),
            color: Colors.white,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
            onSelected: (value) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text('$value selected'),
                  duration: const Duration(seconds: 1),
                ),
              );
            },
            itemBuilder: (context) => [
              const PopupMenuItem(
                value: 'How to use Toolkit',
                child: Row(
                  children: [
                    Icon(Icons.help_outline_rounded, size: 18, color: _neutralGrey),
                    SizedBox(width: 10),
                    Text(
                      'How to use Toolkit',
                      style: TextStyle(fontFamily: 'Inter', fontSize: 13.5),
                    ),
                  ],
                ),
              ),
              const PopupMenuItem(
                value: 'Share Toolkit',
                child: Row(
                  children: [
                    Icon(Icons.share_outlined, size: 18, color: _neutralGrey),
                    SizedBox(width: 10),
                    Text(
                      'Share Toolkit',
                      style: TextStyle(fontFamily: 'Inter', fontSize: 13.5),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
      body: SafeArea(
        child: ListView.separated(
          physics: const BouncingScrollPhysics(),
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
          itemCount: tools.length,
          separatorBuilder: (context, index) => const SizedBox(height: 14),
          itemBuilder: (context, index) {
            final tool = tools[index];
            return _buildToolCard(context, tool);
          },
        ),
      ),
    );
  }

  Widget _buildToolCard(BuildContext context, _ToolItem tool) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.035),
            blurRadius: 16,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        borderRadius: BorderRadius.circular(20),
        child: InkWell(
          onTap: () => _showToolDetails(context, tool),
          borderRadius: BorderRadius.circular(20),
          splashColor: tool.bgColor.withValues(alpha: 0.5),
          highlightColor: tool.bgColor.withValues(alpha: 0.2),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 18),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                // Icon Box
                Container(
                  width: 52,
                  height: 52,
                  decoration: BoxDecoration(
                    color: tool.bgColor,
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Center(child: tool.iconWidget),
                ),
                const SizedBox(width: 16),

                // Title and Subtitle
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        tool.title,
                        style: const TextStyle(
                          fontFamily: 'Inter',
                          fontSize: 16,
                          fontWeight: FontWeight.w700,
                          color: _darkNavy,
                          letterSpacing: -0.2,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        tool.subtitle,
                        style: const TextStyle(
                          fontFamily: 'Inter',
                          fontSize: 13,
                          fontWeight: FontWeight.w400,
                          color: _neutralGrey,
                          height: 1.25,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _ToolItem {
  final String id;
  final String title;
  final String subtitle;
  final Color bgColor;
  final Widget iconWidget;
  final String detailedDescription;
  final String actionButtonText;

  const _ToolItem({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.bgColor,
    required this.iconWidget,
    required this.detailedDescription,
    required this.actionButtonText,
  });
}
