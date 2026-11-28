import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';

enum StoryType {
  reflection, // Image 2: "My Week 3 Learning Reflection!"
  speaker, // Image 1: Speaker on stage
}

class StoryData {
  final String authorName;
  final StoryType type;
  final String? title;
  final String? subtitle;
  final String imageAsset;

  const StoryData({
    required this.authorName,
    required this.type,
    this.title,
    this.subtitle,
    required this.imageAsset,
  });
}

class StoryViewScreen extends StatefulWidget {
  final int initialIndex;

  const StoryViewScreen({
    super.key,
    this.initialIndex = 0,
  });

  @override
  State<StoryViewScreen> createState() => _StoryViewScreenState();
}

class _StoryViewScreenState extends State<StoryViewScreen>
    with SingleTickerProviderStateMixin {
  late final PageController _pageController;
  late int _currentIndex;
  final TextEditingController _messageController = TextEditingController();
  bool _isLiked = false;

  late AnimationController _progressController;

  static const List<StoryData> _stories = [
    StoryData(
      authorName: 'Aryan',
      type: StoryType.speaker,
      imageAsset: 'assets/images/story_speaker.png',
    ),
    StoryData(
      authorName: 'Pooja',
      type: StoryType.reflection,
      title: 'My Week 3',
      subtitle: 'Learning Reflection!',
      imageAsset: 'assets/images/story_reflection.png',
    ),
    StoryData(
      authorName: 'Pratik',
      type: StoryType.speaker,
      imageAsset: 'assets/images/story_speaker.png',
    ),
    StoryData(
      authorName: 'Ishita',
      type: StoryType.reflection,
      title: 'My Week 3',
      subtitle: 'Learning Reflection!',
      imageAsset: 'assets/images/story_reflection.png',
    ),
    StoryData(
      authorName: 'Piyush',
      type: StoryType.speaker,
      imageAsset: 'assets/images/story_speaker.png',
    ),
  ];

  @override
  void initState() {
    super.initState();
    _currentIndex = widget.initialIndex.clamp(0, _stories.length - 1);
    _pageController = PageController(initialPage: _currentIndex);

    _progressController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 5),
    )..addStatusListener((status) {
        if (status == AnimationStatus.completed) {
          _onNextStory();
        }
      });

    _progressController.forward();
  }

  @override
  void dispose() {
    _progressController.dispose();
    _pageController.dispose();
    _messageController.dispose();
    super.dispose();
  }

  void _onNextStory() {
    if (_currentIndex < _stories.length - 1) {
      _pageController.nextPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    } else {
      if (context.canPop()) {
        context.pop();
      }
    }
  }

  void _onPreviousStory() {
    if (_currentIndex > 0) {
      _pageController.previousPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    } else {
      _progressController.forward(from: 0.0);
    }
  }

  void _onPageChanged(int index) {
    setState(() {
      _currentIndex = index;
      _isLiked = false;
    });
    _progressController.forward(from: 0.0);
  }

  @override
  Widget build(BuildContext context) {
    // Dark status bar styling for immersive full-screen story
    SystemChrome.setSystemUIOverlayStyle(
      const SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.light,
        statusBarBrightness: Brightness.dark,
      ),
    );

    return Scaffold(
      backgroundColor: Colors.black,
      body: Stack(
        children: [
          // 1. Full-screen PageView for Stories
          PageView.builder(
            controller: _pageController,
            itemCount: _stories.length,
            onPageChanged: _onPageChanged,
            itemBuilder: (context, index) {
              final story = _stories[index];
              return _buildStoryContent(story);
            },
          ),

          // 2. Tap Gestures for Previous/Next story (Left 30% = prev, Right 70% = next)
          Positioned.fill(
            child: Row(
              children: [
                Expanded(
                  flex: 3,
                  child: GestureDetector(
                    behavior: HitTestBehavior.translucent,
                    onTap: _onPreviousStory,
                  ),
                ),
                Expanded(
                  flex: 7,
                  child: GestureDetector(
                    behavior: HitTestBehavior.translucent,
                    onTap: _onNextStory,
                  ),
                ),
              ],
            ),
          ),

          // 3. Top Progress Indicators
          Positioned(
            top: MediaQuery.of(context).padding.top + 8,
            left: 14,
            right: 14,
            child: Row(
              children: List.generate(_stories.length, (index) {
                return Expanded(
                  child: Container(
                    height: 2.8,
                    margin: const EdgeInsets.symmetric(horizontal: 2.5),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(2),
                      color: Colors.white.withValues(alpha: 0.28),
                    ),
                    child: AnimatedBuilder(
                      animation: _progressController,
                      builder: (context, child) {
                        double value = 0.0;
                        if (index < _currentIndex) {
                          value = 1.0;
                        } else if (index == _currentIndex) {
                          value = _progressController.value;
                        }

                        return FractionallySizedBox(
                          alignment: Alignment.centerLeft,
                          widthFactor: value,
                          child: Container(
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(2),
                              color: const Color(0xFF8B5CF6), // Purple progress
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                );
              }),
            ),
          ),

          // 4. Close Button (Top right X)
          Positioned(
            top: MediaQuery.of(context).padding.top + 16,
            right: 14,
            child: GestureDetector(
              onTap: () {
                if (context.canPop()) {
                  context.pop();
                }
              },
              child: Container(
                width: 36,
                height: 36,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: Colors.black.withValues(alpha: 0.35),
                ),
                child: const Icon(
                  Icons.close_rounded,
                  color: Colors.white,
                  size: 20,
                ),
              ),
            ),
          ),

          // 5. Bottom Interactive Controls: "Send a message..." Input & Heart Button
          Positioned(
            left: 18,
            right: 18,
            bottom: MediaQuery.of(context).padding.bottom + 16,
            child: Row(
              children: [
                // Pill Input Field
                Expanded(
                  child: Container(
                    height: 48,
                    decoration: BoxDecoration(
                      color: const Color(0xFF262626).withValues(alpha: 0.85),
                      borderRadius: BorderRadius.circular(24),
                      border: Border.all(
                        color: Colors.white.withValues(alpha: 0.15),
                        width: 1,
                      ),
                    ),
                    padding: const EdgeInsets.symmetric(horizontal: 18),
                    child: Center(
                      child: TextField(
                        controller: _messageController,
                        style: GoogleFonts.inter(
                          fontSize: 14,
                          color: Colors.white,
                        ),
                        decoration: InputDecoration(
                          hintText: 'Send a message...',
                          hintStyle: GoogleFonts.inter(
                            fontSize: 14,
                            color: Colors.white.withValues(alpha: 0.65),
                          ),
                          border: InputBorder.none,
                          isDense: true,
                          contentPadding: EdgeInsets.zero,
                        ),
                      ),
                    ),
                  ),
                ),

                const SizedBox(width: 12),

                // Circular Like Heart Button
                GestureDetector(
                  onTap: () {
                    HapticFeedback.lightImpact();
                    setState(() {
                      _isLiked = !_isLiked;
                    });
                  },
                  child: Container(
                    width: 48,
                    height: 48,
                    decoration: BoxDecoration(
                      color: const Color(0xFF262626).withValues(alpha: 0.85),
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: Colors.white.withValues(alpha: 0.15),
                        width: 1,
                      ),
                    ),
                    child: Center(
                      child: Icon(
                        _isLiked
                            ? Icons.favorite_rounded
                            : Icons.favorite_border_rounded,
                        color: _isLiked ? const Color(0xFFF43F5E) : Colors.white,
                        size: 24,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStoryContent(StoryData story) {
    return Stack(
      fit: StackFit.expand,
      children: [
        // Background Image asset
        Image.asset(
          story.imageAsset,
          fit: BoxFit.cover,
          errorBuilder: (context, error, stackTrace) {
            // Fallback gradient backdrop
            return Container(
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Color(0xFF1E1B4B),
                    Color(0xFF0F172A),
                    Colors.black,
                  ],
                ),
              ),
            );
          },
        ),

        // Dark subtle gradient overlay to enhance legibility
        Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [
                Colors.black.withValues(alpha: 0.25),
                Colors.transparent,
                Colors.black.withValues(alpha: 0.65),
              ],
              stops: const [0.0, 0.45, 1.0],
            ),
          ),
        ),

        // Center Text overlay for Reflection type (Image 2)
        if (story.type == StoryType.reflection && story.title != null)
          Center(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    story.title!,
                    textAlign: TextAlign.center,
                    style: GoogleFonts.inter(
                      fontSize: 32,
                      fontWeight: FontWeight.w800,
                      color: Colors.white,
                      letterSpacing: -0.6,
                      shadows: [
                        Shadow(
                          color: Colors.black.withValues(alpha: 0.6),
                          blurRadius: 12,
                          offset: const Offset(0, 3),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    story.subtitle!,
                    textAlign: TextAlign.center,
                    style: GoogleFonts.inter(
                      fontSize: 32,
                      fontWeight: FontWeight.w800,
                      color: const Color(0xFFFBCFE8), // Soft pink/white accent
                      letterSpacing: -0.6,
                      shadows: [
                        Shadow(
                          color: Colors.black.withValues(alpha: 0.6),
                          blurRadius: 12,
                          offset: const Offset(0, 3),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
      ],
    );
  }
}
