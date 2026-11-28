import 'package:flutter/material.dart';
import '../models/community_model.dart';

class StoryAvatarsRow extends StatelessWidget {
  final List<StoryItemModel> stories;
  final ValueChanged<StoryItemModel>? onStoryTap;

  const StoryAvatarsRow({
    super.key,
    required this.stories,
    this.onStoryTap,
  });

  static const Color _primaryPurple = Color(0xFF6B46C1);

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 92,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 20),
        itemCount: stories.length,
        separatorBuilder: (_, __) => const SizedBox(width: 14),
        itemBuilder: (context, index) {
          final story = stories[index];
          return _buildStoryItem(story);
        },
      ),
    );
  }

  Widget _buildStoryItem(StoryItemModel story) {
    return InkWell(
      onTap: () => onStoryTap?.call(story),
      borderRadius: BorderRadius.circular(32),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Circular Avatar with Outer Purple Ring
          Stack(
            clipBehavior: Clip.none,
            children: [
              Container(
                width: 60,
                height: 60,
                padding: const EdgeInsets.all(2.5),
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: _primaryPurple,
                    width: 2,
                  ),
                ),
                child: Container(
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: story.avatarColor,
                  ),
                  child: Center(
                    child: story.isForYou
                        ? const Icon(
                            Icons.person,
                            color: _primaryPurple,
                            size: 28,
                          )
                        : Text(
                            story.initials,
                            style: TextStyle(
                              fontFamily: 'Inter',
                              fontSize: 14.5,
                              fontWeight: FontWeight.w700,
                              color: story.textColor,
                            ),
                          ),
                  ),
                ),
              ),

              // Small Purple Add Badge for "For You"
              if (story.isForYou)
                Positioned(
                  bottom: 2,
                  right: 2,
                  child: Container(
                    padding: const EdgeInsets.all(2),
                    decoration: const BoxDecoration(
                      color: _primaryPurple,
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(
                      Icons.add,
                      size: 11,
                      color: Colors.white,
                    ),
                  ),
                ),
            ],
          ),

          const SizedBox(height: 6),

          // User Name
          Text(
            story.name,
            style: const TextStyle(
              fontFamily: 'Inter',
              fontSize: 12,
              fontWeight: FontWeight.w500,
              color: Color(0xFF334155),
            ),
          ),
        ],
      ),
    );
  }
}
