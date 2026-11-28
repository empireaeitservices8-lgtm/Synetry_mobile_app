import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:synentry_app/core/constants/app_colors.dart';

class PathwayOption {
  final String title;
  final String description;
  final IconData icon;
  final Color color;

  const PathwayOption({
    required this.title,
    required this.description,
    required this.icon,
    required this.color,
  });
}

class ChoosePathwayScreen extends StatefulWidget {
  final ValueChanged<PathwayOption>? onContinue;

  const ChoosePathwayScreen({super.key, this.onContinue});

  @override
  State<ChoosePathwayScreen> createState() => _ChoosePathwayScreenState();
}

class _ChoosePathwayScreenState extends State<ChoosePathwayScreen> {
  int selectedIndex = 0;

  final List<PathwayOption> pathways = const [
    PathwayOption(
      title: 'Career & Employment',
      description: 'Build industry-ready skills.',
      icon: Icons.work_outline,
      color: Color(0xFF9333EA),
    ),
    PathwayOption(
      title: 'Business & Entrepreneurship',
      description: 'Start and grow your own venture.',
      icon: Icons.rocket_launch_outlined,
      color: Color(0xFFF59E0B),
    ),
    PathwayOption(
      title: 'Social Entrepreneurship',
      description: 'Create impact through people.',
      icon: Icons.eco_outlined,
      color: Color(0xFF10B981),
    ),
    PathwayOption(
      title: 'Freelancing & Independent Work',
      description: 'Gain real-world experience.',
      icon: Icons.laptop_mac_outlined,
      color: Color(0xFF0EA5E9),
    ),
    PathwayOption(
      title: 'Competitive Exams & Professional Certifications',
      description: 'Prepare for tests and certifications.',
      icon: Icons.emoji_events_outlined,
      color: Color(0xFFFBBF24),
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(24, 32, 24, 24),
                child: Column(
                  children: [
                    const Text(
                      'Choose Your Pathway',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 26,
                        fontWeight: FontWeight.bold,
                        color: AppColors.neutral,
                      ),
                    ),
                    const SizedBox(height: 12),
                    const Text(
                      'Select the progression that best fits your goals '
                      'and future aspirations.',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 15,
                        height: 1.6,
                        color: Color(0xFF808080),
                      ),
                    ),
                    const SizedBox(height: 32),

                    ...List.generate(
                      pathways.length,
                      (index) => Padding(
                        padding: const EdgeInsets.only(bottom: 16),
                        child: buildPathwayCard(
                          pathway: pathways[index],
                          index: index,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),

            //button
            Padding(
              padding: const EdgeInsets.fromLTRB(24, 12, 24, 20),
              child: SizedBox(
                width: double.infinity,
                height: 60,
                child: ElevatedButton(
                  onPressed: () {
                    widget.onContinue?.call(pathways[selectedIndex]);

                    if (widget.onContinue == null) {
                      context.goNamed('payment');
                      // ScaffoldMessenger.of(context).showSnackBar(
                      //   SnackBar(
                      //     content: Text(
                      //       '${pathways[selectedIndex].title} selected',
                      //     ),
                      //   ),
                      // );
                    }
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Color.fromARGB(255, 114, 2, 219),
                    foregroundColor: Colors.white,
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(18),
                    ),
                  ),
                  child: const Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        'Continue',
                        style: TextStyle(
                          fontSize: 17,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      SizedBox(width: 12),
                      Icon(Icons.arrow_forward, size: 21),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget buildPathwayCard({
    required PathwayOption pathway,
    required int index,
  }) {
    final bool isSelected = selectedIndex == index;

    return InkWell(
      onTap: () {
        setState(() {
          selectedIndex = index;
        });
      },
      borderRadius: BorderRadius.circular(20),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 18),
        decoration: BoxDecoration(
          color: isSelected ? const Color(0xFFFAF6FF) : Colors.white,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: isSelected ? AppColors.primary : const Color(0xFFE5E5E5),
            width: isSelected ? 2.2 : 1.2,
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.03),
              blurRadius: 5,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Row(
          children: [
            Container(
              width: 62,
              height: 62,
              decoration: BoxDecoration(
                color: AppColors.surface,
                borderRadius: BorderRadius.circular(15),
              ),
              child: Icon(pathway.icon, color: pathway.color, size: 30),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    pathway.title,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                      color: AppColors.neutral,
                      height: 1.3,
                    ),
                  ),
                  const SizedBox(height: 5),
                  Text(
                    pathway.description,
                    style: const TextStyle(
                      fontSize: 14,
                      color: Color(0xFF808080),
                      height: 1.3,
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
}
