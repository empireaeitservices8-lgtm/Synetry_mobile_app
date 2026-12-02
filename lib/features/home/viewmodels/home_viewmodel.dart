import 'package:flutter/material.dart';

import '../data/models/home_model.dart';

class HomeViewModel extends ChangeNotifier {
  UserModel _user = const UserModel();
  final CareerJourneyModel _journey = const CareerJourneyModel();
  final WeeklyFocusModel _weeklyFocus = const WeeklyFocusModel();
  HomeNavigationTab _currentTab = HomeNavigationTab.home;

  final List<QuickAccessItemModel> _quickAccessItems = const [
    QuickAccessItemModel(
      title: 'Tasks',
      icon: Icons.assignment_turned_in_outlined,
      iconColor: Color(0xFF10B981),
      backgroundColor: Color(0xFFECFDF5),
    ),
    QuickAccessItemModel(
      title: 'Studies',
      icon: Icons.school_outlined,
      iconColor: Color(0xFFF43F5E),
      backgroundColor: Color(0xFFFFF1F2),
    ),
    QuickAccessItemModel(
      title: 'Community',
      icon: Icons.groups_outlined,
      iconColor: Color(0xFF0284C7),
      backgroundColor: Color(0xFFF0F9FF),
    ),
    QuickAccessItemModel(
      title: 'Tools',
      icon: Icons.grid_view_rounded,
      iconColor: Color(0xFF8B5CF6),
      backgroundColor: Color(0xFFF5F3FF),
    ),
  ];

  UserModel get user => _user;
  CareerJourneyModel get journey => _journey;
  WeeklyFocusModel get weeklyFocus => _weeklyFocus;
  HomeNavigationTab get currentTab => _currentTab;
  List<QuickAccessItemModel> get quickAccessItems => _quickAccessItems;

  void setTab(HomeNavigationTab tab) {
    if (_currentTab != tab) {
      _currentTab = tab;
      notifyListeners();
    }
  }

  void updateUserName(String newName) {
    _user = UserModel(name: newName, level: _user.level, title: _user.title);
    notifyListeners();
  }
}
