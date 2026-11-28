import 'package:flutter/material.dart';
import '../models/session_model.dart';

class SessionTabBar extends StatelessWidget {
  final SessionTab activeTab;
  final ValueChanged<SessionTab> onTabChanged;

  const SessionTabBar({
    super.key,
    required this.activeTab,
    required this.onTabChanged,
  });

  static const Color _primaryPurple = Color(0xFF6B46C1);

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 48,
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: const Color(0xFFF1F5F9),
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        children: [
          // Upcoming Tab
          Expanded(
            child: _buildTabButton(
              title: 'Upcoming',
              isSelected: activeTab == SessionTab.upcoming,
              onTap: () => onTabChanged(SessionTab.upcoming),
            ),
          ),

          // My Bookings Tab
          Expanded(
            child: _buildTabButton(
              title: 'My Bookings',
              isSelected: activeTab == SessionTab.myBookings,
              onTap: () => onTabChanged(SessionTab.myBookings),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTabButton({
    required String title,
    required bool isSelected,
    required VoidCallback onTap,
  }) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 200),
      decoration: BoxDecoration(
        color: isSelected ? _primaryPurple : Colors.transparent,
        borderRadius: BorderRadius.circular(11),
        boxShadow: isSelected
            ? [
                BoxShadow(
                  color: _primaryPurple.withValues(alpha: 0.25),
                  blurRadius: 8,
                  offset: const Offset(0, 2),
                ),
              ]
            : null,
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(11),
          child: Center(
            child: Text(
              title,
              style: TextStyle(
                fontFamily: 'Inter',
                fontSize: 14,
                fontWeight: isSelected ? FontWeight.w700 : FontWeight.w600,
                color: isSelected ? Colors.white : const Color(0xFF475569),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
