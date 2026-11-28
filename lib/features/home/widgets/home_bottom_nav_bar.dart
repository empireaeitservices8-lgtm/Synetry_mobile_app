import 'package:flutter/material.dart';
import '../models/home_model.dart';

class HomeBottomNavBar extends StatelessWidget {
  final HomeNavigationTab currentTab;
  final ValueChanged<HomeNavigationTab> onTabChanged;

  const HomeBottomNavBar({
    super.key,
    required this.currentTab,
    required this.onTabChanged,
  });

  static const Color _selectedColor = Color(0xFF6727E1);
  static const Color _unselectedColor = Color(0xFF94A3B8);

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        color: Colors.white,
        border: Border(
          top: BorderSide(
            color: Color(0xFFF1F5F9),
            width: 1.2,
          ),
        ),
      ),
      child: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _buildNavItem(
                tab: HomeNavigationTab.home,
                icon: Icons.home_rounded,
                label: 'Home',
              ),
              _buildNavItem(
                tab: HomeNavigationTab.journey,
                icon: Icons.map_outlined,
                label: 'Journey',
              ),
              _buildNavItem(
                tab: HomeNavigationTab.social,
                icon: Icons.groups_outlined,
                label: 'Social',
              ),
              _buildNavItem(
                tab: HomeNavigationTab.profile,
                icon: Icons.person_outline_rounded,
                label: 'Profile',
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildNavItem({
    required HomeNavigationTab tab,
    required IconData icon,
    required String label,
  }) {
    final isSelected = currentTab == tab;
    final color = isSelected ? _selectedColor : _unselectedColor;

    return InkWell(
      onTap: () => onTabChanged(tab),
      borderRadius: BorderRadius.circular(12),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              icon,
              size: 24,
              color: color,
            ),
            const SizedBox(height: 4),
            Text(
              label,
              style: TextStyle(
                fontFamily: 'Inter',
                fontSize: 11.5,
                fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
                color: color,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
