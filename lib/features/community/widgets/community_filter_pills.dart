import 'package:flutter/material.dart';
import '../models/community_model.dart';

class CommunityFilterPills extends StatelessWidget {
  final CommunityFilterTab selectedTab;
  final ValueChanged<CommunityFilterTab> onTabChanged;

  const CommunityFilterPills({
    super.key,
    required this.selectedTab,
    required this.onTabChanged,
  });

  static const Color _primaryPurple = Color(0xFF6B46C1);

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Row(
        children: [
          _buildPill(
            title: 'For You',
            tab: CommunityFilterTab.forYou,
          ),
          const SizedBox(width: 10),
          _buildPill(
            title: 'Following',
            tab: CommunityFilterTab.following,
          ),
          const SizedBox(width: 10),
          _buildPill(
            title: 'Popular',
            tab: CommunityFilterTab.popular,
          ),
        ],
      ),
    );
  }

  Widget _buildPill({
    required String title,
    required CommunityFilterTab tab,
  }) {
    final isSelected = selectedTab == tab;

    return InkWell(
      onTap: () => onTabChanged(tab),
      borderRadius: BorderRadius.circular(20),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
        decoration: BoxDecoration(
          color: isSelected ? _primaryPurple : const Color(0xFFF1F5F9),
          borderRadius: BorderRadius.circular(20),
        ),
        child: Text(
          title,
          style: TextStyle(
            fontFamily: 'Inter',
            fontSize: 13,
            fontWeight: isSelected ? FontWeight.w700 : FontWeight.w600,
            color: isSelected ? Colors.white : const Color(0xFF64748B),
          ),
        ),
      ),
    );
  }
}
